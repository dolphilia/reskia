#include "capi/reskia_ffi.h"
#include "capi/sk_rect.h"
#include "handles/static_sk_rect.h"

#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <EGL/eglext_angle.h>
#include <GLES3/gl3.h>

#include <dlfcn.h>
#include <stdio.h>
#include <string.h>

void *angle_test_window_open(int width, int height, void **metal_layer);
bool angle_test_window_resize(void *window, int width, int height);
void angle_test_window_close(void *window);

#define REQUIRE(condition) do { \
    if (!(condition)) { \
        fprintf(stderr, "[angle-metal] line %d: %s\n", __LINE__, #condition); \
        goto cleanup; \
    } \
} while (0)

struct gles_loader {
    PFNEGLGETPROCADDRESSPROC egl_get_proc_address;
    const char *omit;
};

static reskia_gles_proc_t get_gles_proc(void *user_data, const char *name) {
    const struct gles_loader *loader = user_data;
    if (loader->omit != NULL && strcmp(loader->omit, name) == 0) {
        return NULL;
    }
    return loader->egl_get_proc_address(name);
}

static bool draw_and_read(reskia_direct_context_t *context, struct gles_loader *loader,
                          EGLint width, EGLint height) {
    const PFNGLGETINTEGERVPROC get_integer = (PFNGLGETINTEGERVPROC)get_gles_proc(loader, "glGetIntegerv");
    const PFNGLBINDFRAMEBUFFERPROC bind_framebuffer =
            (PFNGLBINDFRAMEBUFFERPROC)get_gles_proc(loader, "glBindFramebuffer");
    const PFNGLREADPIXELSPROC read_pixels = (PFNGLREADPIXELSPROC)get_gles_proc(loader, "glReadPixels");
    const PFNGLGETERRORPROC get_error = (PFNGLGETERRORPROC)get_gles_proc(loader, "glGetError");
    const reskia_image_info_color_type_t rgba8888 = 4; // kRGBA_8888_SkColorType
    const reskia_gpu_surface_origin_t origin = RESKIA_GPU_SURFACE_ORIGIN_BOTTOM_LEFT;
    reskia_gpu_gl_framebuffer_t framebuffer = {0, 0, height, GL_RGBA8, 0, 0};
    sk_surface_t surface = 0;
    sk_color_space_t color_space = 0;
    reskia_paint_t *paint = NULL;
    sk_rect_t rect = 0;
    bool passed = false;

    REQUIRE(width >= 32 && height >= 40);
    REQUIRE(get_integer && bind_framebuffer && read_pixels && get_error);
    bind_framebuffer(GL_FRAMEBUFFER, 0);
    get_integer(GL_SAMPLES, &framebuffer.sample_count);
    get_integer(GL_STENCIL_BITS, &framebuffer.stencil_bits);
    color_space = SkColorSpace_MakeSRGB();
    REQUIRE(color_space != 0);
    sk_surface_t rejected = 123;
    REQUIRE(Reskia_GaneshSurface_WrapGLFramebuffer(context, &framebuffer, origin, rgba8888,
            color_space, NULL, &rejected) == RESKIA_GPU_SURFACE_STATUS_INVALID_ARGUMENT && rejected == 0);

    framebuffer.width = width;
    REQUIRE(Reskia_GaneshSurface_WrapGLFramebuffer(context, &framebuffer, origin, rgba8888,
            color_space, NULL, &surface) == RESKIA_GPU_SURFACE_STATUS_OK && surface != 0);
    reskia_surface_t *native_surface = reskia_surface_borrow_from_handle(surface);
    REQUIRE(SkSurface_width(native_surface) == width && SkSurface_height(native_surface) == height);
    reskia_canvas_t *canvas = SkSurface_getCanvas(native_surface);
    paint = SkPaint_new();
    rect = SkRect_MakeXYWH(8.0f, 8.0f, 16.0f, 16.0f);
    REQUIRE(canvas && paint && rect != 0);
    SkCanvas_clearColor(canvas, 0xff0000ff); // Blue.
    SkPaint_setColor(paint, 0xffff0000); // Red.
    SkCanvas_drawRect(canvas, rect, paint);
    REQUIRE(GrDirectContext_flushAndSubmitWithResult(context, true).success);

    static const GLubyte expected_background[] = {0, 0, 255, 255};
    static const GLubyte expected_shape[] = {255, 0, 0, 255};
    GLubyte background[4] = {0};
    GLubyte shape[4] = {0};
    bind_framebuffer(GL_FRAMEBUFFER, 0);
    read_pixels(16, 16, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, background);
    read_pixels(16, height - 17, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, shape);
    printf("[angle-metal] framebuffer 0, %dx%d, background RGBA=(%u,%u,%u,%u), "
           "shape RGBA=(%u,%u,%u,%u)\n", width, height,
           background[0], background[1], background[2], background[3], shape[0], shape[1], shape[2], shape[3]);
    REQUIRE(get_error() == GL_NO_ERROR);
    REQUIRE(memcmp(background, expected_background, sizeof(background)) == 0);
    REQUIRE(memcmp(shape, expected_shape, sizeof(shape)) == 0);
    passed = true;

cleanup:
    static_sk_rect_delete(rect);
    SkPaint_delete(paint);
    static_sk_surface_delete(surface);
    static_sk_color_space_delete(color_space);
    return passed;
}

int main(int argc, char *argv[]) {
    if (argc < 2 || argc > 3 || (argc == 3 && strcmp(argv[2], "--window") != 0)) {
        fprintf(stderr, "usage: %s /path/to/libEGL.dylib [--window]\n", argv[0]);
        return 1;
    }
    const bool windowed = argc == 3;
    void *egl = dlopen(argv[1], RTLD_NOW | RTLD_LOCAL);
    if (egl == NULL) {
        fprintf(stderr, "[angle-metal] %s\n", dlerror());
        return 1;
    }

#define EGL_PROC(type, name) const type name = (type)dlsym(egl, #name)
    EGL_PROC(PFNEGLGETPROCADDRESSPROC, eglGetProcAddress);
    EGL_PROC(PFNEGLGETERRORPROC, eglGetError);
    EGL_PROC(PFNEGLINITIALIZEPROC, eglInitialize);
    EGL_PROC(PFNEGLBINDAPIPROC, eglBindAPI);
    EGL_PROC(PFNEGLCHOOSECONFIGPROC, eglChooseConfig);
    EGL_PROC(PFNEGLCREATECONTEXTPROC, eglCreateContext);
    EGL_PROC(PFNEGLCREATEPBUFFERSURFACEPROC, eglCreatePbufferSurface);
    EGL_PROC(PFNEGLCREATEWINDOWSURFACEPROC, eglCreateWindowSurface);
    EGL_PROC(PFNEGLMAKECURRENTPROC, eglMakeCurrent);
    EGL_PROC(PFNEGLQUERYSURFACEPROC, eglQuerySurface);
    EGL_PROC(PFNEGLQUERYSTRINGPROC, eglQueryString);
    EGL_PROC(PFNEGLSWAPBUFFERSPROC, eglSwapBuffers);
    EGL_PROC(PFNEGLDESTROYSURFACEPROC, eglDestroySurface);
    EGL_PROC(PFNEGLDESTROYCONTEXTPROC, eglDestroyContext);
    EGL_PROC(PFNEGLTERMINATEPROC, eglTerminate);
    EGL_PROC(PFNEGLRELEASETHREADPROC, eglReleaseThread);
#undef EGL_PROC

    EGLDisplay display = EGL_NO_DISPLAY;
    EGLContext egl_context = EGL_NO_CONTEXT;
    EGLSurface drawable = EGL_NO_SURFACE;
    reskia_direct_context_t *context = NULL;
    reskia_direct_context_t *failed_context = NULL;
    void *window = NULL;
    int result = 1;

    REQUIRE(eglGetProcAddress && eglGetError && eglInitialize && eglBindAPI && eglChooseConfig &&
            eglCreateContext && eglCreatePbufferSurface && eglCreateWindowSurface && eglMakeCurrent &&
            eglQuerySurface && eglQueryString && eglSwapBuffers && eglDestroySurface && eglDestroyContext &&
            eglTerminate && eglReleaseThread);
    const PFNEGLGETPLATFORMDISPLAYEXTPROC get_platform_display =
            (PFNEGLGETPLATFORMDISPLAYEXTPROC)eglGetProcAddress("eglGetPlatformDisplayEXT");
    REQUIRE(get_platform_display != NULL);
    const EGLint platform_attribs[] = {
        EGL_PLATFORM_ANGLE_TYPE_ANGLE, EGL_PLATFORM_ANGLE_TYPE_METAL_ANGLE, EGL_NONE,
    };
    display = get_platform_display(EGL_PLATFORM_ANGLE_ANGLE, (void *)EGL_DEFAULT_DISPLAY, platform_attribs);
    REQUIRE(display != EGL_NO_DISPLAY && eglInitialize(display, NULL, NULL));
    REQUIRE(eglBindAPI(EGL_OPENGL_ES_API));

    const EGLint config_attribs[] = {
        EGL_SURFACE_TYPE, windowed ? EGL_WINDOW_BIT : EGL_PBUFFER_BIT,
        EGL_RENDERABLE_TYPE, EGL_OPENGL_ES3_BIT,
        EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8,
        EGL_SAMPLE_BUFFERS, 0, EGL_NONE,
    };
    EGLConfig config = NULL;
    EGLint configs = 0;
    REQUIRE(eglChooseConfig(display, config_attribs, &config, 1, &configs) && configs == 1);
    const EGLint context_attribs[] = {EGL_CONTEXT_CLIENT_VERSION, 3, EGL_NONE};
    egl_context = eglCreateContext(display, config, EGL_NO_CONTEXT, context_attribs);
    REQUIRE(egl_context != EGL_NO_CONTEXT);
    if (windowed) {
        void *metal_layer = NULL;
        window = angle_test_window_open(96, 64, &metal_layer);
        REQUIRE(window && metal_layer);
        drawable = eglCreateWindowSurface(display, config, (EGLNativeWindowType)metal_layer, NULL);
    } else {
        const EGLint pbuffer_attribs[] = {EGL_WIDTH, 64, EGL_HEIGHT, 64, EGL_NONE};
        drawable = eglCreatePbufferSurface(display, config, pbuffer_attribs);
    }
    REQUIRE(drawable != EGL_NO_SURFACE && eglMakeCurrent(display, drawable, drawable, egl_context));

    struct gles_loader loader = {eglGetProcAddress, NULL};
    const PFNGLGETSTRINGPROC get_string = (PFNGLGETSTRINGPROC)get_gles_proc(&loader, "glGetString");
    REQUIRE(get_string != NULL);
    const char *renderer = (const char *)get_string(GL_RENDERER);
    const char *version = (const char *)get_string(GL_VERSION);
    const char *egl_version = eglQueryString(display, EGL_VERSION);
    REQUIRE(renderer && version && egl_version);
    printf("[angle-metal] %s, EGL_VERSION=%s\nGL_VERSION=%s\nGL_RENDERER=%s\n",
           windowed ? "window" : "pbuffer", egl_version, version, renderer);
    REQUIRE(strstr(renderer, "ANGLE") && strstr(renderer, "Metal"));

    loader.omit = "glDrawArrays";
    failed_context = Reskia_GaneshContext_MakeGLES(get_gles_proc, &loader);
    REQUIRE(failed_context == NULL);
    loader.omit = NULL;
    context = Reskia_GaneshContext_MakeGLES(get_gles_proc, &loader);
    REQUIRE(context != NULL);

    EGLint width = 0;
    EGLint height = 0;
    REQUIRE(eglQuerySurface(display, drawable, EGL_WIDTH, &width));
    REQUIRE(eglQuerySurface(display, drawable, EGL_HEIGHT, &height));
    REQUIRE(draw_and_read(context, &loader, width, height));
    if (windowed) {
        REQUIRE(eglSwapBuffers(display, drawable));
        REQUIRE(angle_test_window_resize(window, 144, 112));
        // ANGLE updates its known size when it acquires the next Metal drawable.
        const PFNGLCLEARPROC clear = (PFNGLCLEARPROC)get_gles_proc(&loader, "glClear");
        REQUIRE(clear != NULL);
        clear(GL_COLOR_BUFFER_BIT);
        EGLint resized_width = 0;
        EGLint resized_height = 0;
        REQUIRE(eglQuerySurface(display, drawable, EGL_WIDTH, &resized_width));
        REQUIRE(eglQuerySurface(display, drawable, EGL_HEIGHT, &resized_height));
        REQUIRE(resized_width != width && resized_height != height);
        GrDirectContext_resetContext(context, UINT32_MAX);
        REQUIRE(draw_and_read(context, &loader, resized_width, resized_height));
        REQUIRE(eglSwapBuffers(display, drawable));
    }

    result = 0;
cleanup:
    if (result && eglGetError) {
        fprintf(stderr, "[angle-metal] EGL error: 0x%x\n", eglGetError());
    }
    Reskia_DirectContext_Release(failed_context);
    Reskia_DirectContext_Release(context);
    if (display != EGL_NO_DISPLAY) {
        bool released = eglMakeCurrent(display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
        if (drawable != EGL_NO_SURFACE) {
            released = eglDestroySurface(display, drawable) && released;
        }
        if (egl_context != EGL_NO_CONTEXT) {
            released = eglDestroyContext(display, egl_context) && released;
        }
        released = eglTerminate(display) && released;
        released = eglReleaseThread() && released;
        if (!released) {
            fprintf(stderr, "[angle-metal] failed to release EGL: 0x%x\n", eglGetError());
            result = 1;
        }
    }
    angle_test_window_close(window);
    dlclose(egl);
    return result;
}

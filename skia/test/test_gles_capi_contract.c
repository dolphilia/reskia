#include "capi/sk_gpu_context.h"
#include "capi/sk_surface_gpu.h"

#include <stdio.h>

static reskia_gles_proc_t missing_proc(void *user_data, const char *name) {
    (void)name;
    ++*(int *)user_data;
    return NULL;
}

static bool check(bool condition, const char *message) {
    if (!condition) {
        fprintf(stderr, "[gles-capi-contract] %s\n", message);
    }
    return condition;
}

int main(void) {
    int calls = 0;
    reskia_direct_context_t *failed = Reskia_GaneshContext_MakeGLES(missing_proc, &calls);
    if (!check(failed == NULL, "an unresolved GLES interface must fail") ||
        !check((calls > 0) == RESKIA_TEST_GPU_GLES, "only a GLES build may call the loader") ||
        !check(Reskia_GaneshContext_MakeGLES(NULL, NULL) == NULL, "a missing loader must fail")) {
        Reskia_DirectContext_Release(failed);
        return 1;
    }

    const reskia_gpu_gl_framebuffer_t framebuffer = {0, 32, 32, 0x8058, 0, 0}; // GL_RGBA8
    const reskia_image_info_color_type_t rgba8888 = 4; // kRGBA_8888_SkColorType
    const reskia_gpu_surface_origin_t origin = RESKIA_GPU_SURFACE_ORIGIN_BOTTOM_LEFT;
    sk_surface_t surface = 123;
    reskia_gpu_surface_status_t status = Reskia_GaneshSurface_WrapGLFramebuffer(
            NULL, &framebuffer, origin, rgba8888, 0, NULL, &surface);
    if (!check(status == RESKIA_GPU_SURFACE_STATUS_INVALID_ARGUMENT && surface == 0,
               "a missing context must fail and clear the output")) {
        return 1;
    }

    reskia_direct_context_t *mock = GrDirectContext_MakeMock();
    if (mock != NULL) {
        const reskia_gpu_surface_status_t expected = RESKIA_TEST_GPU_GLES
                ? RESKIA_GPU_SURFACE_STATUS_BACKEND_MISMATCH : RESKIA_GPU_SURFACE_STATUS_UNSUPPORTED;
        surface = 123;
        status = Reskia_GaneshSurface_WrapGLFramebuffer(
                mock, &framebuffer, origin, rgba8888, 0, NULL, &surface);
        Reskia_DirectContext_Release(mock);
        if (!check(status == expected && surface == 0, "unavailable backend must clear the output")) {
            return 1;
        }
    }
    return 0;
}

# macOS で ANGLE Metal を Ganesh から使う

## Producer のビルド設定

macOS arm64 では `skia` を CMake の入口とし、Ganesh と GLES を有効にします。以下の `source` 構成は SVG を取り込み、HarfBuzz を含む依存が揃っていれば SkParagraph を同時に有効化できます。

```sh
cmake -S skia -B skia/cmake-build-gles -G Ninja \
  -DRESKIA_DEPS_MODE=source \
  -DRESKIA_ENABLE_GPU_GANESH=ON \
  -DRESKIA_ENABLE_GPU_GLES=ON \
  -DRESKIA_ENABLE_SKPARAGRAPH=ON
cmake --build skia/cmake-build-gles
```

利用側が ANGLE の EGL と GLES をロードし、EGL の display、context、surface の生成と寿命を管理します。Reskia は利用側のローダーから GL 関数を取得します。`RESKIA_ENABLE_GPU_METAL` は Reskia のネイティブ Metal バックエンドを選択する独立した設定です。

## C17 からの呼び出し

公開ヘッダーは `capi/sk_gpu_context.h` と `capi/sk_surface_gpu.h` です。`capi/reskia_ffi.h` からも利用できます。
`Reskia_GaneshContext_MakeGLES` は `GrGLMakeAssembledGLESInterface` と `GrDirectContexts::MakeGL` を使い、GL インターフェースの参照管理を Ganesh に任せます。ラップ関数は `GrBackendRenderTargets::MakeGL` で C の記述子を Skia のレンダーターゲットに変換します。

1. `EGL_PLATFORM_ANGLE_ANGLE` の `EGL_PLATFORM_ANGLE_TYPE_ANGLE` に `EGL_PLATFORM_ANGLE_TYPE_METAL_ANGLE` を指定します。EGL の描画先を作り、描画スレッドで `eglMakeCurrent` を呼びます。
2. `Reskia_GaneshContext_MakeGLES` に、`eglGetProcAddress` などを呼ぶ `reskia_gles_get_proc_t` を渡します。ローダーは取得できない名前に対して `NULL` を返します。必要な関数を解決できない場合、Ganesh の初期化に失敗した場合、GLES が無効な場合は、生成関数が `NULL` を返します。解決済みアドレスと EGL コンテキストは Ganesh の解放まで有効に保ちます。
3. `reskia_gpu_gl_framebuffer_t` に FBO ID、実ピクセルの幅と高さ、`GL_RGBA8` などの内部形式、`GL_SAMPLES` と `GL_STENCIL_BITS` の値を入れます。既定の FBO は ID `0` です。`Reskia_GaneshSurface_WrapGLFramebuffer` に記述子と原点、Skia ABI の色型、色空間ハンドルを渡します。試験で使う組み合わせは `GL_RGBA8`、色型 `4`（`kRGBA_8888_SkColorType`）、`SkColorSpace_MakeSRGB`、`RESKIA_GPU_SURFACE_ORIGIN_BOTTOM_LEFT` です。
4. `reskia_surface_borrow_from_handle` と `SkSurface_getCanvas` で Canvas を借用し、既存の C API で描画します。`Reskia_DirectContext_FlushAndSubmit` などで提出し、ウィンドウでは `eglSwapBuffers` で表示します。
5. リサイズ時は古い SkSurface の描画を完了し、`static_sk_surface_delete` でハンドルを解放します。新しい drawable の実ピクセル寸法で SkSurface を作り直します。ANGLE Metal では次の drawable を取り出すまで `eglQuerySurface` が以前の寸法を返す場合があります。ウィンドウ試験ではリサイズ後に既定 FBO を GL で一度クリアし、サイズを問い合わせてから `GrDirectContext_resetContext` を呼び、再び Ganesh で描画します。
6. 終了時は同じスレッドで同じ EGL コンテキストをカレントに保ち、SkSurface と関連する Ganesh オブジェクトを解放したあとに `Reskia_DirectContext_Release` を呼びます。その後 EGL をアンバインドして破棄します。外部 FBO とアタッチメントは SkSurface の寿命と描画の完了まで利用側が保持します。

ラップが失敗すると `out_surface` は `0` になります。無効な寸法などは `INVALID_ARGUMENT`、利用できない構成は `UNSUPPORTED`、異なる Ganesh バックエンドは `BACKEND_MISMATCH` です。C17 の利用例は [ANGLE Metal の試験コード](../../../skia/test/test_angle_metal_capi_smoke.c) にあります。

## 固定した実行試験

固定バイナリは Electron `v43.8.10` の `electron-v43.8.10-darwin-arm64.zip` に同梱された `libEGL.dylib` と `libGLESv2.dylib` です。アーカイブの SHA-256 は `4e63242d2e5e08b6cfc203304c6f62c561eea574cb4065a626d488b38bff78f7` です。実行時に表示された ANGLE は `2.1.28055`、識別子は `29fc8ab83da9` です。コンパイル時の EGL・GLES ヘッダーには Chromium `150.0.7871.250` が参照する ANGLE `c5bf49e78850a5335a8fa2a7bfb53b559fbfc927` を使用しました。Skia の固定版は `92b1f4ed4c32e0d52ef09690da4d7c015d74dace` です。 [Electron リリース](https://github.com/electron/electron/releases/tag/v43.8.10) · [Chromium DEPS](https://github.com/chromium/chromium/blob/150.0.7871.250/DEPS)

上の構成に次のオプションを追加すると、CTest に pbuffer 試験が登録されます。`libEGL.dylib` と `libGLESv2.dylib` を同じディレクトリに置いてください。

```sh
cmake -S skia -B skia/cmake-build-gles \
  -DRESKIA_BUILD_TESTS=ON \
  -DRESKIA_ANGLE_TEST_INCLUDE_DIR=/path/to/angle/include \
  -DRESKIA_ANGLE_TEST_EGL_LIBRARY=/path/to/libEGL.dylib
cmake --build skia/cmake-build-gles
ctest --test-dir skia/cmake-build-gles -V -R 'c_skia_(gles_capi_contract|angle_metal_pbuffer)$'
skia/cmake-build-gles/test_angle_metal_capi_smoke /path/to/libEGL.dylib --window
```

pbuffer 試験はフレームバッファ `0` の 64×64 ピクセルを読み返します。画面表示は別の `--window` 実行で扱い、Cocoa ウィンドウへのスワップと、リサイズ後の SkSurface 再作成およびピクセルの読み返しを検証します。GLES を無効にしたビルドでは `c_skia_gles_capi_contract` でスタブの戻り値を検証できます。

Reskia `3a5ced1c91ff67ffc6cf46490e3ec43c77259a14` を起点とした作業ツリーで、`GL_RENDERER` は `ANGLE (Apple, ANGLE Metal Renderer: Apple M1 Pro, Version 15.8.3 (Build 24H241))` でした。64×64 の pbuffer と、192×128 から 288×224 にリサイズしたウィンドウで、背景の RGBA `(0, 0, 255, 255)` と矩形の RGBA `(255, 0, 0, 255)` を確認しました。

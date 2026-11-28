list(APPEND SOURCE_FILES
        src/android/SkAnimatedImage.cpp
        src/core/SkArenaAlloc.cpp
        src/core/SkBase64.cpp
        src/core/SkBezierCurves.cpp
        src/core/SkBlockAllocator.cpp
        src/core/SkBuffer.cpp
        src/core/SkContainers.cpp
        src/core/SkCubics.cpp
        src/core/SkDebug.cpp
        src/core/SkDeque.cpp
        src/core/SkFloatingPoint.cpp
        src/core/SkHalf.cpp
        src/core/SkLog.cpp
        src/core/SkMalloc.cpp
        src/core/SkMathPriv.cpp
        src/core/SkQuads.cpp
        src/core/SkSafeMath.cpp
        src/core/SkSemaphore.cpp
        src/core/SkSharedMutex.cpp
        src/core/SkSpinlock.cpp
        src/core/SkTDArray.cpp
        src/core/SkThreadID.cpp
        src/core/SkTime.cpp
        src/core/SkTSearch.cpp
        src/core/SkUTF.cpp
        src/core/SkUtils.cpp
        src/codec/SkAndroidCodec.cpp
        src/codec/SkAndroidCodecAdapter.cpp
        src/codec/SkBmpBaseCodec.cpp
        src/codec/SkBmpCodec.cpp
        src/codec/SkBmpMaskCodec.cpp
        src/codec/SkBmpRLECodec.cpp
        src/codec/SkBmpStandardCodec.cpp
        src/codec/SkCodec.cpp
        src/codec/SkCodecColorProfile.cpp
        src/codec/SkCodecImageGenerator.cpp
        src/codec/SkColorPalette.cpp
        src/codec/SkEncodedInfo.cpp
        src/codec/SkExif.cpp
        src/codec/SkGainmapInfo.cpp
        src/codec/SkHdrAgtm.cpp
        src/codec/SkHdrAgtmParse.cpp
        src/codec/SkHdrMetadata.cpp
        src/codec/SkIcoCodec.cpp
        src/codec/SkImageGenerator_FromEncoded.cpp
        src/codec/SkJpegCodec.cpp
        src/codec/SkJpegDecoderMgr.cpp
        src/codec/SkJpegMetadataDecoderImpl.cpp
        src/codec/SkJpegMultiPicture.cpp
        src/codec/SkJpegSegmentScan.cpp
        src/codec/SkJpegSourceMgr.cpp
        src/codec/SkJpegUtility.cpp
        src/codec/SkMaskSwizzler.cpp
        src/codec/SkParseEncodedOrigin.cpp
        src/codec/SkPixmapUtils.cpp
        src/codec/SkPngCodecBase.cpp
        src/codec/SkPngCodec.cpp
        src/codec/SkPngCompositeChunkReader.cpp
        src/codec/SkSampledCodec.cpp
        src/codec/SkSampler.cpp
        src/codec/SkSwizzler.cpp
        src/codec/SkTiffUtility.cpp
        src/codec/SkWbmpCodec.cpp
        src/codec/SkWebpCodec.cpp
        src/capture/SkCapture.cpp
        src/capture/SkCaptureCanvas.cpp
        src/capture/SkCaptureManager.cpp
        src/core/SkAAClip.cpp
        src/core/SkAlphaRuns.cpp
        src/core/SkAnalyticEdge.cpp
        src/core/SkAnnotation.cpp
        src/core/SkATrace.cpp
        src/core/SkAutoPixmapStorage.cpp
        src/core/SkBBHFactory.cpp
        src/core/SkBitmap.cpp
        src/core/SkBitmapCache.cpp
        src/core/SkBitmapDevice.cpp
        src/core/SkBitmapProcState_matrixProcs.cpp
        src/core/SkBitmapProcState_opts_ssse3.cpp
        src/core/SkBitmapProcState_opts.cpp
        src/core/SkBitmapProcState.cpp
        src/core/SkBlendMode.cpp
        src/core/SkBlendModeBlender.cpp
        src/core/SkBlitMask_opts_ssse3.cpp
        src/core/SkBlitMask_opts.cpp
        src/core/SkBlitRow_D32.cpp
        src/core/SkBlitRow_opts_ml3.cpp
        src/core/SkBlitRow_opts.cpp
        src/core/SkBlitter_A8.cpp
        src/core/SkBlitter_ARGB32.cpp
        src/core/SkBlitter_Sprite.cpp
        src/core/SkBlitter.cpp
        src/core/SkBlurEngine.cpp
        src/core/SkBlurMask.cpp
        src/core/SkBlurMaskFilterImpl.cpp
        src/core/SkCachedData.cpp
        src/core/SkCanvas_Raster.cpp
        src/core/SkCanvas.cpp
        src/core/SkCanvasPriv.cpp
        src/core/SkCapabilities.cpp
        src/core/SkChecksum.cpp
        src/core/SkClipStack.cpp
        src/core/SkClipStackDevice.cpp
        src/core/SkColor.cpp
        src/core/SkColorFilter.cpp
        src/core/SkColorSpace.cpp
        src/core/SkColorSpaceXformSteps.cpp
        src/core/SkColorTable.cpp
        src/core/SkCompressedDataUtils.cpp
        src/core/SkContourMeasure.cpp
        src/core/SkConvertPixels.cpp
        src/core/RasterContext.cpp
        src/core/SkContext.cpp
        src/core/SkSharedContext.cpp
        src/core/SkCpu.cpp
        src/core/Recorder.cpp
        src/core/SkCubicClipper.cpp
        src/core/SkCubicMap.cpp
        src/core/SkData.cpp
        src/core/SkDataTable.cpp
        src/core/SkDescriptor.cpp
        src/core/SkDevice.cpp
        src/core/SkDistanceFieldGen.cpp
        src/core/SkDocument.cpp
        src/core/SkDraw_atlas.cpp
        src/core/SkDraw_text.cpp
        src/core/SkDraw_vertices.cpp
        src/core/SkDraw.cpp
        src/core/SkDrawable.cpp
        src/core/SkDrawShadowInfo.cpp
        src/core/SkEdge.cpp
        src/core/SkEdgeBuilder.cpp
        src/core/SkEdgeClipper.cpp
        src/core/SkExecutor.cpp
        src/core/SkFlattenable.cpp
        src/core/SkFont_serial.cpp
        src/core/SkFont.cpp
        src/core/SkFontDescriptor.cpp
        src/core/SkFontMetricsPriv.cpp
        src/core/SkFontMgr.cpp
        src/core/SkFontStream.cpp
        src/core/SkGaussFilter.cpp
        src/core/SkGeometry.cpp
        src/core/SkGlobalInitialization_core.cpp
        src/core/SkGlyph.cpp
        src/core/SkGlyphRunPainter.cpp
        src/core/SkGraphics.cpp
        src/core/SkIDChangeListener.cpp
        src/core/SkImageFilter.cpp
        src/core/SkImageFilterCache.cpp
        src/core/SkImageFilterTypes.cpp
        src/core/SkImageGenerator.cpp
        src/core/SkImageInfo.cpp
        src/core/SkLatticeIter.cpp
        src/core/SkLineClipper.cpp
        src/core/SkLocalMatrixImageFilter.cpp
        src/core/SkM44.cpp
        src/core/SkMallocPixelRef.cpp
        src/core/SkMask.cpp
        src/core/SkMasks.cpp
        src/core/SkMaskBlurFilter.cpp
        src/core/SkMaskCache.cpp
        src/core/SkMaskFilter.cpp
        src/core/SkMaskFilterBase.cpp
        src/core/SkMaskGamma.cpp
        src/core/SkMatrix.cpp
        src/core/SkMatrixInvert.cpp
        src/core/SkMD5.cpp
        src/core/SkMemset_opts_avx.cpp
        src/core/SkMemset_opts_erms.cpp
        src/core/SkMemset_opts.cpp
        src/core/SkMesh.cpp
        src/core/SkMipmap.cpp
        src/core/SkMipmapAccessor.cpp
        src/core/SkMipmapBuilder.cpp
        src/core/SkMipmapDrawDownSampler.cpp
        src/core/SkMipmapHQDownSampler.cpp
        src/core/SkOpts.cpp
        src/core/SkOverdrawCanvas.cpp
        src/core/SkPaint.cpp
        src/core/SkPaintPriv.cpp
        src/core/SkPath_serial.cpp
        src/core/SkPath.cpp
        src/core/SkPathBuilder.cpp
        src/core/SkPathData.cpp
        src/core/SkPathDump.cpp
        src/core/SkPathEffect.cpp
        src/core/SkPathIter.cpp
        src/core/SkPathMeasure.cpp
        src/core/SkPathPriv.cpp
        src/core/SkPathRaw.cpp
        src/core/SkPathRawShapes.cpp
        src/core/SkPath_interpolate.cpp
        src/core/SkPathUtils.cpp
        src/core/SkPicture.cpp
        src/core/SkPictureData.cpp
        src/core/SkPictureFlat.cpp
        src/core/SkPicturePlayback.cpp
        src/core/SkPictureRecord.cpp
        src/core/SkPictureRecorder.cpp
        src/core/SkPixelStorage.cpp
        src/core/SkPixelRef.cpp
        src/core/SkPixmap.cpp
        src/core/SkPixmapDraw.cpp
        src/core/SkPoint.cpp
        src/core/SkPoint3.cpp
        src/utils/SkLogHandler.cpp
        src/core/SkPrebuiltCompat.cpp
        src/core/SkPtrRecorder.cpp
        src/core/SkQuadClipper.cpp
        src/core/SkRasterClip.cpp
        src/core/SkRasterPipeline.cpp
        src/core/SkRasterPipelineBlitter.cpp
        src/core/SkReadBuffer.cpp
        src/core/SkReadPixelsRec.cpp
        src/core/SkRecord.cpp
        src/core/SkRecordCanvas.cpp
        src/core/SkRecordDraw.cpp
        src/core/SkRecordedDrawable.cpp
        src/core/SkRecordOpts.cpp
        src/core/SkRecords.cpp
        src/core/SkRect.cpp
        src/core/SkRegion_path.cpp
        src/core/SkRegion.cpp
        src/core/SkResourceCache.cpp
        src/core/SkSynchronizedResourceCache.cpp
        src/core/SkRRect.cpp
        src/core/SkRSXform.cpp
        src/core/SkRTree.cpp
        src/core/SkKnownRuntimeEffects.cpp
        src/core/SkRuntimeBlender.cpp
        src/core/SkRuntimeEffect.cpp
        src/core/SkScalar.cpp
        src/core/SkScalerContext.cpp
        src/core/SkScan_AAAPath.cpp
        src/core/SkScan_Antihair.cpp
        src/core/SkScan_AntiPath.cpp
        src/core/SkScan_Hairline.cpp
        src/core/SkScan_Path.cpp
        src/core/SkScan.cpp
        src/core/SkSLTypeShared.cpp
        src/core/SkSpecialImage.cpp
        src/core/SkSpriteBlitter_ARGB32.cpp
        src/core/SkStream.cpp
        src/core/SkStrike.cpp
        src/core/SkStrikeCache.cpp
        src/core/SkStrikeRef.cpp
        src/core/SkStrikeSpec.cpp
        src/core/SkString.cpp
        src/core/SkStringUtils.cpp
        src/core/SkStroke.cpp
        src/core/SkStrokeRec.cpp
        src/core/SkStrokerPriv.cpp
        src/core/SkSwizzle.cpp
        src/core/SkSwizzler_opts_ml3.cpp
        src/core/SkSwizzler_opts_ssse3.cpp
        src/core/SkSwizzler_opts.cpp
        src/core/SkTaskGroup.cpp
        src/core/SkTextBlob.cpp
        src/core/SkTypeface_remote.cpp
        src/core/SkTypeface.cpp
        src/core/SkTypefaceCache.cpp
        src/core/SkUnPreMultiply.cpp
        src/core/SkUnspannedApiCompat.cpp
        src/core/SkVertices.cpp
        src/core/SkVertState.cpp
        src/core/SkWriteBuffer.cpp
        src/core/SkWritePixelsRec.cpp
        src/core/SkWriter32.cpp
        src/core/SkYUVAInfo.cpp
        src/core/SkYUVAPixmaps.cpp
        src/core/SkYUVMath.cpp
        src/core/SkYUVPlanesCache.cpp
        src/effects/colorfilters/SkBlendModeColorFilter.cpp
        src/effects/colorfilters/SkColorFilterBase.cpp
        src/effects/colorfilters/SkColorSpaceXformColorFilter.cpp
        src/effects/colorfilters/SkComposeColorFilter.cpp
        src/effects/colorfilters/SkGaussianColorFilter.cpp
        src/effects/colorfilters/SkMatrixColorFilter.cpp
        src/effects/colorfilters/SkRuntimeColorFilter.cpp
        src/effects/colorfilters/SkTableColorFilter.cpp
        src/effects/colorfilters/SkWorkingFormatColorFilter.cpp
        src/effects/imagefilters/SkBlendImageFilter.cpp
        src/effects/imagefilters/SkBlurImageFilter.cpp
        src/effects/imagefilters/SkColorFilterImageFilter.cpp
        src/effects/imagefilters/SkComposeImageFilter.cpp
        src/effects/imagefilters/SkCropImageFilter.cpp
        src/effects/imagefilters/SkDisplacementMapImageFilter.cpp
        src/effects/imagefilters/SkDropShadowImageFilter.cpp
        src/effects/imagefilters/SkImageImageFilter.cpp
        src/effects/imagefilters/SkLightingImageFilter.cpp
        src/effects/imagefilters/SkMagnifierImageFilter.cpp
        src/effects/imagefilters/SkMatrixConvolutionImageFilter.cpp
        src/effects/imagefilters/SkMatrixTransformImageFilter.cpp
        src/effects/imagefilters/SkMergeImageFilter.cpp
        src/effects/imagefilters/SkMorphologyImageFilter.cpp
        src/effects/imagefilters/SkPictureImageFilter.cpp
        src/effects/imagefilters/SkRuntimeImageFilter.cpp
        src/effects/imagefilters/SkShaderImageFilter.cpp
        src/effects/Sk1DPathEffect.cpp
        src/effects/Sk2DPathEffect.cpp
        src/effects/SkBlenders.cpp
        src/effects/SkColorMatrix.cpp
        src/effects/SkColorMatrixFilter.cpp
        src/effects/SkCornerPathEffect.cpp
        src/effects/SkDashPathEffect.cpp
        src/effects/SkDiscretePathEffect.cpp
        src/effects/SkEmbossMask.cpp
        src/effects/SkEmbossMaskFilter.cpp
        src/effects/SkHighContrastFilter.cpp
        src/effects/SkShaderMaskFilterImpl.cpp
        src/effects/SkTableMaskFilter.cpp
        src/effects/SkTrimPathEffect.cpp
        src/encode/SkEncoder.cpp
        src/encode/SkICC.cpp
        src/encode/SkPngEncoderBase.cpp
        src/image/SkImage_AndroidFactories.cpp
        src/image/SkImage_Base.cpp
        src/image/SkImage_Lazy.cpp
        src/image/SkImage_LazyFactories.cpp
        src/image/SkImage_Picture.cpp
        src/image/SkImage_Raster.cpp
        src/image/SkImage_RasterFactories.cpp
        src/image/SkImage.cpp
        src/image/SkPictureImageGenerator.cpp
        src/image/SkRescaleAndReadPixels.cpp
        src/image/SkSurface_Base.cpp
        src/image/SkSurface_Null.cpp
        src/image/SkSurface_Raster.cpp
        src/image/SkSurface.cpp
        src/image/SkTiledImageUtils.cpp
        src/lazy/SkDiscardableMemoryPool.cpp
        src/opts/SkOpts_ml3.cpp
        src/opts/SkOpts_ml4.cpp
        src/pathops/SkAddIntersections.cpp
        src/pathops/SkDConicLineIntersection.cpp
        src/pathops/SkDCubicLineIntersection.cpp
        src/pathops/SkDCubicToQuads.cpp
        src/pathops/SkDLineIntersection.cpp
        src/pathops/SkDQuadLineIntersection.cpp
        src/pathops/SkIntersections.cpp
        src/pathops/SkOpAngle.cpp
        src/pathops/SkOpBuilder.cpp
        src/pathops/SkOpCoincidence.cpp
        src/pathops/SkOpContour.cpp
        src/pathops/SkOpCubicHull.cpp
        src/pathops/SkOpEdgeBuilder.cpp
        src/pathops/SkOpSegment.cpp
        src/pathops/SkOpSpan.cpp
        src/pathops/SkPathOpsAsWinding.cpp
        src/pathops/SkPathOpsCommon.cpp
        src/pathops/SkPathOpsConic.cpp
        src/pathops/SkPathOpsCubic.cpp
        src/pathops/SkPathOpsCurve.cpp
        src/pathops/SkPathOpsDebug.cpp
        src/pathops/SkPathOpsLine.cpp
        src/pathops/SkPathOpsOp.cpp
        src/pathops/SkPathOpsQuad.cpp
        src/pathops/SkPathOpsRect.cpp
        src/pathops/SkPathOpsSimplify.cpp
        src/pathops/SkPathOpsTightBounds.cpp
        src/pathops/SkPathOpsTSect.cpp
        src/pathops/SkPathOpsTypes.cpp
        src/pathops/SkPathOpsWinding.cpp
        src/pathops/SkPathWriter.cpp
        src/pathops/SkReduceOrder.cpp
        src/ports/SkLog_stdio.cpp
        src/ports/SkGlobalInitialization_default.cpp
        src/ports/SkMemory_malloc.cpp
        src/ports/SkOSFile_stdio.cpp
        src/shaders/gradients/SkConicalGradient.cpp
        src/shaders/gradients/SkGradientBaseShader.cpp
        src/shaders/gradients/SkLinearGradient.cpp
        src/shaders/gradients/SkRadialGradient.cpp
        src/shaders/gradients/SkSweepGradient.cpp
        src/shaders/SkBitmapProcShader.cpp
        src/shaders/SkBlendShader.cpp
        src/shaders/SkColorFilterShader.cpp
        src/shaders/SkColorShader.cpp
        src/shaders/SkCoordClampShader.cpp
        src/shaders/SkEmptyShader.cpp
        src/shaders/SkGainmapShader.cpp
        src/shaders/SkImageShader.cpp
        src/shaders/SkLocalMatrixShader.cpp
        src/shaders/SkPerlinNoiseShaderImpl.cpp
        src/shaders/SkPictureShader.cpp
        src/shaders/SkRuntimeShader.cpp
        src/shaders/SkShader.cpp
        src/shaders/SkShaderBase.cpp
        src/shaders/SkTransformShader.cpp
        src/shaders/SkTriColorShader.cpp
        src/shaders/SkWorkingColorSpaceShader.cpp
        src/sksl/analysis/SkSLCanExitWithoutReturningValue.cpp
        src/sksl/analysis/SkSLCheckSymbolTableCorrectness.cpp
        src/sksl/analysis/SkSLCheckProgramStructure.cpp
        src/sksl/analysis/SkSLFinalizationChecks.cpp
        src/sksl/analysis/SkSLGetLoopControlFlowInfo.cpp
        src/sksl/analysis/SkSLGetLoopUnrollInfo.cpp
        src/sksl/analysis/SkSLGetReturnComplexity.cpp
        src/sksl/analysis/SkSLHasSideEffects.cpp
        src/sksl/analysis/SkSLIsConstantExpression.cpp
        src/sksl/analysis/SkSLIsDynamicallyUniformExpression.cpp
        src/sksl/analysis/SkSLIsSameExpressionTree.cpp
        src/sksl/analysis/SkSLIsTrivialExpression.cpp
        src/sksl/analysis/SkSLProgramUsage.cpp
        src/sksl/analysis/SkSLReturnsInputAlpha.cpp
        src/sksl/analysis/SkSLSpecialization.cpp
        src/sksl/analysis/SkSLSwitchCaseContainsExit.cpp
        src/sksl/analysis/SkSLSymbolTableStackBuilder.cpp
        src/sksl/codegen/SkSLGLSLCodeGenerator.cpp
        src/sksl/codegen/SkSLMetalCodeGenerator.cpp
        src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp
        src/sksl/codegen/SkSLRasterPipelineBuilder.cpp
        src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp
        src/sksl/codegen/SkSLSPIRVCodeGenerator.cpp
        src/sksl/codegen/SkSLWGSLCodeGenerator.cpp
        src/sksl/ir/SkSLBinaryExpression.cpp
        src/sksl/ir/SkSLBlock.cpp
        src/sksl/ir/SkSLChildCall.cpp
        src/sksl/ir/SkSLConstructor.cpp
        src/sksl/ir/SkSLConstructorArray.cpp
        src/sksl/ir/SkSLConstructorArrayCast.cpp
        src/sksl/ir/SkSLConstructorCompound.cpp
        src/sksl/ir/SkSLConstructorCompoundCast.cpp
        src/sksl/ir/SkSLConstructorDiagonalMatrix.cpp
        src/sksl/ir/SkSLConstructorMatrixResize.cpp
        src/sksl/ir/SkSLConstructorScalarCast.cpp
        src/sksl/ir/SkSLConstructorSplat.cpp
        src/sksl/ir/SkSLConstructorStruct.cpp
        src/sksl/ir/SkSLDiscardStatement.cpp
        src/sksl/ir/SkSLDoStatement.cpp
        src/sksl/ir/SkSLExpression.cpp
        src/sksl/ir/SkSLExpressionStatement.cpp
        src/sksl/ir/SkSLExtension.cpp
        src/sksl/ir/SkSLFieldAccess.cpp
        src/sksl/ir/SkSLForStatement.cpp
        src/sksl/ir/SkSLFunctionCall.cpp
        src/sksl/ir/SkSLFunctionDeclaration.cpp
        src/sksl/ir/SkSLFunctionDefinition.cpp
        src/sksl/ir/SkSLIfStatement.cpp
        src/sksl/ir/SkSLIndexExpression.cpp
        src/sksl/ir/SkSLInterfaceBlock.cpp
        src/sksl/ir/SkSLLayout.cpp
        src/sksl/ir/SkSLLiteral.cpp
        src/sksl/ir/SkSLModifierFlags.cpp
        src/sksl/ir/SkSLModifiersDeclaration.cpp
        src/sksl/ir/SkSLPostfixExpression.cpp
        src/sksl/ir/SkSLPrefixExpression.cpp
        src/sksl/ir/SkSLProgram.cpp
        src/sksl/ir/SkSLSetting.cpp
        src/sksl/ir/SkSLStructDefinition.cpp
        src/sksl/ir/SkSLSwitchCase.cpp
        src/sksl/ir/SkSLSwitchStatement.cpp
        src/sksl/ir/SkSLSwizzle.cpp
        src/sksl/ir/SkSLSymbol.cpp
        src/sksl/ir/SkSLSymbolTable.cpp
        src/sksl/ir/SkSLTernaryExpression.cpp
        src/sksl/ir/SkSLType.cpp
        src/sksl/ir/SkSLTypeReference.cpp
        src/sksl/ir/SkSLVarDeclarations.cpp
        src/sksl/ir/SkSLVariable.cpp
        src/sksl/ir/SkSLVariableReference.cpp
        src/sksl/SkSLAnalysis.cpp
        src/sksl/SkSLBuiltinTypes.cpp
        src/sksl/SkSLCompiler.cpp
        src/sksl/SkSLConstantFolder.cpp
        src/sksl/SkSLContext.cpp
        src/sksl/SkSLErrorReporter.cpp
        src/sksl/SkSLInliner.cpp
        src/sksl/SkSLIntrinsicList.cpp
        src/sksl/SkSLLexer.cpp
        src/sksl/SkSLMangler.cpp
        src/sksl/SkSLMemoryLayout.h
        src/sksl/SkSLModule.cpp
        src/sksl/SkSLModuleDataDefault.cpp
        src/sksl/SkSLGraphiteModules.cpp
        src/sksl/SkSLModuleLoader.cpp
        src/sksl/SkSLOperator.cpp
        src/sksl/SkSLOutputStream.cpp
        src/sksl/SkSLParser.cpp
        src/sksl/SkSLPool.cpp
        src/sksl/SkSLPosition.cpp
        src/sksl/SkSLSampleUsage.cpp
        src/sksl/SkSLString.cpp
        src/sksl/SkSLUtil.cpp
        src/sksl/tracing/SkSLDebugTracePlayer.cpp
        src/sksl/tracing/SkSLDebugTracePriv.cpp
        src/sksl/tracing/SkSLTraceHook.cpp
        src/sksl/transform/SkSLAddConstToVarModifiers.cpp
        src/sksl/transform/SkSLEliminateDeadFunctions.cpp
        src/sksl/transform/SkSLEliminateDeadGlobalVariables.cpp
        src/sksl/transform/SkSLEliminateDeadLocalVariables.cpp
        src/sksl/transform/SkSLEliminateEmptyStatements.cpp
        src/sksl/transform/SkSLEliminateUnnecessaryBraces.cpp
        src/sksl/transform/SkSLEliminateUnreachableCode.cpp
        src/sksl/transform/SkSLFindAndDeclareBuiltinFunctions.cpp
        src/sksl/transform/SkSLFindAndDeclareBuiltinStructs.cpp
        src/sksl/transform/SkSLFindAndDeclareBuiltinVariables.cpp
        src/sksl/transform/SkSLHoistSwitchVarDeclarationsAtTopLevel.cpp
        src/sksl/transform/SkSLRenamePrivateSymbols.cpp
        src/sksl/transform/SkSLReplaceConstVarsWithLiterals.cpp
        src/sksl/transform/SkSLReplaceSplatCastsWithSwizzles.cpp
        src/sksl/transform/SkSLRewriteIndexedSwizzle.cpp
        src/sksl/transform/SkSLTransform.cpp
        src/svg/SkSVGCanvas.cpp
        src/svg/SkSVGDevice.cpp
        src/text/GlyphRun.cpp
        src/text/SlugFromBuffer.cpp
        src/text/StrikeForGPU.cpp
        modules/skresources/src/SkAnimCodecPlayer.cpp
        modules/jsonreader/SkJSONReader.cpp
        src/utils/SkCamera.cpp
        src/utils/SkCanvasStack.cpp
        src/utils/SkCanvasStateUtils.cpp
        src/utils/SkCharToGlyphCache.cpp
        src/utils/SkClipStackUtils.cpp
        src/utils/SkCustomTypeface.cpp
        src/utils/SkDashPath.cpp
        src/utils/SkEventTracer.cpp
        src/utils/SkFloatToDecimal.cpp
        src/utils/SkJSONWriter.cpp
        src/utils/SkMatrix22.cpp
        src/utils/SkNullCanvas.cpp
        src/utils/SkNWayCanvas.cpp
        src/utils/SkOrderedFontMgr.cpp
        src/utils/SkOSPath.cpp
        src/utils/SkPaintFilterCanvas.cpp
        src/utils/SkParse.cpp
        src/utils/SkParseColor.cpp
        src/utils/SkParsePath.cpp
        src/utils/SkPatchUtils.cpp
        src/utils/SkPolyUtils.cpp
        src/utils/SkShaderUtils.cpp
        src/utils/SkShadowTessellator.cpp
        src/utils/SkShadowUtils.cpp
        src/utils/SkTextUtils.cpp
        src/xml/SkDOM.cpp
        src/xml/SkXMLParser.cpp
        src/xml/SkXMLWriter.cpp
)

if(RESKIA_ENABLE_AVIF)
    list(APPEND SOURCE_FILES src/codec/SkAvifCodec.cpp)
endif()

if(RESKIA_ENABLE_JPEGXL)
    list(APPEND SOURCE_FILES src/codec/SkJpegxlCodec.cpp)
endif()

if(RESKIA_ENABLE_JPEG_GAINMAP)
    list(APPEND SOURCE_FILES
            src/codec/SkJpegXmp.cpp
            src/codec/SkXmp.cpp
    )
endif()

if(RESKIA_ENABLE_FONTCONFIG_CAPI)
    if(UNIX)
        set(_reskia_fontconfig_sources
                src/ports/SkFontHost_FreeType_common.cpp
                src/ports/SkFontHost_FreeType.cpp
                src/ports/SkFontConfigInterface.cpp
                src/ports/SkFontConfigInterface_direct.cpp
                src/ports/SkFontConfigInterface_direct_factory.cpp
                src/ports/SkFontMgr_fontconfig.cpp
        )
        set(_reskia_fontconfig_missing "")
        foreach(_reskia_src IN LISTS _reskia_fontconfig_sources)
            if(NOT EXISTS "${PROJECT_SOURCE_DIR}/${_reskia_src}")
                list(APPEND _reskia_fontconfig_missing "${_reskia_src}")
            endif()
        endforeach()
        if(_reskia_fontconfig_missing)
            string(JOIN ", " _reskia_fontconfig_missing_joined ${_reskia_fontconfig_missing})
            message(WARNING
                    "RESKIA_ENABLE_FONTCONFIG_CAPI=ON is missing required source files: "
                    "${_reskia_fontconfig_missing_joined}")
        else()
            list(APPEND SOURCE_FILES ${_reskia_fontconfig_sources})
        endif()
    else()
        message(WARNING "RESKIA_ENABLE_FONTCONFIG_CAPI=ON is currently supported only on UNIX platforms.")
    endif()
endif()

if(RESKIA_ENABLE_RAW)
    if(EXISTS "${RESKIA_ROOT_DIR}/third_party/src/dng_sdk/source/dng_host.h"
            AND EXISTS "${RESKIA_ROOT_DIR}/third_party/src/piex/src/piex.h")
        list(APPEND SOURCE_FILES src/codec/SkRawCodec.cpp)
        file(GLOB DNG_SDK_SOURCES "${RESKIA_ROOT_DIR}/third_party/src/dng_sdk/source/*.cpp")
        list(FILTER DNG_SDK_SOURCES EXCLUDE REGEX ".*/dng_xmp(_sdk)?\\.cpp$")
        list(FILTER DNG_SDK_SOURCES EXCLUDE REGEX ".*/dng_validate\\.cpp$")
        list(APPEND SOURCE_FILES ${DNG_SDK_SOURCES})
        list(APPEND SOURCE_FILES
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/binary_parse/cached_paged_byte_array.cc"
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/binary_parse/range_checked_byte_ptr.cc"
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/image_type_recognition/image_type_recognition_lite.cc"
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/piex.cc"
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/piex_cr3.cc"
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/tiff_directory/tiff_directory.cc"
                "${RESKIA_ROOT_DIR}/third_party/src/piex/src/tiff_parser.cc"
        )
    else()
        message(WARNING "RESKIA_ENABLE_RAW=ON, but third_party/src/dng_sdk or third_party/src/piex is missing; SkRawCodec.cpp will not be added.")
    endif()
endif()

if(RESKIA_ENABLE_GIF)
    if(EXISTS "${RESKIA_ROOT_DIR}/third_party/src/wuffs/release/c/wuffs-v0.3.c")
        list(APPEND SOURCE_FILES src/codec/SkWuffsCodec.cpp)
        list(APPEND SOURCE_FILES "${RESKIA_ROOT_DIR}/third_party/src/wuffs/release/c/wuffs-v0.3.c")
    else()
        message(WARNING "RESKIA_ENABLE_GIF=ON, but third_party/src/wuffs/release/c/wuffs-v0.3.c is missing; SkWuffsCodec.cpp will not be added.")
    endif()
endif()

if(RESKIA_ENABLE_PDF)
    list(APPEND SOURCE_FILES
            src/pdf/SkClusterator.cpp
            src/pdf/SkDeflate.cpp
            src/pdf/SkKeyedImage.cpp
            src/pdf/SkPDFBitmap.cpp
            src/pdf/SkPDFDevice.cpp
            src/pdf/SkPDFDocument.cpp
            src/pdf/SkPDFFont.cpp
            src/pdf/SkPDFFormXObject.cpp
            src/pdf/SkPDFGradientShader.cpp
            src/pdf/SkPDFGraphicStackState.cpp
            src/pdf/SkPDFGraphicState.cpp
            src/pdf/SkPDFMakeCIDGlyphWidthsArray.cpp
            src/pdf/SkPDFMakeToUnicodeCmap.cpp
            src/pdf/SkPDFMetadata.cpp
            src/pdf/SkPDFResourceDict.cpp
            src/pdf/SkPDFShader.cpp
            src/pdf/SkPDFSubsetFont.cpp
            src/pdf/SkPDFTag.cpp
            src/pdf/SkPDFType1Font.cpp
            src/pdf/SkPDFTypes.cpp
            src/pdf/SkPDFUtils.cpp
    )
endif()

if(RESKIA_ENABLE_SKSG OR RESKIA_ENABLE_SKOTTIE)
    if(NOT EXISTS "${PROJECT_SOURCE_DIR}/modules/sksg/sksg.gni")
        message(FATAL_ERROR
                "RESKIA_ENABLE_SKSG=ON or RESKIA_ENABLE_SKOTTIE=ON requires modules/sksg/sksg.gni. "
                "Run the Phase 1 source sync."
        )
    endif()
    set(_reskia_sksg_sources "")
    file(STRINGS "${PROJECT_SOURCE_DIR}/modules/sksg/sksg.gni" _reskia_sksg_gni_lines REGEX "\\$_modules/.+")
    foreach(_reskia_gni_line IN LISTS _reskia_sksg_gni_lines)
        string(REGEX MATCH "\\$_modules/[^\" ]+" _reskia_gni_path "${_reskia_gni_line}")
        if(_reskia_gni_path)
            string(REPLACE "$_modules/" "modules/" _reskia_module_path "${_reskia_gni_path}")
            list(APPEND _reskia_sksg_sources "${_reskia_module_path}")
        endif()
    endforeach()

    list(REMOVE_DUPLICATES _reskia_sksg_sources)
    list(APPEND SOURCE_FILES ${_reskia_sksg_sources})
endif()

if(RESKIA_ENABLE_SKOTTIE)
    if(NOT APPLE)
        message(FATAL_ERROR "RESKIA_ENABLE_SKOTTIE=ON is currently supported only on Apple platforms.")
    endif()
    if(NOT EXISTS "${PROJECT_SOURCE_DIR}/modules/skottie/skottie.gni")
        message(FATAL_ERROR "RESKIA_ENABLE_SKOTTIE=ON requires modules/skottie/skottie.gni. Run the Phase 1 source sync.")
    endif()

    set(_reskia_skottie_sources "")
    file(STRINGS "${PROJECT_SOURCE_DIR}/modules/skottie/skottie.gni" _reskia_skottie_gni_lines REGEX "\\$_modules/.+")
    foreach(_reskia_gni_line IN LISTS _reskia_skottie_gni_lines)
        string(REGEX MATCH "\\$_modules/[^\" ]+" _reskia_gni_path "${_reskia_gni_line}")
        if(_reskia_gni_path)
            string(REPLACE "$_modules/" "modules/" _reskia_module_path "${_reskia_gni_path}")
            list(APPEND _reskia_skottie_sources "${_reskia_module_path}")
        endif()
    endforeach()

    list(REMOVE_DUPLICATES _reskia_skottie_sources)
    list(APPEND SOURCE_FILES ${_reskia_skottie_sources})
endif()

if(RESKIA_ENABLE_SKPARAGRAPH)
    if(NOT EXISTS "${PROJECT_SOURCE_DIR}/modules/skparagraph/skparagraph.gni")
        message(FATAL_ERROR "RESKIA_ENABLE_SKPARAGRAPH=ON requires modules/skparagraph/skparagraph.gni. Run the Phase 1 source sync.")
    endif()

    set(_reskia_skparagraph_sources "")
    file(STRINGS "${PROJECT_SOURCE_DIR}/modules/skparagraph/skparagraph.gni"
            _reskia_skparagraph_gni_lines
            REGEX "\\$_modules/skparagraph/(include|src)/.+")

    foreach(_reskia_gni_line IN LISTS _reskia_skparagraph_gni_lines)
        string(REGEX MATCH "\\$_modules/skparagraph/(include|src)/[^\" ]+" _reskia_gni_path "${_reskia_gni_line}")
        if(_reskia_gni_path)
            string(REPLACE "$_modules/" "modules/" _reskia_module_path "${_reskia_gni_path}")
            list(APPEND _reskia_skparagraph_sources "${_reskia_module_path}")
        endif()
    endforeach()

    list(REMOVE_DUPLICATES _reskia_skparagraph_sources)
    list(APPEND SOURCE_FILES ${_reskia_skparagraph_sources})
endif()

if(RESKIA_ENABLE_GPU_GANESH OR RESKIA_ENABLE_GPU_GRAPHITE)
    if(NOT EXISTS "${PROJECT_SOURCE_DIR}/src/gpu")
        message(FATAL_ERROR
                "RESKIA_ENABLE_GPU_GANESH=ON or RESKIA_ENABLE_GPU_GRAPHITE=ON requires "
                "src/gpu. Run the Phase 1 source sync.")
    endif()

    file(GLOB_RECURSE _reskia_gpu_all_sources
            RELATIVE "${PROJECT_SOURCE_DIR}"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.c"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.cc"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.cpp"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.mm")
    if(NOT _reskia_gpu_all_sources)
        message(FATAL_ERROR
                "A GPU toggle is enabled, but src/gpu contains no source files. "
                "Sync the GPU sources listed in docs/ja/plans/gpu-enablement/manifests/phase1-gpu-diff.txt.")
    endif()

    macro(_reskia_append_gpu_sources)
        file(GLOB_RECURSE _reskia_gpu_glob
                RELATIVE "${PROJECT_SOURCE_DIR}"
                ${ARGN})
        if(_reskia_gpu_glob)
            list(APPEND _reskia_gpu_sources ${_reskia_gpu_glob})
        endif()
    endmacro()

    set(_reskia_gpu_sources "")
    file(GLOB _reskia_gpu_root_sources
            RELATIVE "${PROJECT_SOURCE_DIR}"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.c"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.cc"
            "${PROJECT_SOURCE_DIR}/src/gpu/*.cpp")
    if(_reskia_gpu_root_sources)
        list(APPEND _reskia_gpu_sources ${_reskia_gpu_root_sources})
    endif()

    file(GLOB _reskia_gpu_tessellate_sources
            RELATIVE "${PROJECT_SOURCE_DIR}"
            "${PROJECT_SOURCE_DIR}/src/gpu/tessellate/*.c"
            "${PROJECT_SOURCE_DIR}/src/gpu/tessellate/*.cc"
            "${PROJECT_SOURCE_DIR}/src/gpu/tessellate/*.cpp")
    if(_reskia_gpu_tessellate_sources)
        list(APPEND _reskia_gpu_sources ${_reskia_gpu_tessellate_sources})
    endif()

    file(GLOB _reskia_text_gpu_sources
            RELATIVE "${PROJECT_SOURCE_DIR}"
            "${PROJECT_SOURCE_DIR}/src/text/gpu/*.c"
            "${PROJECT_SOURCE_DIR}/src/text/gpu/*.cc"
            "${PROJECT_SOURCE_DIR}/src/text/gpu/*.cpp")
    if(_reskia_text_gpu_sources)
        list(APPEND _reskia_gpu_sources ${_reskia_text_gpu_sources})
    endif()

    if(RESKIA_ENABLE_GPU_GANESH)
        _reskia_append_gpu_sources(
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/*.cpp"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/image/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/image/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/image/*.cpp"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mock/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mock/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mock/*.cpp")
    endif()

    if(RESKIA_ENABLE_GPU_GRAPHITE)
        _reskia_append_gpu_sources(
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/*.cpp"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/precompile/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/precompile/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/precompile/*.cpp")
    endif()

    if(RESKIA_ENABLE_GPU_VULKAN)
        _reskia_append_gpu_sources(
                "${PROJECT_SOURCE_DIR}/src/gpu/vk/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/vk/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/vk/*.cpp"
                "${PROJECT_SOURCE_DIR}/src/gpu/vk/vulkanmemoryallocator/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/vk/vulkanmemoryallocator/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/vk/vulkanmemoryallocator/*.cpp")
        if(RESKIA_ENABLE_GPU_GANESH)
            _reskia_append_gpu_sources(
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/vk/*.c"
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/vk/*.cc"
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/vk/*.cpp")
        endif()
        if(RESKIA_ENABLE_GPU_GRAPHITE)
            _reskia_append_gpu_sources(
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/vk/*.c"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/vk/*.cc"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/vk/*.cpp"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/vk/precompile/*.c"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/vk/precompile/*.cc"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/vk/precompile/*.cpp")
        endif()
    endif()

    if(RESKIA_ENABLE_GPU_METAL)
        _reskia_append_gpu_sources(
                "${PROJECT_SOURCE_DIR}/src/gpu/mtl/*.mm"
                "${PROJECT_SOURCE_DIR}/src/gpu/mtl/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/mtl/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/mtl/*.cpp")
        if(RESKIA_ENABLE_GPU_GANESH)
            _reskia_append_gpu_sources(
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mtl/*.mm"
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mtl/*.c"
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mtl/*.cc"
                    "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/mtl/*.cpp")
        endif()
        if(RESKIA_ENABLE_GPU_GRAPHITE)
            _reskia_append_gpu_sources(
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/mtl/*.mm"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/mtl/*.c"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/mtl/*.cc"
                    "${PROJECT_SOURCE_DIR}/src/gpu/graphite/mtl/*.cpp")
        endif()
    endif()

    if(RESKIA_ENABLE_GPU_DAWN)
        _reskia_append_gpu_sources(
                "${PROJECT_SOURCE_DIR}/src/gpu/dawn/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/dawn/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/dawn/*.cpp"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/dawn/*.c"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/dawn/*.cc"
                "${PROJECT_SOURCE_DIR}/src/gpu/graphite/dawn/*.cpp")
    endif()

    if(NOT RESKIA_ENABLE_GPU_VULKAN)
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/vk/")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/ganesh/vk/")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/graphite/vk/")
    endif()
    if(NOT RESKIA_ENABLE_GPU_METAL)
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/mtl/")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/ganesh/mtl/")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/graphite/mtl/")
    endif()
    if(NOT RESKIA_ENABLE_GPU_DAWN)
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/dawn/")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/graphite/dawn/")
    endif()
    # Sparse Strips is not enabled in Reskia. Upstream gates both its helper
    # implementations and RenderSteps behind SK_ENABLE_SPARSE_STRIPS.
    list(FILTER _reskia_gpu_sources EXCLUDE REGEX
            "^src/gpu/graphite/(sparse_strips/|render/(EndCap|WideTile)RenderStep[.]cpp$)")

    if(NOT EXISTS "${PROJECT_SOURCE_DIR}/third_party/vello/cpp/vello.h")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/graphite/compute/Vello")
    endif()

    if(NOT APPLE)
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/ganesh/mtl/")
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/graphite/mtl/")
    endif()
    if(NOT WIN32)
        list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/ganesh/d3d/")
    endif()

    list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/ganesh/GrAHardwareBuffer")
    list(FILTER _reskia_gpu_sources EXCLUDE REGEX "^src/gpu/ganesh/gl/")
    if(RESKIA_ENABLE_GPU_GLES)
        # Only the portable GL sources and the null native interface are needed.
        file(GLOB _reskia_gles_sources CONFIGURE_DEPENDS
                RELATIVE "${PROJECT_SOURCE_DIR}"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/gl/*.cpp"
                "${PROJECT_SOURCE_DIR}/src/gpu/ganesh/gl/builders/*.cpp")
        list(FILTER _reskia_gles_sources EXCLUDE REGEX "/AHardwareBufferGL[.]cpp$")
        list(APPEND _reskia_gpu_sources ${_reskia_gles_sources})
    endif()

    list(REMOVE_DUPLICATES _reskia_gpu_sources)
    if(NOT _reskia_gpu_sources)
        message(FATAL_ERROR
                "No src/gpu sources match the enabled GPU toggles. "
                "Check the enabled options and synced sources.")
    endif()

    list(APPEND SOURCE_FILES ${_reskia_gpu_sources})
    unset(_reskia_gpu_all_sources)
    unset(_reskia_gpu_sources)
endif()

if(RESKIA_ENABLE_JPEG_ENCODER)
    list(APPEND SOURCE_FILES
            src/encode/SkJPEGWriteUtility.cpp
            src/encode/SkJpegEncoderImpl.cpp
    )
else()
    list(APPEND SOURCE_FILES src/encode/SkJpegEncoder_none.cpp)
endif()

if(EXISTS "${PROJECT_SOURCE_DIR}/src/encode/SkPngEncoderImpl.cpp")
    list(APPEND SOURCE_FILES src/encode/SkPngEncoderImpl.cpp)
else()
    message(WARNING "SkPngEncoderImpl.cpp is missing; SkPngEncoder_none.cpp will be used.")
    list(APPEND SOURCE_FILES src/encode/SkPngEncoder_none.cpp)
endif()

if(RESKIA_BUILD_TESTS)
    list(APPEND SOURCE_FILES
            src/text/gpu/DistanceFieldAdjustTable.cpp
            src/text/gpu/GlyphVector.cpp
            src/text/gpu/SubRunControl.cpp
            src/text/gpu/SkChromeRemoteGlyphCache.cpp
            src/text/gpu/Slug.cpp
            src/text/gpu/SlugImpl.cpp
            src/text/gpu/StrikeCache.cpp
            src/text/gpu/SubRunAllocator.cpp
            src/text/gpu/SubRunContainer.cpp
            src/text/gpu/TextBlob.cpp
            src/text/gpu/VertexFiller.cpp
    )
endif()

if(RESKIA_ENABLE_WEBP_ENCODER)
    if(EXISTS "${PROJECT_SOURCE_DIR}/src/encode/SkWebpEncoderImpl.cpp")
        list(APPEND SOURCE_FILES src/encode/SkWebpEncoderImpl.cpp)
    else()
        message(WARNING "RESKIA_ENABLE_WEBP_ENCODER=ON, but SkWebpEncoderImpl.cpp is missing; the none implementation will be used.")
        list(APPEND SOURCE_FILES src/encode/SkWebpEncoder_none.cpp)
    endif()
else()
    list(APPEND SOURCE_FILES src/encode/SkWebpEncoder_none.cpp)
endif()

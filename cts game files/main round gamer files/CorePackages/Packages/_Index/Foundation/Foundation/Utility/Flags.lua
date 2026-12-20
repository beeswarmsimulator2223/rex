-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Flags
-- Decompile time: 3.13 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local SafeFlags = require(Parent.SafeFlags)
local v1 = SafeFlags.createGetFFlag("FoundationEducationalTooltipRefresh3")()
local v2 = SafeFlags.createGetFFlag("FoundationSliderRebuild2")()
local v3 = v2 and SafeFlags.createGetFFlag("FoundationSliderAutoSizeFix")()
local v4 = SafeFlags.createGetFFlag("FoundationSliderCapture")() or v3
local v5 = v4 and v2

return {
    FoundationUsePath2DSpinner = SafeFlags.createGetFFlag("FoundationUsePath2DSpinner")(),
    FoundationDisableTokenScaling = SafeFlags.createGetFFlag("FoundationDisableTokenScaling2")(),
    FoundationBaseMenuContentSizing = SafeFlags.createGetFFlag("FoundationBaseMenuContentSizing")(),
    FoundationViewMemoizationChanges = SafeFlags.createGetFFlag("FoundationViewMemoizationChanges")(),
    FoundationWidgetManagerSnapshotFlush = SafeFlags.createGetFFlag("FoundationWidgetManagerSnapshotFlush")(),
    FoundationSegmentedControlBeta = SafeFlags.createGetFFlag("FoundationSegmentedControlBeta")(),
    FoundationPopoverPluginAnchorRefresh = SafeFlags.createGetFFlag("FoundationPopoverPluginAnchorRefresh")(),
    FoundationPopoverContentAnchorFix = SafeFlags.createGetFFlag("FoundationPopoverContentAnchorFix")(),
    FoundationPopoverRecomputeContentSize = SafeFlags.createGetFFlag("FoundationPopoverRecomputeContentSize")(),
    FoundationProviderStableEmptyTable = SafeFlags.createGetFFlag("FoundationProviderStableEmptyTable")(),
    FoundationPluginShadowSize = SafeFlags.createGetFFlag("FoundationPluginShadowSize")(),
    FoundationRemoveDeprecatedSemanticTokens = SafeFlags.createGetFFlag("FoundationRemoveDeprecatedSemanticTokens")(),
    FoundationFixTabsFitGap = SafeFlags.createGetFFlag("FoundationFixTabsFitGap")(),
    FoundationSliderRebuild = v5,
    FoundationAlertUseLink = SafeFlags.createGetFFlag("FoundationAlertUseLink")(),
    FoundationBadgeOverMediaAdaptive = SafeFlags.createGetFFlag("FoundationBadgeOverMediaAdaptive")(),
    FoundationBottomSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationBottomSheetInternalBackdrop")(),
    FoundationCenterSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationCenterSheetInternalBackdrop")(),
    FoundationDevOnlyPropAsserts = SafeFlags.createGetFFlag("FoundationDevOnlyPropAsserts")(),
    FoundationDialogInternalBackdrop = SafeFlags.createGetFFlag("FoundationDialogInternalBackdrop")(),
    FoundationEducationalTooltipBodyOnlyContentLayout = v1 and SafeFlags.createGetFFlag("FoundationEducationalTooltipBodyOnlyContentLayout")(),
    FoundationEducationalTooltipRefresh = v1,
    FoundationSideSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationSideSheetInternalBackdrop")(),
    FoundationInternalNoticeUseLink = SafeFlags.createGetFFlag("FoundationInternalNoticeUseLink")(),
    FoundationNumberInputScrubEndedAlone = SafeFlags.createGetFFlag("FoundationNumberInputScrubEndedAlone")(),
    FoundationSideSheetInternalDrawer = SafeFlags.createGetFFlag("FoundationSideSheetInternalDrawer")(),
    FoundationBottomSheetKeepsSnapPoint = SafeFlags.createGetFFlag("FoundationBottomSheetKeepsSnapPoint")(),
    FoundationFloatingElevationLayer = SafeFlags.createGetFFlag("FoundationFloatingElevationLayer")(),
    FoundationHeaderBarSlotSizing = SafeFlags.createGetFFlag("FoundationHeaderBarSlotSizing")(),
    FoundationMetadataTruncateFallback = SafeFlags.createGetFFlag("FoundationMetadataTruncateFallback")(),
    FoundationPopoverPluginPoolReclaim = SafeFlags.createGetFFlag("FoundationPopoverPluginPoolReclaim")(),
    FoundationScreenRegionProvider = SafeFlags.createGetFFlag("FoundationScreenRegionProvider")(),
    FoundationSharedViewportBreakpoint = SafeFlags.createGetFFlag("FoundationSharedViewportBreakpoint")(),
    FoundationColorPickerSliderRebuild = SafeFlags.createGetFFlag("FoundationColorPickerSliderRebuild")(),
    FoundationPopoverClampOffscreenAnchor = SafeFlags.createGetFFlag("FoundationPopoverClampOffscreenAnchor")(),
    FoundationSliderSharedPieces = v5 and SafeFlags.createGetFFlag("FoundationSliderSharedPieces")(),
    FoundationNumberInputBetterFormatting = SafeFlags.createGetFFlag("FoundationNumberInputBetterFormatting")(),
    FoundationPopoverPluginSettleRenders = SafeFlags.createGetFFlag("FoundationPopoverPluginSettleRenders")(),
    FoundationScrimLayerPixelSnap = SafeFlags.createGetFFlag("FoundationScrimLayerPixelSnap")(),
    FoundationCenterSheetOverlayShadow = SafeFlags.createGetFFlag("FoundationCenterSheetOverlayShadow2")(),
    FoundationDialogOverlayShadow = SafeFlags.createGetFFlag("FoundationDialogOverlayShadow2")(),
    FoundationInputSliderTypedValueSteps = SafeFlags.createGetFFlag("FoundationInputSliderTypedValueSteps")(),
    FoundationShareTokenSets = SafeFlags.createGetFFlag("FoundationShareTokenSets")(),
    FoundationInputSliderVariant = SafeFlags.createGetFFlag("FoundationInputSliderVariant")(),
    FoundationAnimatedHighlightByOrientation = SafeFlags.createGetFFlag("FoundationAnimatedHighlightByOrientation")(),
    FoundationCardActionAffordance = SafeFlags.createGetFFlag("FoundationCardActionAffordance")(),
    FoundationDeprecateCloseAffordance = SafeFlags.createGetFFlag("FoundationDeprecateCloseAffordance")(),
    FoundationNavigationRailPixelSnap = SafeFlags.createGetFFlag("FoundationNavigationRailPixelSnap")(),
    FoundationSliderSharedCapture = SafeFlags.createGetFFlag("FoundationSliderSharedCapture")(),
    FoundationCardSideMediaAspectRatio = SafeFlags.createGetFFlag("FoundationCardSideMediaAspectRatio")(),
    FoundationTileIconMatchHandoff = SafeFlags.createGetFFlag("FoundationTileIconMatchHandoff")(),
    FoundationSliderAutoSizeFix = v3,
    FoundationSliderCapture = v4,
}
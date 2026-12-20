-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux
-- Decompile time: 9.80 ms

require(script.Types.RoduxTypes)
require(script.Types.AssetMetadata)
require(script.Types.AssetInfo)
require(script.Types.OutfitTryOn)
require(script.Types.BodyColors)
require(script.Types.HydratedWidgetData)
require(script.Types.AXCommonState)

local Constants = require(script.Constants)
local ReducerUtils = require(script.Utils.ReducerUtils)
local AddAnalyticsMetadata = require(script.Actions.AddAnalyticsMetadata)
local AddSelectedBundleInfo = require(script.Actions.AddSelectedBundleInfo)
local AvatarExperienceLoaded = require(script.Actions.AvatarExperienceLoaded)
local ClearTryOns = require(script.Actions.ClearTryOns)
local DefaultTryOnBodyColorsToggled = require(script.Actions.DefaultTryOnBodyColorsToggled)
local NavigatedToNonTryOnPage = require(script.Actions.NavigatedToNonTryOnPage)
local NavigatedToTryOnPage = require(script.Actions.NavigatedToTryOnPage)
local PlayingSwimAnimation = require(script.Actions.PlayingSwimAnimation)
local ReceivedBundleInfoForTryOn = require(script.Actions.ReceivedBundleInfoForTryOn)
local RemoveFromTryOn = require(script.Actions.RemoveFromTryOn)
local RemoveLook = require(script.Actions.RemoveLook)
local RemoveLookFromTryOn = require(script.Actions.RemoveLookFromTryOn)
local RemoveLookItemsFromTryOn = require(script.Actions.RemoveLookItemsFromTryOn)
local RemoveUnselectedItemsFromTryOn = require(script.Actions.RemoveUnselectedItemsFromTryOn)
local SetAccessoryAdjustments = require(script.Actions.SetAccessoryAdjustments)
local SetAnimationPreview = require(script.Actions.SetAnimationPreview)
local SetAvatarSceneRoute = require(script.Actions.SetAvatarSceneRoute)
local SetBackgroundPreview = require(script.Actions.SetBackgroundPreview)
local SetSpawnEffectPreview = require(script.Actions.SetSpawnEffectPreview)
local SetEquippedInTryOnManager = require(script.Actions.SetEquippedInTryOnManager)
local SetFullView = require(script.Actions.SetFullView)
local SetItemDetailsPeekViewState = require(script.Actions.SetItemDetailsPeekViewState)
local SetItemTryOnPeekViewState = require(script.Actions.SetItemTryOnPeekViewState)
local SetLastToggledLookType = require(script.Actions.SetLastToggledLookType)
local SetOrderForTryOns = require(script.Actions.SetOrderForTryOns)
local SetOutfitTryOns = require(script.Actions.SetOutfitTryOns)
local SetSelectedTimedOption = require(script.Actions.SetSelectedTimedOption)
local SetTryOnManagerPeekViewState = require(script.Actions.SetTryOnManagerPeekViewState)
local SetCurrentCharacter = require(script.Actions.SetCurrentCharacter)
local SetLookDetailsPeekViewSelectedTab = require(script.Actions.SetLookDetailsPeekViewSelectedTab)
local AddSaveDelay = require(script.Actions.AddSaveDelay)
local RemoveSaveDelay = require(script.Actions.RemoveSaveDelay)
local SetCameraButtonStatus = require(script.Actions.SetCameraButtonStatus)
local SetCameraButtonErrorOccurred = require(script.Actions.SetCameraButtonErrorOccurred)
local ApplyProfileConfiguration = require(script.Actions.ApplyProfileConfiguration)
local ToggleTryOn = require(script.Actions.ToggleTryOn)
local TryOnColorUpdated = require(script.Actions.TryOnColorUpdated)
local TryOnLooksOutfit = require(script.Actions.TryOnLooksOutfit)
local TryOnClassicHeadShape = require(script.Actions.TryOnClassicHeadShape)
local SetSpecialFeaturesFilter = require(script.Actions.SetSpecialFeaturesFilter)

return {
    Actions = {
        AddAnalyticsMetadata = AddAnalyticsMetadata,
        AddSelectedBundleInfo = AddSelectedBundleInfo,
        AvatarExperienceLoaded = AvatarExperienceLoaded,
        ClearTryOns = ClearTryOns,
        DefaultTryOnBodyColorsToggled = DefaultTryOnBodyColorsToggled,
        NavigatedToNonTryOnPage = NavigatedToNonTryOnPage,
        NavigatedToTryOnPage = NavigatedToTryOnPage,
        PlayingSwimAnimation = PlayingSwimAnimation,
        ReceivedBundleInfoForTryOn = ReceivedBundleInfoForTryOn,
        RemoveFromTryOn = RemoveFromTryOn,
        RemoveLook = RemoveLook,
        RemoveLookFromTryOn = RemoveLookFromTryOn,
        RemoveLookItemsFromTryOn = RemoveLookItemsFromTryOn,
        RemoveUnselectedItemsFromTryOn = RemoveUnselectedItemsFromTryOn,
        SetAccessoryAdjustments = SetAccessoryAdjustments,
        SetAnimationPreview = SetAnimationPreview,
        SetAvatarSceneRoute = SetAvatarSceneRoute,
        SetBackgroundPreview = SetBackgroundPreview,
        SetSpawnEffectPreview = SetSpawnEffectPreview,
        SetEquippedInTryOnManager = SetEquippedInTryOnManager,
        SetFullView = SetFullView,
        SetItemDetailsPeekViewState = SetItemDetailsPeekViewState,
        SetItemTryOnPeekViewState = SetItemTryOnPeekViewState,
        SetLastToggledLookType = SetLastToggledLookType,
        SetOrderForTryOns = SetOrderForTryOns,
        SetOutfitTryOns = SetOutfitTryOns,
        SetSelectedTimedOption = SetSelectedTimedOption,
        SetTryOnManagerPeekViewState = SetTryOnManagerPeekViewState,
        SetCurrentCharacter = SetCurrentCharacter,
        SetLookDetailsPeekViewSelectedTab = SetLookDetailsPeekViewSelectedTab,
        AddSaveDelay = AddSaveDelay,
        RemoveSaveDelay = RemoveSaveDelay,
        SetCameraButtonStatus = SetCameraButtonStatus,
        SetCameraButtonErrorOccurred = SetCameraButtonErrorOccurred,
        ApplyProfileConfiguration = ApplyProfileConfiguration,
        ToggleTryOn = ToggleTryOn,
        TryOnColorUpdated = TryOnColorUpdated,
        TryOnClassicHeadShape = TryOnClassicHeadShape,
        TryOnLooksOutfit = TryOnLooksOutfit,
        SetSpecialFeaturesFilter = if not (require(script.Parent.AvatarExperienceFlags)).FFlagAXCatalogSpecialFeaturesFilter then
            nil
        else
            SetSpecialFeaturesFilter,
    },
    Reducers = {
        CurrentCharacter = require(script.Reducers.CurrentCharacter),
        AnalyticsMetadata = require(script.Reducers.AnalyticsMetadata),
        AvatarExperienceLoaded = require(script.Reducers.AvatarExperienceLoaded),
        AvatarRoute = require(script.Reducers.AvatarRoute),
        ItemDetailsPeekView = require(script.Reducers.ItemDetailsPeekView),
        PlayingSwimAnimation = require(script.Reducers.PlayingSwimAnimation),
        ShouldDelaySaveManager = require(script.Reducers.ShouldDelaySaveManager),
        CameraButton = require(script.Reducers.CameraButton),
        ProfileConfiguration = require(script.Reducers.ProfileConfiguration),
        OutfitTryOn = require(script.Reducers.OutfitTryOn),
    },
    Constants = Constants,
    Utils = {ReducerUtils = ReducerUtils},
    ["jest.config"] = script["jest.config"],
}
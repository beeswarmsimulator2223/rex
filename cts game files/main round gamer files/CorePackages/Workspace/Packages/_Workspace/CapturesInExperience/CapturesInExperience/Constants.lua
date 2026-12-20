-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Constants
-- Decompile time: 5.72 ms

local Parent = script.Parent.Parent
local FFlagCapturesGalleryAboveSideSheet = require(Parent.SharedFlags.FFlagCapturesGalleryAboveSideSheet)
local Constants = require(Parent.InExperienceSideSheetStore.Constants)
local FFlagKeepSideSheetOpenBesideMenu = FFlagCapturesGalleryAboveSideSheet
    and require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
        and require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local v1 = {
    AnalyticsSource = "Captures",
    CapturesContext = "Captures",
    CapturesActiveLocalStorageKey = "ScreenshotsFeatureActiveUserIds",
    DeleteWarningModalOptOutStorageKey = "CapturesDeleteModalOptOutUserIds",
    LastFlashOccurrenceTsLocalStorageKey = "LastFlashOccurrenceTimestampMs",
    CaptureControlsPositionStorageKey = "CaptureControlsPosition",
    HotkeyTooltipDisplayOrder = 6,
    LoggerKey = "Captures",
    OverlayName = "CaptureOverlay",
    OverlayDisplayOrder = 5,
    ReactName = "CapturesApp",
    RoduxKey = "CapturesInExperience",
    FlashTimeout = 1,
    MomentsEligibilityTimeout = 2,
    CaptureSaveTimeout = 60,
    ToastDuration = 2,
    CarouselDirection = {Left = "Left", Right = "Right"},
    CarouselDisplayOrder = if not FFlagKeepSideSheetOpenBesideMenu then 7 else Constants.GalleryCarouselDisplayOrder,
    CreationFlowDisplayOrder = if not FFlagKeepSideSheetOpenBesideMenu then 8 else Constants.GalleryCreationFlowDisplayOrder,
    StatusCodes = {OK = 200, FORBIDDEN = 403},
    ZIndex = {Entrypoint = 1, Toasts = 5},
}
local v2 = {}
local v3 = tostring(Enum.AssetType.Hat.Value)
v2[v3] = Enum.AccessoryType.Hat
v3 = tostring(Enum.AssetType.HairAccessory.Value)
v2[v3] = Enum.AccessoryType.Hair
v3 = tostring(Enum.AssetType.FaceAccessory.Value)
v2[v3] = Enum.AccessoryType.Face
v3 = tostring(Enum.AssetType.NeckAccessory.Value)
v2[v3] = Enum.AccessoryType.Neck
v3 = tostring(Enum.AssetType.ShoulderAccessory.Value)
v2[v3] = Enum.AccessoryType.Shoulder
v3 = tostring(Enum.AssetType.FrontAccessory.Value)
v2[v3] = Enum.AccessoryType.Front
v3 = tostring(Enum.AssetType.BackAccessory.Value)
v2[v3] = Enum.AccessoryType.Back
v3 = tostring(Enum.AssetType.WaistAccessory.Value)
v2[v3] = Enum.AccessoryType.Waist
v3 = tostring(Enum.AssetType.TShirtAccessory.Value)
v2[v3] = Enum.AccessoryType.TShirt
v3 = tostring(Enum.AssetType.ShirtAccessory.Value)
v2[v3] = Enum.AccessoryType.Shirt
v3 = tostring(Enum.AssetType.PantsAccessory.Value)
v2[v3] = Enum.AccessoryType.Pants
v3 = tostring(Enum.AssetType.JacketAccessory.Value)
v2[v3] = Enum.AccessoryType.Jacket
v3 = tostring(Enum.AssetType.SweaterAccessory.Value)
v2[v3] = Enum.AccessoryType.Sweater
v3 = tostring(Enum.AssetType.ShortsAccessory.Value)
v2[v3] = Enum.AccessoryType.Shorts
v3 = tostring(Enum.AssetType.LeftShoeAccessory.Value)
v2[v3] = Enum.AccessoryType.LeftShoe
v3 = tostring(Enum.AssetType.RightShoeAccessory.Value)
v2[v3] = Enum.AccessoryType.RightShoe
v3 = tostring(Enum.AssetType.DressSkirtAccessory.Value)
v2[v3] = Enum.AccessoryType.DressSkirt
v3 = tostring(Enum.AssetType.EyebrowAccessory.Value)
v2[v3] = Enum.AccessoryType.Eyebrow
v3 = tostring(Enum.AssetType.EyelashAccessory.Value)
v2[v3] = Enum.AccessoryType.Eyelash
v1.AssetTypeIdToAccessoryTypeEnum = v2
v1.AssetTypeIdStringToHumanoidDescriptionProp = {
    [(tostring(Enum.AssetType.TShirt.Value))] = "GraphicTShirt",
    [(tostring(Enum.AssetType.Hat.Value))] = "HatAccessory",
    [(tostring(Enum.AssetType.Shirt.Value))] = "Shirt",
    [(tostring(Enum.AssetType.Pants.Value))] = "Pants",
    [(tostring(Enum.AssetType.Head.Value))] = "Head",
    [(tostring(Enum.AssetType.Face.Value))] = "Face",
    [(tostring(Enum.AssetType.Torso.Value))] = "Torso",
    [(tostring(Enum.AssetType.RightArm.Value))] = "RightArm",
    [(tostring(Enum.AssetType.LeftArm.Value))] = "LeftArm",
    [(tostring(Enum.AssetType.LeftLeg.Value))] = "LeftLeg",
    [(tostring(Enum.AssetType.RightLeg.Value))] = "RightLeg",
    [(tostring(Enum.AssetType.HairAccessory.Value))] = "HairAccessory",
    [(tostring(Enum.AssetType.FaceAccessory.Value))] = "FaceAccessory",
    [(tostring(Enum.AssetType.NeckAccessory.Value))] = "NeckAccessory",
    [(tostring(Enum.AssetType.ShoulderAccessory.Value))] = "ShouldersAccessory",
    [(tostring(Enum.AssetType.FrontAccessory.Value))] = "FrontAccessory",
    [(tostring(Enum.AssetType.BackAccessory.Value))] = "BackAccessory",
    [(tostring(Enum.AssetType.WaistAccessory.Value))] = "WaistAccessory",
    [(tostring(Enum.AssetType.DynamicHead.Value))] = "Head",
}

return v1
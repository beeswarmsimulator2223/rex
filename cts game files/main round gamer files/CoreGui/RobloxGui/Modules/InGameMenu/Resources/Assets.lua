-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Resources.Assets
-- Decompile time: 2.16 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = (require(CorePackages.Packages.InGameMenuDependencies)).UIBlox
local Images = require(script.Parent.Images)
local Images_2 = UIBlox.App.ImageSet.Images
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local v1 = game:DefineFastFlag("FixInGameMenuMoreButtonIcon", false)
local v2 = {}
local v3 = {
    RobloxLogo = Images["LuaApp/graphic/ic_logo"],
    CloseButton = "rbxasset://textures/ui/TopBar/close.png",
    RespawnIcon = Images["InGameMenu/Icons/RespawnIcon"],
    ReportIcon = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Images["LuaApp/icons/GameDetails/feedback"]
    else
        "icons/actions/feedback",
    CloseModal = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Images["LuaApp/icons/navigation/close"]
    else
        "icons/navigation/close",
    NavigateBack = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Images["LuaApp/icons/navigation/pushBack"]
    else
        "icons/navigation/pushBack",
    NavigateForward = Images["LuaApp/icons/navigation/pushRight"],
    SendInvite = Images["LuaApp/icons/GameDetails/invite"],
    InviteSuccess = Images["LuaApp/icons/status_progress"],
    InviteMenu = Images["InGameMenu/Icons/MenuFriends"],
    InviteFail = Images["LuaApp/graphic/ic_alert"],
    ControlsMenu = Images["InGameMenu/Icons/MenuControls"],
    Gamepad = "rbxasset://textures/ui/InGameMenu/GenericController.png",
    GamepadXbox = "rbxasset://textures/ui/InGameMenu/XboxController.png",
    GamepadQuest = "rbxassetid://13262267483",
    KeyBorder = Images["InGameMenu/Icons/KeyBorder"],
    Mouse1Press = Images["InGameMenu/Graphic/ClickLeft"],
    Mouse2Press = Images["InGameMenu/Graphic/ClickRight"],
    MouseWheelScroll = Images["InGameMenu/Graphic/WheelScroll"],
    UpArrow = Images["InGameMenu/Icons/ArrowUp"],
    DownArrow = Images["InGameMenu/Icons/ArrowDown"],
    LeftArrow = Images["InGameMenu/Icons/ArrowLeft"],
    RightArrow = Images["InGameMenu/Icons/ArrowRight"],
    ScrollTop = "rbxasset://textures/ui/InGameMenu/ScrollTop.png",
    ScrollMid = "rbxasset://textures/ui/InGameMenu/ScrollMiddle.png",
    ScrollBottom = "rbxasset://textures/ui/InGameMenu/ScrollBottom.png",
    RadialGlow = "rbxasset://textures/ui/InGameMenu/BackgroundGlow.png",
    PlayersMenu = Images["InGameMenu/Icons/MenuPlayers"],
    AddFriend = Images["LuaApp/graphic/actions_friends_addfriend"],
    CancelFriendRequest = Images["InGameMenu/Icons/CancelFriendRequest"],
    UnFriend = Images["InGameMenu/Icons/UnFriend"],
    Friends = Images["InGameMenu/Icons/Friends"],
}
local v4 = if not v1 then Images["LuaApp/icons/GameDetails/more"] else Images_2["icons/common/more"]
v3.MoreActions = v4
v3.ViewAvatar = Images["InGameMenu/Icons/ViewAvatar"]
v3.RoundedRectImageKey = "component_assets/circle_17"
v3.RoundedRect = {
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(8, 8, 9, 9),
    Image = Images_2["component_assets/circle_17"],
}
v3.RoundedRectBorder = {
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(8, 8, 9, 9),
    Image = Images_2["component_assets/circle_17_stroke_1"],
}
v3.WhiteSquare = {
    Image = "rbxasset://textures/ui/InGameMenu/WhiteSquare.png",
    ScaleType = Enum.ScaleType.Stretch,
    SliceCenter = Rect.new(0, 0, 0, 0),
}
v3.Circle = if not FFlagCoreUiMigrateUIBloxToFoundation then
    Images_2["component_assets/circle_29"]
else
    "component_assets/circle_29"
v3.CircleCutout = "rbxasset://textures/ui/InGameMenu/CircleCutout.png"
v3.QuarterCircle = "rbxasset://textures/ui/InGameMenu/QuarterCircle.png"
v3.ExpandArrow = Images["InGameMenu/Icons/ExpandArrow"]
v3.SelectedCheck = Images["InGameMenu/Icons/SelectedCheck"]
v3.SuccessTick = Images["LuaApp/icons/status_progress"]
v3.RetryIcon = Images["LuaApp/icons/common_refresh"]
v3.ClearIcon = Images["InGameMenu/Icons/Clear"]
v3.SearchIcon = Images["LuaApp/icons/ic-search-new"]
v3.GameSettings = Images["InGameMenu/Icons/GameSettings"]
v3.Shadow = {
    Size = 8,
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(12, 12, 40, 40),
    Image = Images["InGameMenu/9Slice/DropShadow"],
}
v3.ToggleOutline = {
    Image = Images["InGameMenu/9Slice/ToggleOutline"],
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(18, 18, 18, 18),
}
v3.ToggleFill = {
    Image = Images["InGameMenu/9Slice/ToggleFill"],
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(18, 18, 18, 18),
}
v3.ToggleKnob = Images["InGameMenu/Graphic/SliderButton"]
v3.SliderHover = Images["InGameMenu/Graphic/sliderHover"]
v3.SliderCircle = {
    Image = Images["InGameMenu/9Slice/sliderCircle"],
    SliceCenter = Rect.new(8, 8, 9, 9),
    ScaleType = Enum.ScaleType.Slice,
}
v3.SliderButton = Images["InGameMenu/Graphic/SliderButton"]
v3.PlaceholderGameIcon = if not FFlagCoreUiMigrateUIBloxToFoundation then
    Images_2["icons/imageUnavailable"]
else
    "icons/imageUnavailable"
v2.Images = v3

return v2
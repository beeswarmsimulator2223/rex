-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants
-- Decompile time: 5.46 ms

local CorePackages = game:GetService("CorePackages")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeShortcutRemoveLeaveOnRespawnPage = SharedFlags.FFlagChromeShortcutRemoveLeaveOnRespawnPage
local FFlagChromeShortcutRemoveRespawnOnLeavePage = SharedFlags.FFlagChromeShortcutRemoveRespawnOnLeavePage
local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlags.FFlagResponsiveUnitsDeprecateTenFoot

require(CorePackages.Packages.ReactOtter)

local TenFootInterface = require(script.Parent.Parent.Parent.Parent.TenFootInterface)
local UIBlox = require(CorePackages.Packages.UIBlox)
local GetStyleTokens = require(script.Parent.Parent.Utility.GetStyleTokens)
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local v1 = GetStyleTokens()

local function withUIScale(a1)
    -- Line: 35
    -- upvalues: FFlagResponsiveUnitsDeprecateTenFoot (val), TenFootInterface (val)
    -- types: a1: number
    if FFlagResponsiveUnitsDeprecateTenFoot then
        return a1
    end

    return (if not TenFootInterface:IsEnabled() then 1 else 1.5) * a1
end

local v2 = {ICON_CELL_WIDTH = v1.Size.Size_1100}
v2.DIVIDER_CELL_WIDTH = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 5
else
    5
v2.ICON_SIZE = v1.Size.Size_900
v2.ICON_NAME_PREFIX = if not FFlagEnableConsoleExpControls then nil else "IconHitArea_"
v2.ICON_HIGHLIGHT_SIZE = UDim2.new(0, v1.Size.Size_900, 0, v1.Size.Size_900)
v2.ICON_DIVIDER_SIZE = UDim2.new(0, if not FFlagResponsiveUnitsDeprecateTenFoot then (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 1 else 1, 0, v1.Size.Size_700)
v2.ICON_DIVIDER_POSITION = UDim2.new(0, v1.Size.Size_50, 0.5, 0)
v2.ICON_BADGE_OFFSET_X = v1.Gap.XXLarge
v2.ICON_BADGE_OFFSET_Y = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 5
else
    5
v2.MEDIUM_ICON_SIZE = v1.Size.Size_700
v2.UNIBAR_END_PADDING = v1.Padding.XSmall
v2.MENU_SUBMENU_PADDING = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 10
else
    10
v2.UNIBAR_LEFT_MARGIN = v1.Padding.Small
v2.MENU_ICON_SCREEN_SIDE_OFFSET = v1.Gap.Large
v2.SUB_MENU_ROW_HEIGHT = v1.Size.Size_1400
v2.SUBMENU_CORNER_RADIUS = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 10
else
    10
v2.SUBMENU_PADDING_LEFT = v1.Padding.Small
v2.SUBMENU_PADDING_RIGHT = v1.Padding.Small
v2.SUBMENU_ROW_LABEL_FONT = v1.Typography.TitleLarge
v2.SUBMENU_ROW_PADDING = v1.Padding.Small
v2.SUBMENU_ROW_CORNER_RADIUS = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 10
else
    10
v2.SUBMENU_BOTTOM_PADDING = v1.Padding.XLarge
local new_2 = UDim2.new
local v3 = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 18
else
    18
v2.PIN_ICON_SIZE = new_2(0, if not FFlagResponsiveUnitsDeprecateTenFoot then (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 18 else 18, 0, v3)
v2.PIN_BUTTON_SIZE = v1.Size.Size_1000
v2.PIN_RIGHT_PADDING = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 13
else
    13
v2.PIN_CORNER_RADIUS = v1.Radius.Medium
v2.NEW_BADGE_SIZE = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 66
else
    66
v2.MENU_ANIMATION_SPRING = {
    dampingRatio = 1.1,
    frequency = 6.666666666666667,
    restingPositionLimit = 0.1,
    restingVelocityLimit = 0.05,
}
v2.UNIBAR_KEEP_OUT_AREA_ID = "unibar"
v2.SELFIE_VIEW_ID = "selfie_view"
v2.AVATAR_SWITCHER_ID = "avatar_switcher"
v2.SWITCH_SERVER_ID = "switch_server"
v2.IN_EXPERIENCE_SHOP_ID = "in_experience_shop"
v2.UNIBAR_SHORTCUTBAR_ID = "unibarShortcuts"
v2.TILTMENU_SHORTCUTBAR_ID = "tiltMenuShortcuts"
v2.TILTMENU_DIALOG_SHORTCUTBAR_ID = "tiltMenuDialogShortcuts"
v2.TILTMENU_RESPAWN_DIALOG_SHORTCUTBAR_ID = if not FFlagChromeShortcutRemoveLeaveOnRespawnPage then
    nil
else
    "tiltMenuRespawnDialogShortcuts"
v2.TILTMENU_LEAVE_DIALOG_SHORTCUTBAR_ID = if not FFlagChromeShortcutRemoveRespawnOnLeavePage then
    nil
else
    "tiltMenuLeaveDialogShortcuts"
v2.SHORTCUTBAR_DISPLAYORDER = 100
v2.WINDOW_HOST_GUI_NAME = "WindowHost"
v2.CLOSE_BUTTON_FRAME = UDim2.fromOffset(v1.Size.Size_1100, v1.Size.Size_1100)
local fromOffset = UDim2.fromOffset
local v4 = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 22
else
    22
v2.CLOSE_BUTTON_SIZE = fromOffset(if not FFlagResponsiveUnitsDeprecateTenFoot then (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 22 else 22, v4)
v2.CLOSE_ICON_SIZE = IconSize.Small
v2.CORNER_RADIUS = UDim.new(0, v1.Radius.Medium)
v2.WINDOW_DEFAULT_PADDING = v1.Padding.Small
v2.WINDOW_ICON_SIZE = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 42
else
    42
v2.DRAG_MAGNITUDE_THRESHOLD = 10
v2.WINDOW_MIN_DRAG_DISTANCE = 25
v2.DEFAULT_HEIGHT_LARGE = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 285
else
    285
v2.DEFAULT_WIDTH_LARGE = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 176
else
    176
v2.DEFAULT_HEIGHT = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 130
else
    130
v2.DEFAULT_WIDTH = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 176
else
    176
v2.MAX_HEIGHT_PORTRAIT = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 285
else
    285
v2.MAX_WIDTH_PORTRAIT = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 260
else
    260
v2.MAX_HEIGHT_LANDSCAPE = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 285
else
    285
v2.MAX_WIDTH_LANDSCAPE = if not FFlagResponsiveUnitsDeprecateTenFoot then
    (if not TenFootInterface:IsEnabled() then 1 else 1.5) * 260
else
    260
v2.SOCIAL_SLOTS = 3
v2.TOGGLE_SLOTS = 1
v2.NINE_DOT_SLOTS = 1
v2.CORE_SLOTS = 5
v2.MOBILE_TINY_PORTRAIT_SLOTS = 5
v2.MOBILE_PORTRAIT_SLOTS = 6
v2.MOBILE_LANDSCAPE_SLOTS = 7
v2.NON_MOBILE_SLOTS = 9
v2.MAX_NUM_UNIVERSES_SHOWN = 5
v2.ANALYTICS = {
    ICON_ACTIVATED = "chrome_unibar_icon_activated",
    ICON_DRAG_START = "chrome_unibar_icon_drag_started",
    ICON_DRAG_END = "chrome_unibar_icon_drag_ended",
    WINDOW_DRAG_START = "chrome_unibar_window_drag_started",
    WINDOW_DRAG_END = "chrome_unibar_window_drag_ended",
    WINDOW_RESIZE = "chrome_unibar_window_resized",
    WINDOW_OPENED = "chrome_unibar_window_opened",
    WINDOW_CLOSED = "chrome_unibar_window_closed",
    SCREEN_ORIENTATION_MAP = {
        [Enum.ScreenOrientation.LandscapeLeft] = "Landscape",
        [Enum.ScreenOrientation.LandscapeRight] = "Landscape",
        [Enum.ScreenOrientation.LandscapeSensor] = "Landscape",
        [Enum.ScreenOrientation.Portrait] = "Portrait",
        [Enum.ScreenOrientation.Sensor] = "Sensor",
    },
    INPUT_TYPE_MAP = {
        [Enum.UserInputType.MouseButton1] = "MouseAndKeyboard",
        [Enum.UserInputType.MouseButton2] = "MouseAndKeyboard",
        [Enum.UserInputType.MouseButton3] = "MouseAndKeyboard",
        [Enum.UserInputType.MouseWheel] = "MouseAndKeyboard",
        [Enum.UserInputType.MouseMovement] = "MouseAndKeyboard",
        [Enum.UserInputType.Keyboard] = "MouseAndKeyboard",
        [Enum.UserInputType.Gamepad1] = "Gamepad",
        [Enum.UserInputType.Gamepad2] = "Gamepad",
        [Enum.UserInputType.Gamepad3] = "Gamepad",
        [Enum.UserInputType.Gamepad4] = "Gamepad",
        [Enum.UserInputType.Gamepad5] = "Gamepad",
        [Enum.UserInputType.Gamepad6] = "Gamepad",
        [Enum.UserInputType.Gamepad7] = "Gamepad",
        [Enum.UserInputType.Gamepad8] = "Gamepad",
        [Enum.UserInputType.Touch] = "Touch",
    },
}

return v2
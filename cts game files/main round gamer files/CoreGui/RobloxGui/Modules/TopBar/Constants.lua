-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Constants
-- Decompile time: 6.66 ms

local u95
local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Display = require(CorePackages.Workspace.Packages.Display)
local getUIScale = Display.GetDisplayStore(false).getUIScale
local Parent = script.Parent.Parent
local TenFootInterface = require(Parent.TenFootInterface)
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local ChromeShared = Parent.Chrome.ChromeShared
local isNewTiltIconEnabled = require(Parent.isNewTiltIconEnabled)
local FFlagTopBarRefactor = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarRefactor
local FFlagResponsiveUnitsDeprecateTenFoot = require(CorePackages.Workspace.Packages.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local v1 = if not Enabled() then nil else require(ChromeShared.Utility.GetStyleTokens)()

local function withUIScale(a1)
    -- Line: 22
    -- upvalues: FFlagResponsiveUnitsDeprecateTenFoot (val), TenFootInterface (val), Enabled (val)
    -- types: a1: number
    if FFlagResponsiveUnitsDeprecateTenFoot then
        return a1
    end

    local v1 = if not TenFootInterface:IsEnabled() then 1 else 1.5

    if Enabled() then
        return v1 * a1
    end

    return a1
end

local Size_900 = if not Enabled() then 36 else v1.Size.Size_900
local v2 = Size_900 - 4

if not Enabled() then
    u95 = 58
elseif not FFlagResponsiveUnitsDeprecateTenFoot then
    local v3 = if not TenFootInterface:IsEnabled() then 1 else 1.5
    u95 = if not Enabled() then 58 else v3 * 58
else
    u95 = 58
end

local Size_1100 = if not Enabled() then 44 else v1.Size.Size_1100

local function getTopbarHeight()
    -- Line: 35
    -- upvalues: isNewTiltIconEnabled (val), Size_900 (val), Enabled (val), u95 (val)
    if not isNewTiltIconEnabled() then
        return Size_900
    end

    if Enabled() then
        return u95
    end

    return Size_900
end

local v4 = if isNewTiltIconEnabled() then if not Enabled() then Size_900 else u95 else Size_900
local v5 = if not Enabled() then v2 else Size_1100
local XXSmall = if not Enabled() then 2 else v1.Padding.XXSmall
local Large = if not Enabled() then 16 else v1.Gap.Large
local Small = if not Enabled() then 12 else v1.Padding.Small
local v6 = {
    Enum.UserInputType.Gamepad1,
    Enum.UserInputType.Gamepad2,
    Enum.UserInputType.Gamepad3,
    Enum.UserInputType.Gamepad4,
    Enum.UserInputType.Gamepad5,
    Enum.UserInputType.Gamepad6,
    Enum.UserInputType.Gamepad7,
    Enum.UserInputType.Gamepad8,
}
local v7 = {
    MenuIconOpenScale = 1.25,
    MenuIconKeepOutAreaId = "roblox-menu-icon",
    HealthBarKeepOutAreaId = "health-bar",
    MoreMenuKeepOutAreaId = "more-menu",
    ChatIconKeepOutAreaId = "chat-icon",
    BackIconKeepOutAreaId = "back-icon",
    TopBarKeepOutAreaId = "roblox-topbar",
    InitialHealth = 100,
    HealthPercentForOverlay = 0.05,
    ApplyDisplayScale = function(a1) -- Line: 66; upvalues: getUIScale (val); types: a1: number
        return getUIScale(false) * a1
    end,
    useDisplayScaleState = function(a1) -- Line: 69; upvalues: SignalsReact (val), Signals (val), Display (val); types: a1: number
        return SignalsReact.useSignalState(
            Signals.createComputed(function(a1_2) -- Line: 70; upvalues: Display (upval), a1 (val)
                return a1 * Display.GetDisplayStore(a1_2).getUIScale(a1_2)
            end)
        )
    end,
    TopBarHeight = v4,
    TopBarHeightTenFoot = if not Enabled() then 72 else nil,
    TopBarButtonHeight = v5,
    TopBarButtonPadding = XXSmall,
}
local Medium = if not FFlagTopBarRefactor then v4 - v5 - 2 * XXSmall else v1.Gap.Medium
v7.TopBarTopMargin = Medium
v7.LegacyCloseMenuIconSize = if not isNewTiltIconEnabled() then 30 else v4 - v1.Size.Size_100
v7.MENU_ICON_SIZE = if not Enabled() then 24 else v1.Size.Size_600
local v8 = {
    PaddingTop = if not Enabled() then 2 else v1.Padding.XXSmall,
    PaddingBottom = if not Enabled() then 2 else v1.Padding.XXSmall,
}
local v9 = Large + Small
local v10 = v9 + (if not isSideSheetEnabled then v4 else 0)
v8.PaddingLeft = v10 + (if not Enabled() then 2 else v1.Padding.XXSmall)
v8.ExtendedSize = v4 - (if not Enabled() then 4 else v1.Size.Size_100)
v7.UnibarFrame = v8
v7.ScreenSideOffset = Large
v7.ScreenSideOffsetTenFoot = if not Enabled() then 48 else nil
v7.TopBarPadding = Small
v7.HealthRedColor = Color3.fromRGB(255, 28, 0)
v7.HealthYellowColor = Color3.fromRGB(250, 235, 0)
v7.HealthGreenColor = Color3.fromRGB(27, 252, 107)
v7.InputType = {MouseAndKeyBoard = "MouseAndKeyboard", Touch = "Touch", Gamepad = "Gamepad"}
v7.GamepadInputTypes = v6
v7.Analytics = {
    ShowGamepadNavigationDialog = "show-gamepad-navigation-dialog",
    DismissGamepadNavigationDialog = "dismiss-gamepad-navigation-dialog",
    EventNameTopBarButtonActivated = "topbar-button-activated",
    ChatButtonName = "chat",
    MoreMenuButtonName = "more-menu",
    InventoryButtonName = "inventory",
    LeaderboardButtonName = "leaderboard",
    EmotesButtonName = "emotes",
    StatusActive = "active",
    StatusInactive = "inactive",
}
v7.LocalizedKeys = {
    UILessTooltipTitle = "CoreScripts.TopBar.Label.UILessHintTitle",
    UILessTooltipDescription = "CoreScripts.TopBar.Label.UILessHintDescription",
}

return v7
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.LeaveGame
-- Decompile time: 17.28 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local LocalizationService = game:GetService("LocalizationService")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local leaveGame = require(RobloxGui.Modules.Settings.leaveGame)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local Input = Responsive.Input
local useLastInput = Responsive.useLastInput
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local Localization_2 = require(CorePackages.Workspace.Packages.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local Foundation = require(CorePackages.Packages.Foundation)
local u83 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local Service = if not u83 then nil else require(RobloxGui.Modules.Chrome.Service)
local Constants = if not u83 then
    nil
else
    require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlags.FFlagResponsiveUnitsDeprecateTenFoot
local u125 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u125 then
    u125 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeShortcutRemoveRespawnOnLeavePage = SharedFlags.FFlagChromeShortcutRemoveRespawnOnLeavePage
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local PioneerLeaveReason = require(CorePackages.Workspace.Packages.PioneerUtils).PioneerLeaveReason
local FFlagPioneerLeaveLogsOut = SharedFlags.FFlagPioneerLeaveLogsOut
local FFlagLeaveGameButtonKeepsFocusWhileLeaving = require(RobloxGui.Modules.Settings.Flags.FFlagLeaveGameButtonKeepsFocusWhileLeaving)
local Constants_2 = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local LocalizationKeys = InExperienceSideSheet.Constants.LocalizationKeys
local FFlagPioneerLogoutButtonLabel = InExperienceSideSheet.Flags.FFlagPioneerLogoutButtonLabel
local u186 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local FoundationProvider = Foundation.FoundationProvider
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View

local function LeaveButtonsContainer(a1)
    -- Line: 88
    -- upvalues: React (val), FFlagLeaveGameButtonKeepsFocusWhileLeaving (val), useLastInput (val)
    -- upvalues: useFocusGuiObject (val), useLocalization (val), isPioneerLaunch (val), FFlagPioneerLeaveLogsOut (val)
    -- upvalues: LocalizationKeys (val), FFlagPioneerLogoutButtonLabel (val), Constants_2 (val), Input (val)
    -- upvalues: leaveGame (val), PioneerLeaveReason (val), Utility (val), View (val), u125 (val), Text (val)
    -- upvalues: Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1 = nil
    local u14 = nil

    if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
        local v2, v3 = React.useState(false)
        v1 = v2
        u14 = v3
    end

    local u20 = if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then nil else React.useRef(false)

    local function setLeaving(a1) -- Line: 96; upvalues: u20 (val), u14 (ref); types: a1: boolean
        u20.current = a1
        u14(a1)
    end

    local u26 = useLastInput()
    local u28 = useFocusGuiObject()
    local v4 = {}
    local QuitConfirmation = if not isPioneerLaunch() then
        if not FFlagPioneerLogoutButtonLabel then
            Constants_2.ConfirmLeaveGameLocalizedKey
        else
            if not isPioneerLaunch() then
                Constants_2.ConfirmLeaveGameLocalizedKey
            else
                if not FFlagPioneerLeaveLogsOut then
                    Constants_2.ConfirmLeaveGameLocalizedKey
                else
                    LocalizationKeys.LogoutConfirmation
    else
        if FFlagPioneerLeaveLogsOut then
            if not FFlagPioneerLogoutButtonLabel then
                Constants_2.ConfirmLeaveGameLocalizedKey
            else
                if not isPioneerLaunch() then
                    Constants_2.ConfirmLeaveGameLocalizedKey
                else
                    if not FFlagPioneerLeaveLogsOut then
                        Constants_2.ConfirmLeaveGameLocalizedKey
                    else
                        LocalizationKeys.LogoutConfirmation
        else
            LocalizationKeys.QuitConfirmation
    v4.ConfirmLeaveGame = QuitConfirmation
    local QuitButton = if not isPioneerLaunch() then
        if not FFlagPioneerLogoutButtonLabel then
            Constants_2.LeaveGameLocalizedKey
        else
            if not isPioneerLaunch() then
                Constants_2.LeaveGameLocalizedKey
            else
                if not FFlagPioneerLeaveLogsOut then
                    Constants_2.LeaveGameLocalizedKey
                else
                    LocalizationKeys.LogoutButton
    else
        if FFlagPioneerLeaveLogsOut then
            if not FFlagPioneerLogoutButtonLabel then
                Constants_2.LeaveGameLocalizedKey
            else
                if not isPioneerLaunch() then
                    Constants_2.LeaveGameLocalizedKey
                else
                    if not FFlagPioneerLeaveLogsOut then
                        Constants_2.LeaveGameLocalizedKey
                    else
                        LocalizationKeys.LogoutButton
        else
            LocalizationKeys.QuitButton
    v4.LeaveGame = QuitButton
    local Resume = if not isPioneerLaunch() then
        Constants_2.DontLeaveGameLocalizedKey
    else
        if FFlagPioneerLeaveLogsOut then
            Constants_2.DontLeaveGameLocalizedKey
        else
            LocalizationKeys.Resume
    v4.DontLeaveGame = Resume
    local v5 = useLocalization(v4)
    local ConfirmLeaveGame = v5.ConfirmLeaveGame
    local LeaveGame = v5.LeaveGame
    local v6 = {u26, u28}

    React.useEffect(
        function() -- Line: 129; upvalues: u26 (val), Input (upval), u28 (val), u4 (val)
            if u26 ~= Input.Touch then
                u28(u4.current)
                return
            end

            u28(nil)
        end,
        v6
    )

    if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
        local setShowLeaving = a1.setShowLeaving
        local v7 = {setShowLeaving, u28}

        React.useEffect(
            function() -- Line: 139; upvalues: setShowLeaving (val), u20 (val), u14 (ref), u28 (val), u4 (val)
                if not setShowLeaving then
                    return nil
                end

                setShowLeaving(function(a1)
                    -- Line: 143
                    -- upvalues: u20 (upval), u14 (upval), u28 (upval), u4 (upval)
                    -- types: a1: boolean
                    if a1 and u20.current then
                        return false
                    end

                    u20.current = a1
                    u14(a1)

                    if a1 then
                        u28(u4.current)
                    end

                    return true
                end)

                return function() -- Line: 153; upvalues: setShowLeaving (upval)
                    setShowLeaving(nil)
                end
            end,
            v7
        )
    end

    return (React.createElement(
        View,
        {
            tag = "size-full-0 auto-y col",
            Position = UDim2.new(0, 0, 0, if not u125 then 0 else 100),
        },
        {
            LeaveGameText = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = ConfirmLeaveGame,
                    Size = UDim2.new(1, 0, 0, if not Utility:IsSmallTouchScreen() then 200 else 100),
                    tag = {
                        ["text-wrap"] = true,
                        ["text-heading-medium"] = not Utility:IsSmallTouchScreen() and not u125,
                        ["text-heading-small"] = Utility:IsSmallTouchScreen(),
                        ["text-heading-large"] = u125,
                    },
                }
            ),
            LeaveButtonsContainer = React.createElement(
                View,
                {LayoutOrder = 2, tag = "size-full-0 auto-y row align-x-center gap-xlarge wrap"},
                {
                    LeaveGameButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            text = LeaveGame,
                            size = InputSize.Large,
                            variant = ButtonVariant.SoftEmphasis,
                            width = UDim.new(0, if not u125 then 200 else 300),
                            ref = u4,
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 159
                                    -- upvalues: FFlagLeaveGameButtonKeepsFocusWhileLeaving (upval), u20 (val)
                                    -- upvalues: u14 (ref), FFlagPioneerLeaveLogsOut (upval), isPioneerLaunch (upval)
                                    -- upvalues: leaveGame (upval), PioneerLeaveReason (upval)
                                    if FFlagLeaveGameButtonKeepsFocusWhileLeaving then
                                        if u20.current then
                                            return
                                        end

                                        u20.current = true
                                        u14(true)
                                    end

                                    if not FFlagPioneerLeaveLogsOut then
                                        if not isPioneerLaunch() then
                                            leaveGame(
                                                true,
                                                if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then
                                                    nil
                                                else
                                                    {keepSelection = true}
                                            )
                                        else
                                            leaveGame(
                                                false,
                                                {shouldNativeExit = true, keepSelection = if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then
                                                    nil
                                                else
                                                    true}
                                            )
                                        end
                                    elseif isPioneerLaunch() then
                                        leaveGame(
                                            false,
                                            {
                                                inhibitAppRating = true,
                                                leaveReason = PioneerLeaveReason.Logout,
                                                keepSelection = if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then
                                                    nil
                                                else
                                                    true,
                                            }
                                        )
                                    elseif not isPioneerLaunch() then
                                        leaveGame(
                                            true,
                                            if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then
                                                nil
                                            else
                                                {keepSelection = true}
                                        )
                                    else
                                        leaveGame(
                                            false,
                                            {
                                                shouldNativeExit = true,
                                                keepSelection = if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then
                                                    nil
                                                else
                                                    true,
                                            }
                                        )
                                    end

                                    if FFlagLeaveGameButtonKeepsFocusWhileLeaving and isPioneerLaunch() then
                                        u20.current = false
                                        u14(false)
                                    end
                                end,
                                {leaveGame}
                            ),
                            isLoading = if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then nil else v1,
                            testId = if not FFlagPioneerLogoutButtonLabel then nil else "--leave-game-page-button-leave",
                        }
                    ),
                    DontLeaveGameButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 2,
                            text = v5.DontLeaveGame,
                            size = InputSize.Large,
                            variant = ButtonVariant.Subtle,
                            width = UDim.new(0, if not u125 then 200 else 300),
                            onActivated = React.useCallback(
                                function() -- Line: 186; upvalues: a1 (val), Utility (upval)
                                    a1.dontLeaveFromButton(Utility:IsUsingGamepad())
                                end,
                                {Utility, a1.dontLeaveFromButton}
                            ),
                            testId = if not FFlagPioneerLogoutButtonLabel then
                                nil
                            else
                                "--leave-game-page-button-dont-leave",
                        }
                    ),
                }
            ),
        }
    ))
end

local function LeaveGameContainer(a1)
    -- Line: 233
    -- upvalues: Localization (val), LocalizationService (val), React (val), LocalizationProvider (val)
    -- upvalues: FoundationProvider (val), Foundation (val), ReactFocusNavigation (val), u186 (val)
    -- upvalues: LeaveButtonsContainer (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FoundationProvider = React.createElement(
                FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {
                    FocusNavigationProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {value = u186},
                        {
                            LeaveButtonsContainer = React.createElement(LeaveButtonsContainer, a1),
                        }
                    ),
                }
            ),
        }
    )
end

local u240 = (function()
    -- Line: 251
    -- upvalues: RobloxGui (val), EngineFeature (val), RbxAnalyticsService (val), Constants_2 (val), ReactRoblox (val)
    -- upvalues: React (val), LeaveGameContainer (val), FFlagLeaveGameButtonKeepsFocusWhileLeaving (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    u8.playsessionid = ""

    if EngineFeature then
        u8.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    end

    function u8.DontLeaveFunc(a1) -- Line: 260; upvalues: u8 (val), RbxAnalyticsService (upval), Constants_2 (upval)
        if u8.HubRef then
            u8.HubRef:PopMenu(a1, true)
        end

        RbxAnalyticsService:SetRBXEventStream(
            Constants_2.AnalyticsTargetName,
            Constants_2.AnalyticsInGameMenuName,
            Constants_2.AnalyticsLeaveGameName,
            {
                confirmed = Constants_2.AnalyticsCancelledName,
                universeid = tostring(game.GameId),
                source = Constants_2.AnalyticsLeaveGameSource,
                playsessionid = u8.playsessionid,
            }
        )
    end

    function u8.DontLeaveFromHotkey(a1, a2, a3) -- Line: 277; upvalues: u8 (val)
        if a2 == Enum.UserInputState.Begin then
            local v1 = true

            if a3.UserInputType ~= Enum.UserInputType.Gamepad1 then
                v1 = true

                if a3.UserInputType ~= Enum.UserInputType.Gamepad2 then
                    v1 = true

                    if a3.UserInputType ~= Enum.UserInputType.Gamepad3 then
                        v1 = a3.UserInputType == Enum.UserInputType.Gamepad4
                    end
                end
            end

            u8.DontLeaveFunc(v1)
        end
    end

    function u8.DontLeaveFromButton(a1) -- Line: 287; upvalues: u8 (val)
        u8.DontLeaveFunc(a1)
    end

    u8.ShowLeaving = nil

    function u8.SetShowLeaving(a1) -- Line: 293; upvalues: u8 (val); types: a1: function?
        u8.ShowLeaving = a1
    end

    u8.TabHeader = nil
    u8.Page.Name = "LeaveGamePage"
    u8.ShouldShowBottomBar = false
    u8.ShouldShowHubBar = false

    function u8.RenderPage()
        -- Line: 305
        -- upvalues: u8 (val), ReactRoblox (upval), React (upval), LeaveGameContainer (upval)
        -- upvalues: FFlagLeaveGameButtonKeepsFocusWhileLeaving (upval)
        u8.PageRoot = ReactRoblox.createRoot(u8.Page)
        local PageRoot = u8.PageRoot
        local createElement = React.createElement
        local v1 = {
            dontLeaveFromButton = u8.DontLeaveFromButton,
            setShowLeaving = if not FFlagLeaveGameButtonKeepsFocusWhileLeaving then nil else u8.SetShowLeaving,
        }

        PageRoot:render((createElement(LeaveGameContainer, v1)))
    end

    function u8.UnmountPage() -- Line: 313; upvalues: u8 (val)
        if u8.PageRoot then
            u8.PageRoot:unmount()
        end
    end

    u8.Page.Size = UDim2.new(1, 0, 0, 0)

    return u8
end)()

u240.Displayed.Event:connect(function()
    -- Line: 327
    -- upvalues: u240 (ref), FFlagEnableConsoleExpControls (val), u83 (val)
    -- upvalues: FFlagChromeShortcutRemoveRespawnOnLeavePage (val), Service (val), Constants (val)
    -- upvalues: ContextActionService (val)
    u240.RenderPage()

    if not FFlagEnableConsoleExpControls then
        ContextActionService:BindCoreAction("LeaveGameCancelAction", u240.DontLeaveFromHotkey, false, Enum.KeyCode.ButtonB)
        return
    end

    if not u83 then
        return
    end

    if FFlagChromeShortcutRemoveRespawnOnLeavePage then
        Service:setShortcutBar(Constants.TILTMENU_LEAVE_DIALOG_SHORTCUTBAR_ID)
        return
    end

    Service:setShortcutBar(Constants.TILTMENU_DIALOG_SHORTCUTBAR_ID)
end)

u240.Hidden.Event:connect(function() -- Line: 347; upvalues: u240 (ref), ContextActionService (val)
    u240.UnmountPage()
    ContextActionService:UnbindCoreAction("LeaveGameCancelAction")
end)

return u240
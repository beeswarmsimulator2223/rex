-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.SideSheet
-- Decompile time: 58.75 ms

local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Chrome = require(Parent.Chrome)
local CoreScriptsCommon = require(Parent.CoreScriptsCommon)
local Display = require(Parent.Display)
local Drawer = require(Parent.Drawer)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Responsive = require(Parent.Responsive)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SwitchServer = require(Parent.SwitchServer)
local Divider = Foundation.Divider
local DrawerContainer = Drawer.DrawerContainer
local ExperienceDetailsRow = require(InExperienceSideSheet.Components.ExperienceDetailsRow)
local Footer = require(InExperienceSideSheet.Components.Footer)
local UserProfileRow = require(InExperienceSideSheet.Components.UserProfileRow)
local ScrollView = Foundation.ScrollView
local SideSheetWidgetList = require(InExperienceSideSheet.Components.SideSheetWidgetList)
local VerticalList = require(InExperienceSideSheet.Components.VerticalList)
local View = Foundation.View
local FocusRoot = FocusNavigationUtils.FocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local useDrawerShouldMount = Drawer.Hooks.useDrawerShouldMount
local useScaledValue = Foundation.Hooks.useScaledValue
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens
local useBackgroundStyle = require(InExperienceSideSheet.Hooks.useBackgroundStyle)
local useSideSheetFocusNavScrollViewAnimation = require(InExperienceSideSheet.Hooks.useSideSheetFocusNavScrollViewAnimation)
local Constants = require(InExperienceSideSheet.Common.Constants)
local GetIntegrationsStore = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore
local wrapWithProviders = require(InExperienceSideSheet.Utils.wrapWithProviders)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getIsPeoplePageOpen = require(InExperienceSideSheet.Utils.getIsPeoplePageOpen)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local nextWrappedInteger = require(Parent.AppCommonLib).nextWrappedInteger
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local Flags = require(InExperienceSideSheet.Flags)
local SharedFlags = require(Parent.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage
local FFlagSideSheetOpenPeoplePageRestoreChat = Flags.FFlagSideSheetOpenPeoplePageRestoreChat
local FFlagSideSheetFullWidthScrollView = Flags.FFlagSideSheetFullWidthScrollView
local FFlagMoveTraversalButtonToSideSheet = SharedFlags.FFlagMoveTraversalButtonToSideSheet
local FFlagSideSheetUnifiedMenuOrder = SharedFlags.FFlagSideSheetUnifiedMenuOrder
local FFlagEnableSideSheetWidgets = SharedFlags.FFlagEnableSideSheetWidgets
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagUseAnimateScrollViewToSelectionHelper = SharedFlags.FFlagUseAnimateScrollViewToSelectionHelper
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local FIntSideSheetLoadBehavior = Flags.FIntSideSheetLoadBehavior
local u179 = FFlagEnableSideSheetWidgets

if not u179 then
    u179 = isPioneerLaunch()
end

local u185 = FIntSideSheetLoadBehavior ~= Constants.SideSheetLoadBehavior.Startup
local WhatsNewAnchor = if not FFlagEnableWhatsNew then
    nil
else
    require(Parent.WhatsNew).WhatsNewAnchor
local SwitchServerTelemetry = SwitchServer.SwitchServerTelemetry
local u199 = {
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D,
}
local u208 = {
    TraversalButton = -2,
    TraversalDivider = -1,
    ExperienceDetails = 0,
    HeaderDivider = 1,
    TopWidgets = 2,
    PrimaryList = if not u179 then 2 else 3,
}
u208.ListDivider = if not u179 then 3 else 4
u208.SecondaryList = if not u179 then 4 else 5
u208.BottomWidgets = if not u179 then 5 else 6
local v1 = {}
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local MouseIconOverrideService = CoreScriptsCommon.MouseIconOverrideService
local usePreferredInput = Responsive.usePreferredInput

local function getDeviceSafePadding(a1) -- Line: 150; upvalues: Display (val)
    return Display.GetDisplayStore(a1).getDeviceSafePadding(a1)
end

local function getIsMenuShownBesideSideSheet(a1) -- Line: 154; upvalues: GetSideSheetConfigStore (val)
    return GetSideSheetConfigStore(false).getIsMenuShownBesideSideSheet(a1)
end

local function getIsWindowShownBesideSideSheet(a1) -- Line: 158; upvalues: GetSideSheetConfigStore (val)
    return GetSideSheetConfigStore(false).getWindowShownBesideSideSheet(a1) ~= nil
end

local function getAboveFoldIntegrations(a1) -- Line: 162; upvalues: GetIntegrationsStore (val)
    return GetIntegrationsStore(a1).getAboveFoldIntegrations(a1)
end

local function getBelowFoldIntegrations(a1) -- Line: 166; upvalues: GetIntegrationsStore (val)
    return GetIntegrationsStore(a1).getBelowFoldIntegrations(a1)
end

local function getScrollableContentTopWidgetIntegrations(a1) -- Line: 170; upvalues: GetIntegrationsStore (val)
    return GetIntegrationsStore(a1).getScrollableContentTopWidgetIntegrations(a1)
end

local function getScrollableContentBottomWidgetIntegrations(a1) -- Line: 174; upvalues: GetIntegrationsStore (val)
    return GetIntegrationsStore(a1).getScrollableContentBottomWidgetIntegrations(a1)
end

local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local u293 = nil

local function SideSheetContent(a1)
    -- Line: 181
    -- upvalues: useScaledValue (val), useStyleSheet (val), FFlagSideSheetFullWidthScrollView (val)
    -- upvalues: FFlagMoveTraversalButtonToSideSheet (val), useTokens (val), useBackgroundStyle (val)
    -- upvalues: SignalsReact (val), getDeviceSafePadding (val), useDrawerShouldMount (val)
    -- upvalues: FFlagSideSheetOpenPeoplePage (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: getSideSheetVisibility (val), getIsPeoplePageOpen (val), getDidSideSheetOpenWithPeoplePage (val)
    -- upvalues: getHasRoomForPeoplePage (val), getIsMenuShownBesideSideSheet (val)
    -- upvalues: getIsWindowShownBesideSideSheet (val), getScrollableContentTopWidgetIntegrations (val), u179 (val)
    -- upvalues: React (val), SidesheetAnalytics (val), u185 (val), useFocusGuiObject (val), useLastInputMode (val)
    -- upvalues: FFlagSideSheetOpenPeoplePageRestoreChat (val), usePreferredInput (val), Signals (val), GuiService (val)
    -- upvalues: nextWrappedInteger (val), Responsive (val), MouseIconOverrideService (val)
    -- upvalues: FFlagShowSwitchServerButton (val), isPioneerLaunch (val), GetSwitchServerStore (val)
    -- upvalues: SwitchServerTelemetry (val), ContextActionService (val), u199 (val), toggleSideSheet (val)
    -- upvalues: FFlagUseAnimateScrollViewToSelectionHelper (val), useSideSheetFocusNavScrollViewAnimation (val)
    -- upvalues: Constants (val), GetSideSheetConfigStore (val), closePeoplePageOpenedWithSideSheet (val)
    -- upvalues: InExperienceSideSheet (val), registerInGameMenuPeoplePageActions (val), AnalyticsConstants (val)
    -- upvalues: UserProfileRow (val), u208 (val), ExperienceDetailsRow (val), FFlagSideSheetUnifiedMenuOrder (val)
    -- upvalues: View (val), Divider (val), SideSheetWidgetList (val), Chrome (val), VerticalList (val)
    -- upvalues: getAboveFoldIntegrations (val), getBelowFoldIntegrations (val)
    -- upvalues: getScrollableContentBottomWidgetIntegrations (val), ScrollView (val), Footer (val)
    -- upvalues: FFlagEnableWhatsNew (val), WhatsNewAnchor (val), DrawerContainer (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1
    local u3 = useScaledValue(320)
    local v2 = useStyleSheet()
    local v3 = if FFlagSideSheetFullWidthScrollView then
        useTokens()
    else
        if not FFlagMoveTraversalButtonToSideSheet then nil else useTokens()
    local v4 = useBackgroundStyle()
    local v5 = SignalsReact.useSignalState(getDeviceSafePadding)
    local v6 = useDrawerShouldMount()
    local u21 = if FFlagSideSheetOpenPeoplePage then
        SignalsReact.useSignalState(getSideSheetVisibility)
    else
        if not FFlagKeepSideSheetOpenBesideMenu then
            false
        else
            SignalsReact.useSignalState(getSideSheetVisibility)
    local v7 = if not FFlagSideSheetOpenPeoplePage then
        false
    else
        SignalsReact.useSignalState(getIsPeoplePageOpen)
    local v8 = (if not FFlagSideSheetOpenPeoplePage then
        false
    else
        SignalsReact.useSignalState(getDidSideSheetOpenWithPeoplePage))
        and u21 and v7
    local v9 = v8
    local u54 = if not FFlagKeepSideSheetOpenBesideMenu then
        false
    else
        SignalsReact.useSignalState(getHasRoomForPeoplePage)
    local v10 = if not FFlagKeepSideSheetOpenBesideMenu then
        false
    else
        SignalsReact.useSignalState(getIsMenuShownBesideSideSheet)
    local u66 = if not FFlagKeepSideSheetOpenBesideMenu then
        false
    else
        SignalsReact.useSignalState(getIsWindowShownBesideSideSheet)

    if FFlagKeepSideSheetOpenBesideMenu then
        v9 = v9 or u21 and (v10 or u66)
        v8 = v9 or u21 and u54
    end

    local v11 = SignalsReact.useSignalState(getScrollableContentTopWidgetIntegrations)
    local v12 = u179 and #v11 > 0
    local v13 = React.useCallback(
        function(a1) -- Line: 223; upvalues: SidesheetAnalytics (upval)
            SidesheetAnalytics.logSidesheetClosed(a1.source)
        end,
        {}
    )
    local u116 = React.useRef(if not u185 then nil else if not getSideSheetVisibility(false) then nil else false)
    local u118 = useFocusGuiObject()
    local u120 = useLastInputMode()
    local v14 = {u118, u120}
    local v15 = React.useCallback(
        function(a1) -- Line: 233; upvalues: u120 (val), u116 (val), u118 (val); types: a1: userdata
            if u120 == "Focus" and u116.current == false then
                u116.current = true
                u118(a1)
            end
        end,
        v14
    )
    local u131 = React.useRef(false)
    local u137 = if not FFlagSideSheetOpenPeoplePageRestoreChat then nil else React.useRef(nil)
    local u143 = if not FFlagSideSheetOpenPeoplePageRestoreChat then nil else React.useRef(false)
    local u149 = if not FFlagSideSheetOpenPeoplePageRestoreChat then nil else React.useRef(0)
    local u153 = React.useRef(false)
    local u155 = usePreferredInput()
    local u159 = React.useRef(false)
    local useEffect = React.useEffect
    local v16 = {if not FFlagSideSheetOpenPeoplePageRestoreChat then nil else a1.ChatSelector}

    useEffect(
        function()
            -- Line: 260
            -- upvalues: Signals (upval), getSideSheetVisibility (upval)
            -- upvalues: FFlagSideSheetOpenPeoplePageRestoreChat (upval), a1 (val), u137 (val), u143 (val)
            -- upvalues: GuiService (upval), u131 (val), u149 (val), nextWrappedInteger (upval)
            local u3 = Signals.createEffect(function(a1_2)
                -- Line: 261
                -- upvalues: getSideSheetVisibility (upval), FFlagSideSheetOpenPeoplePageRestoreChat (upval), a1 (upval)
                -- upvalues: u137 (upval), u143 (upval), GuiService (upval), u131 (upval), u149 (upval)
                -- upvalues: nextWrappedInteger (upval)
                local v1 = getSideSheetVisibility(a1_2)

                if FFlagSideSheetOpenPeoplePageRestoreChat
                    and a1.ChatSelector
                    and v1
                    and not u137.current
                    and not u143.current then
                    local Visibility = a1.ChatSelector:GetVisibility()

                    if not GuiService.MenuIsOpen or Visibility then
                        u131.current = Visibility
                    else
                        u131.current = UserSettings().GameSettings.ChatVisible
                    end
                end

                GuiService:SetMenuIsOpen(v1, "InExperienceSideSheet")

                if FFlagSideSheetOpenPeoplePageRestoreChat and a1.ChatSelector then
                    if v1 then
                        u149.current = nextWrappedInteger(u149.current)
                        u143.current = false

                        if u137.current then
                            u137.current:Disconnect()

                            u137.current = nil
                        end

                        a1.ChatSelector:SetVisible(false)

                        return
                    end

                    if u131.current and not u137.current and not u143.current then
                        local function restoreChat()
                            -- Line: 298
                            -- upvalues: u137 (upval), u143 (upval), a1 (upval), u131 (upval)
                            if u137.current then
                                u137.current:Disconnect()
                            end

                            u137.current = nil
                            u143.current = false

                            a1.ChatSelector:SetVisible(true)

                            u131.current = false
                        end

                        if GuiService.MenuIsOpen then
                            u137.current = GuiService.MenuClosed:Once(function()
                                -- Line: 311
                                -- upvalues: u149 (upval), u143 (upval), u137 (upval), getSideSheetVisibility (upval)
                                -- upvalues: a1 (upval), u131 (upval)
                                local current = u149.current
                                u143.current = true

                                if u137.current then
                                    u137.current:Disconnect()

                                    u137.current = nil
                                end

                                task.defer(function()
                                    -- Line: 318
                                    -- upvalues: u149 (upval), current (val), getSideSheetVisibility (upval)
                                    -- upvalues: u143 (upval), u137 (upval), a1 (upval), u131 (upval)
                                    if u149.current == current and not getSideSheetVisibility() then
                                        if u137.current then
                                            u137.current:Disconnect()
                                        end

                                        u137.current = nil
                                        u143.current = false

                                        a1.ChatSelector:SetVisible(true)

                                        u131.current = false

                                        return
                                    end

                                    u143.current = false
                                end)
                            end)
                            return
                        end

                        if u137.current then
                            u137.current:Disconnect()
                        end

                        u137.current = nil
                        u143.current = false

                        a1.ChatSelector:SetVisible(true)

                        u131.current = false
                    end
                end
            end)
            return function()
                -- Line: 333
                -- upvalues: u3 (val), FFlagSideSheetOpenPeoplePageRestoreChat (upval), u149 (upval)
                -- upvalues: nextWrappedInteger (upval), u143 (upval), u137 (upval), GuiService (upval)
                u3()

                if FFlagSideSheetOpenPeoplePageRestoreChat then
                    u149.current = nextWrappedInteger(u149.current)
                    u143.current = false
                end

                if FFlagSideSheetOpenPeoplePageRestoreChat and u137.current then
                    u137.current:Disconnect()

                    u137.current = nil
                end

                if GuiService.MenuIsOpen then
                    GuiService:SetMenuIsOpen(false, "InExperienceSideSheet")
                end
            end
        end,
        v16
    )

    local useEffect_2 = React.useEffect
    v16 = {a1.ChatSelector, u155}

    useEffect_2(
        function()
            -- Line: 352
            -- upvalues: Signals (upval), getSideSheetVisibility (upval)
            -- upvalues: FFlagSideSheetOpenPeoplePageRestoreChat (upval), a1 (val), u131 (val), u155 (val)
            -- upvalues: Responsive (upval), u153 (val), MouseIconOverrideService (upval), u185 (upval), u116 (val)
            -- upvalues: FFlagShowSwitchServerButton (upval), isPioneerLaunch (upval), GetSwitchServerStore (upval)
            -- upvalues: u159 (val), SwitchServerTelemetry (upval)
            local u3 = Signals.createEffect(function(a1_2)
                -- Line: 353
                -- upvalues: getSideSheetVisibility (upval), FFlagSideSheetOpenPeoplePageRestoreChat (upval), a1 (upval)
                -- upvalues: u131 (upval), u155 (upval), Responsive (upval), u153 (upval)
                -- upvalues: MouseIconOverrideService (upval), u185 (upval), u116 (upval)
                -- upvalues: FFlagShowSwitchServerButton (upval), isPioneerLaunch (upval), GetSwitchServerStore (upval)
                -- upvalues: u159 (upval), SwitchServerTelemetry (upval)
                local v1 = getSideSheetVisibility(a1_2)

                if not FFlagSideSheetOpenPeoplePageRestoreChat and a1.ChatSelector then
                    if v1 then
                        u131.current = a1.ChatSelector:GetVisibility()
                        a1.ChatSelector:SetVisible(false)
                    elseif u131.current then
                        a1.ChatSelector:SetVisible(true)

                        u131.current = false
                    end
                end

                if u155 == Responsive.Input.Pointer then
                    if not v1 then
                        if not v1 and u153.current then
                            MouseIconOverrideService.pop("InExperienceSideSheet")

                            u153.current = false
                        end
                    elseif not u153.current then
                        MouseIconOverrideService.push("InExperienceSideSheet", Enum.OverrideMouseIconBehavior.ForceShow)

                        u153.current = true
                    elseif not v1 and u153.current then
                        MouseIconOverrideService.pop("InExperienceSideSheet")

                        u153.current = false
                    end
                end

                if not v1 then
                    u116.current = nil
                elseif not u185 or not u116.current then
                    u116.current = false
                end

                if v1 then
                    if FFlagShowSwitchServerButton then
                        if GetSwitchServerStore(a1_2).shouldEnableSwitchServer(a1_2)
                            and not u159.current then
                            u159.current = true
                            SwitchServerTelemetry.sendSwitchServerButtonActions({event_type = "impression"})
                        end
                    elseif isPioneerLaunch()
                        and GetSwitchServerStore(a1_2).shouldEnableSwitchServer(a1_2)
                        and not u159.current then
                        u159.current = true
                        SwitchServerTelemetry.sendSwitchServerButtonActions({event_type = "impression"})
                    end
                end
            end)
            local u14 = nil

            if a1.ChatSelector then
                u14 = a1.ChatSelector.VisibilityStateChanged:connect(function(a1)
                    -- Line: 399
                    -- upvalues: getSideSheetVisibility (upval), u131 (upval)
                    if getSideSheetVisibility() and a1 then
                        u131.current = false
                    end
                end)
            end

            return function() -- Line: 406; upvalues: u3 (val), u14 (ref)
                u3()

                if u14 ~= nil then
                    u14:disconnect()
                end
            end
        end,
        v16
    )

    React.useEffect(
        function()
            -- Line: 413
            -- upvalues: ContextActionService (upval), u116 (val), u199 (upval), getSideSheetVisibility (upval)
            -- upvalues: FFlagSideSheetOpenPeoplePage (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
            -- upvalues: toggleSideSheet (upval)
            local v1 = ContextActionService
            local v2 = u199
            local v3 = unpack(v2)

            v1:BindCoreAction(
                "SideSheetBlockInputAction",
                function(a1, a2, a3) -- Line: 414; upvalues: u116 (upval)
                    if a2 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    if u116.current ~= nil then
                        return Enum.ContextActionResult.Sink
                    end

                    return Enum.ContextActionResult.Pass
                end,
                false,
                v3
            )

            v1 = ContextActionService
            local ButtonR2 = Enum.KeyCode.ButtonR2

            v1:BindCoreAction(
                "SideSheetSinkR2Action",
                function(a1, a2, a3) -- Line: 424; upvalues: getSideSheetVisibility (upval)
                    if getSideSheetVisibility() then
                        return Enum.ContextActionResult.Sink
                    end

                    return Enum.ContextActionResult.Pass
                end,
                false,
                ButtonR2
            )

            v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB
            local ButtonStart = Enum.KeyCode.ButtonStart

            v1:BindCoreAction(
                "SideSheetCloseAction",
                function(a1, a2, a3)
                    -- Line: 431
                    -- upvalues: FFlagSideSheetOpenPeoplePage (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
                    -- upvalues: getSideSheetVisibility (upval), toggleSideSheet (upval)
                    if not FFlagSideSheetOpenPeoplePage and not FFlagKeepSideSheetOpenBesideMenu then
                        if not getSideSheetVisibility() then
                            return Enum.ContextActionResult.Pass
                        end

                        toggleSideSheet(false)

                        return Enum.ContextActionResult.Sink
                    end

                    if a2 ~= Enum.UserInputState.Begin or not getSideSheetVisibility() then
                        return Enum.ContextActionResult.Pass
                    end

                    toggleSideSheet(false)

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonB,
                ButtonStart
            )

            return function() -- Line: 448; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("SideSheetBlockInputAction")
                ContextActionService:UnbindCoreAction("SideSheetSinkR2Action")
                ContextActionService:UnbindCoreAction("SideSheetCloseAction")
            end
        end,
        {}
    )

    local v17 = if not FFlagUseAnimateScrollViewToSelectionHelper then
        nil
    else
        useSideSheetFocusNavScrollViewAnimation()
    local left_2 = if not FFlagKeepSideSheetOpenBesideMenu then
        v5.left
    else
        math.max(0, v5.left - Constants.MenuScreenMargin)
    local top = v5.top
    local bottom = v5.bottom

    if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
        v1 = {u3}
        React.useEffect(
            function() -- Line: 475; upvalues: GetSideSheetConfigStore (upval), u3 (val)
                GetSideSheetConfigStore(false).setSideSheetDrawerWidth(u3)
            end,
            v1
        )
    end

    if FFlagSideSheetOpenPeoplePage then
        v1 = {u21}
        React.useEffect(
            function() -- Line: 483; upvalues: u21 (val), closePeoplePageOpenedWithSideSheet (upval)
                if not u21 then
                    return nil
                end

                return function() -- Line: 487; upvalues: closePeoplePageOpenedWithSideSheet (upval)
                    closePeoplePageOpenedWithSideSheet()
                end
            end,
            v1
        )
    end

    if FFlagKeepSideSheetOpenBesideMenu then
        React.useEffect(
            function() -- Line: 494; upvalues: InExperienceSideSheet (upval)
                return require(InExperienceSideSheet.Utils.publishClaimedWindowArea)()
            end,
            {}
        )

        v1 = {u21}
        React.useEffect(
            function() -- Line: 500; upvalues: u21 (val), registerInGameMenuPeoplePageActions (upval)
                if not u21 then
                    return nil
                end

                return function() -- Line: 504; upvalues: registerInGameMenuPeoplePageActions (upval)
                    registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
                    registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
                end
            end,
            v1
        )

        v1 = {u54, u21, u66}
        React.useEffect(
            function()
                -- Line: 512
                -- upvalues: u21 (val), u66 (val), u54 (val), GetSideSheetConfigStore (upval), toggleSideSheet (upval)
                -- upvalues: SidesheetAnalytics (upval), AnalyticsConstants (upval)
                if u21 and u66 and not u54 then
                    GetSideSheetConfigStore(false).setWindowShownBesideSideSheet(nil)
                    toggleSideSheet(false)
                    SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.NoRoom)
                end
            end,
            v1
        )
    end

    if not v6 then
        return nil
    end

    local v18 = if not isPioneerLaunch() then
        React.createElement(
            ExperienceDetailsRow,
            {layoutOrder = u208.ExperienceDetails}
        )
    else
        React.createElement(
            UserProfileRow,
            {layoutOrder = u208.ExperienceDetails}
        )
    local v19 = FFlagSideSheetUnifiedMenuOrder
    v1 = {}
    v1.Padding = if not FFlagSideSheetFullWidthScrollView then
        nil
    else
        React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v3.Padding.XLarge),
                PaddingRight = UDim.new(0, v3.Padding.XLarge),
            }
        )
    v1.TraversalButton = if not FFlagMoveTraversalButtonToSideSheet or not a1.TraversalButton then
        nil
    else
        React.createElement(
            a1.TraversalButton,
            {layoutOrder = u208.TraversalButton}
        )
    v1.TraversalDivider = if not FFlagMoveTraversalButtonToSideSheet or not a1.TraversalButton then
        nil
    else
        React.createElement(
            View,
            {
                testId = "side-sheet-traversal-divider",
                Size = UDim2.new(1, 0, 0, v3.Stroke.Standard),
                LayoutOrder = u208.TraversalDivider,
            },
            {
                DividerBleed = React.createElement(
                    View,
                    {
                        testId = "side-sheet-traversal-divider-bleed",
                        Position = UDim2.fromOffset(-v3.Padding.XLarge, 0),
                        Size = UDim2.new(1, v3.Padding.XLarge * 2, 1, 0),
                    },
                    {Divider = React.createElement(Divider)}
                ),
            }
        )
    v1.HeaderRow = v18
    v1.HeaderDivider = if not v12 then
        React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = u208.HeaderDivider},
            {Divider = React.createElement(Divider)}
        )
    else
        nil
    v1.TopWidgets = if not u179 then
        nil
    else
        React.createElement(
            SideSheetWidgetList,
            {
                integrationsGetter = getScrollableContentTopWidgetIntegrations,
                layoutOrder = u208.TopWidgets,
                placement = Chrome.Enums.SideSheetPlacement.ScrollableContentTop,
                firstIntegrationToFocusCallback = if not v12 then nil else v15,
            }
        )
    local createElement_9 = React.createElement
    local v20 = {layoutOrder = u208.PrimaryList, integrationsGetter = getAboveFoldIntegrations}
    v20.firstIntegrationToFocusCallback = if v12 then nil else if v19 then nil else v15
    v20.allowRightFocusEscape = v9
    v1.AboveFoldList = createElement_9(VerticalList, v20)
    v1.FoldDivider = if not v19 then
        React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-y-xxlarge", LayoutOrder = u208.ListDivider},
            {Divider = React.createElement(Divider)}
        )
    else
        nil
    local createElement_11 = React.createElement
    v20 = {layoutOrder = u208.SecondaryList, integrationsGetter = getBelowFoldIntegrations}
    v20.firstIntegrationToFocusCallback = if not v19 then nil else if v12 then nil else v15
    v20.allowRightFocusEscape = v9
    v1.BelowFoldList = createElement_11(VerticalList, v20)
    v1.BottomWidgets = if not u179 then
        nil
    else
        React.createElement(
            SideSheetWidgetList,
            {
                integrationsGetter = getScrollableContentBottomWidgetIntegrations,
                layoutOrder = u208.BottomWidgets,
                placement = Chrome.Enums.SideSheetPlacement.ScrollableContentBottom,
            }
        )
    local v21 = React.createElement(
        View,
        {tag = "col size-full"},
        {
            ScrollableContent = React.createElement(
                ScrollView,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["fill size-full-0"] = true,
                        ["padding-x-xlarge"] = not FFlagSideSheetFullWidthScrollView,
                    },
                    scroll = {
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromScale(0, 0),
                    },
                    layout = {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    },
                    selection = {Selectable = false},
                    scrollingFrameRef = if not FFlagUseAnimateScrollViewToSelectionHelper then nil else v17,
                },
                v1
            ),
            Footer = React.createElement(
                Footer,
                {layoutOrder = 2}
            ),
        }
    )

    if FFlagEnableWhatsNew then
        v21 = React.createElement(
            WhatsNewAnchor,
            {anchorId = "sideSheet", tag = "size-full"},
            {SideSheetPanel = v21}
        )
    end

    local createElement_16 = React.createElement
    local v22 = {
        displayOrder = Constants.SideSheetDisplayOrder,
        menuWidth = u3,
        leftOffset = left_2,
        topOffset = top,
        bottomOffset = bottom,
        backgroundStyle = v4,
        onDrawerClosedAnalytics = v13,
    }
    v22.allowOutsideInteraction = if FFlagSideSheetOpenPeoplePage then
        v8
    else
        if not FFlagKeepSideSheetOpenBesideMenu then nil else v8
    v22.scrimIsModal = if FFlagSideSheetOpenPeoplePage then
        not v8
    else
        if not FFlagKeepSideSheetOpenBesideMenu then true else not v8

    return createElement_16(
        DrawerContainer,
        v22,
        {
            FoundationStyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = v2}
            ),
            React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                    frameProps = if not v9 then nil else {SelectionBehaviorRight = Enum.SelectionBehavior.Escape},
                },
                {Content = v21}
            ),
        }
    )
end

function v1.createSideSheet(a1, a2, a3)
    -- Line: 689
    -- upvalues: u293 (ref), CoreGui (val), wrapWithProviders (val), React (val), SideSheetContent (val)
    -- upvalues: ReactRoblox (val)
    -- types: a2: table
    if not u293 then
        local Folder = Instance.new("Folder")
        Folder.Name = "InExperienceSideSheet"
        Folder.Parent = CoreGui
        local v1 = wrapWithProviders(
            {SideSheetContent = React.createElement(SideSheetContent, a2)},
            a1,
            a3
        )
        u293 = ReactRoblox.createRoot(Folder)

        u293:render(v1)
    end

    return u293
end

return v1
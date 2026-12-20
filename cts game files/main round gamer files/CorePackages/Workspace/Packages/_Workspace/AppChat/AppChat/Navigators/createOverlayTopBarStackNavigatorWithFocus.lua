-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.createOverlayTopBarStackNavigatorWithFocus
-- Decompile time: 8.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FocusNavigableSurfaceIdentifierEnum = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceIdentifierEnum
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local EnumScreens = require(AppChat.EnumScreens)
local SystemMenuTopBar = require(AppChat.Components.TopBar.SystemMenuTopBar)
local configureTopBarWithNavigationOptions = require(AppChat.configureTopBarWithNavigationOptions)
local isolatedAutoFocusNavigation = require(AppChat.Navigators.isolatedAutoFocusNavigation)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local FFlagFixPaginatedChatMembersCutoff = require(AppChat.Flags.FFlagFixPaginatedChatMembersCutoff)

local function getActiveRouteName(a1) -- Line: 25
    local state = a1 and a1.state

    if state and state.routes and state.index then
        local v1

        while state do
            if not state.routes or not state.index then
                break
            end

            v1 = state.routes[state.index]

            if not v1 then
                break
            end

            if v1.routes and v1.index then
                state = v1
                continue
            end

            return v1.routeName
        end

        return nil
    end

    return nil
end

local function wrapInOverlay(a1)
    -- Line: 52
    -- upvalues: Responsive (val), FFlagAppChatPerfTracking (val), AppChatPerfTracker (val), getActiveRouteName (val)
    -- upvalues: EnumScreens (val), React (val), SystemMenuTopBar (val), configureTopBarWithNavigationOptions (val)
    -- upvalues: Foundation (val)
    return function(a1_2)
        -- Line: 53
        -- upvalues: Responsive (upval), FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
        -- upvalues: getActiveRouteName (upval), EnumScreens (upval), React (upval), SystemMenuTopBar (upval)
        -- upvalues: configureTopBarWithNavigationOptions (upval), Foundation (upval), a1 (val)
        local v1 = UDim2.new(1, if not (Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)) then -360 else -24, 1, if not (Responsive.useBreakpointYOrSmaller(Responsive.Keys.Small)) then -72 else -24)
        local v2 = nil

        if FFlagAppChatPerfTracking then
            AppChatPerfTracker.start(AppChatPerfTracker.Events.TopBarRenderInterval)
        end

        local v3 = getActiveRouteName(a1_2.navigation)

        if v3 == EnumScreens.CreateNewChat
            or v3 == EnumScreens.EditChatMembers
            or v3 == EnumScreens.QuickStartSquadInviteFriends then
            v2 = React.createElement(
                SystemMenuTopBar,
                {screenName = v3, navigation = a1_2.navigation}
            )
        end

        if not v2 then
            v2 = configureTopBarWithNavigationOptions(a1_2.navigation)
        end

        return React.createElement(
            Foundation.View,
            {
                tag = "col position-center-center anchor-center-center radius-large clip bg-surface-0",
                Size = v1,
                sizeConstraint = {MaxSize = Vector2.new(1000, 800), MinSize = Vector2.new(0, 0)},
            },
            {topBar = v2, overlayContent = React.createElement(a1, a1_2)}
        )
    end
end

return function(a1)
    -- Line: 98
    -- upvalues: RoactNavigation (val), FFlagFixPaginatedChatMembersCutoff (val), React (val)
    -- upvalues: isolatedAutoFocusNavigation (val), Responsive (val), FFlagAppChatPerfTracking (val)
    -- upvalues: AppChatPerfTracker (val), getActiveRouteName (val), EnumScreens (val), SystemMenuTopBar (val)
    -- upvalues: configureTopBarWithNavigationOptions (val), Foundation (val), FocusNavigableSurfaceIdentifierEnum (val)
    local u14 = RoactNavigation.createRobloxStackNavigator(
        a1,
        {
            defaultNavigationOptions = {
                isDialog = true,
                absorbInputSelectable = if not FFlagFixPaginatedChatMembersCutoff then nil else false,
            },
        }
    )
    local v1 = React.PureComponent:extend("OverlayNavigatorConnector")
    v1.router = u14.router
    local u26 = isolatedAutoFocusNavigation(
        function(a1)
            -- Line: 53
            -- upvalues: Responsive (upval), FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
            -- upvalues: getActiveRouteName (upval), EnumScreens (upval), React (upval), SystemMenuTopBar (upval)
            -- upvalues: configureTopBarWithNavigationOptions (upval), Foundation (upval), u14 (val)
            local v1 = UDim2.new(1, if not (Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)) then -360 else -24, 1, if not (Responsive.useBreakpointYOrSmaller(Responsive.Keys.Small)) then -72 else -24)
            local v2 = nil

            if FFlagAppChatPerfTracking then
                AppChatPerfTracker.start(AppChatPerfTracker.Events.TopBarRenderInterval)
            end

            local v3 = getActiveRouteName(a1.navigation)

            if v3 == EnumScreens.CreateNewChat
                or v3 == EnumScreens.EditChatMembers
                or v3 == EnumScreens.QuickStartSquadInviteFriends then
                v2 = React.createElement(
                    SystemMenuTopBar,
                    {screenName = v3, navigation = a1.navigation}
                )
            end

            if not v2 then
                v2 = configureTopBarWithNavigationOptions(a1.navigation)
            end

            return React.createElement(
                Foundation.View,
                {
                    tag = "col position-center-center anchor-center-center radius-large clip bg-surface-0",
                    Size = v1,
                    sizeConstraint = {MaxSize = Vector2.new(1000, 800), MinSize = Vector2.new(0, 0)},
                },
                {topBar = v2, overlayContent = React.createElement(u14, a1)}
            )
        end,
        FocusNavigableSurfaceIdentifierEnum.PopUp
    )

    function v1.render(a1) -- Line: 112; upvalues: React (upval), u26 (val)
        return React.createElement(u26, a1.props)
    end

    return v1
end
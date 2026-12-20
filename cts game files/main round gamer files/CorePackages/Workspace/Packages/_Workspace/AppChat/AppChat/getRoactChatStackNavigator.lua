-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.getRoactChatStackNavigator
-- Decompile time: 19.42 ms

local getActiveChildNavigationOptions, getActiveChildParams
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local IXPService = game:GetService("IXPService")
local BackHandlerContext = require(AppChat.Contexts.BackHandlerContext)
local EnumScreens = require(AppChat.EnumScreens)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local RoactNavigation = require(Parent.RoactNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local SharedFlags = require(Parent.SharedFlags)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FFlagAppChatFixRootChatBackNavigation = SharedFlags.FFlagAppChatFixRootChatBackNavigation
local u46 = game:DefineFastFlag("AppChatFixRootChatBackNavigationIxpEnabled", false)
local u52 = game:DefineFastString("AppChatFixRootChatBackNavigationIxpLayer", "Party.LandingPage")
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local FFlagSignalsNavDeferProjection = SharedFlags.FFlagSignalsNavDeferProjection
local getIsChatVisibleNow = if not FFlagSignalsNavDeferProjection then
    nil
else
    require(AppChat.Utils.getIsChatVisibleNow).getIsChatVisibleNow
local FFlagAppChatFoundationHeaderBar = require(AppChat.Flags.FFlagAppChatFoundationHeaderBar)

require(AppChat.types)

function getActiveChildParams(a1) -- Line: 34; upvalues: getActiveChildParams (val)
    local index = a1.index
    local routes = a1.routes and a1.routes[index]

    if routes then
        return getActiveChildParams(routes)
    end

    return a1.params
end

function getActiveChildNavigationOptions(a1)
    -- Line: 44
    -- upvalues: getActiveChildNavigationOptions (val), RoactNavigation (val)
    local state = a1.state
    local index = state.index
    local routes = state.routes and state.routes[index]

    if routes and routes.routes then
        return getActiveChildNavigationOptions((a1.getChildNavigation(routes.key)))
    end

    return RoactNavigation.getActiveChildNavigationOptions(a1)
end

local function getActiveConversationId(a1) -- Line: 57
    if not a1 then
        return nil
    end

    if a1.conversation then
        return a1.conversation.id
    end

    return a1.conversationId
end

local function RoactChatStackNavigatorWithFocusNavigation(a1)
    -- Line: 70
    -- upvalues: React (val), InputHandlers (val), ReactFocusNavigation (val), FocusNavigationEventNameEnum (val)
    -- upvalues: Roact (val), FFlagAppChatFoundationHeaderBar (val)
    return Roact.createFragment({
        FocusNavigationContainer = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                ref = ReactFocusNavigation.useEventHandler(
                    FocusNavigationEventNameEnum.NavigateBack,
                    (React.useCallback(
                        InputHandlers.onRelease(function(a1_2) -- Line: 72; upvalues: a1 (val)
                            if a1.shouldSuppressNavigateBack(a1_2) then
                                a1_2:cancel()
                                return
                            end

                            if a1.onNavigateBack() then
                                a1_2:cancel()
                            end
                        end),
                        {a1.onNavigateBack, a1.shouldSuppressNavigateBack}
                    ))
                ),
            },
            {
                navigator = Roact.createElement(
                    a1.navigator,
                    {
                        navigation = a1.navigation,
                        screenProps = if not FFlagAppChatFoundationHeaderBar then nil else a1.screenProps,
                    }
                ),
            }
        ),
    })
end

local function RoactChatStackNavigatorWithBackHandler(a1)
    -- Line: 104
    -- upvalues: Roact (val), BackHandlerContext (val), RoactChatStackNavigatorWithFocusNavigation (val)
    -- upvalues: FFlagAppChatFoundationHeaderBar (val)
    return Roact.createElement(
        BackHandlerContext.Provider,
        {value = a1.registerBackHandler},
        {
            FocusNavigation = Roact.createElement(
                RoactChatStackNavigatorWithFocusNavigation,
                {
                    navigation = a1.navigation,
                    screenProps = if not FFlagAppChatFoundationHeaderBar then nil else a1.screenProps,
                    navigator = a1.navigator,
                    onNavigateBack = a1.onNavigateBack,
                    shouldSuppressNavigateBack = a1.shouldSuppressNavigateBack,
                }
            ),
        }
    )
end

return function(a1, a2, a3, a4)
    -- Line: 118
    -- upvalues: Roact (val), getActiveChildNavigationOptions (val), RoactNavigation (val), u46 (val), IXPService (val)
    -- upvalues: u52 (val), EnumScreens (val), FFlagAppChatFixRootChatBackNavigation (val), getActiveChildParams (val)
    -- upvalues: FFlagSignalsNavDeferProjection (val), getIsChatVisibleNow (val), GetTopBarStore (val)
    -- upvalues: RoactChatStackNavigatorWithBackHandler (val), FFlagAppChatFoundationHeaderBar (val)
    local v1 = Roact.PureComponent:extend("RoactChatStackNavigator")
    v1.defaultProps = {
        notificationCount = 0,
        setActiveConversationId = function() -- Line: 129
        end,
        setBackButtonEnabled = function() -- Line: 130
        end,
        setTabBarVisible = function() -- Line: 131
        end,
    }

    function v1.init(a1)
        -- Line: 135
        -- upvalues: getActiveChildNavigationOptions (upval), RoactNavigation (upval), a2 (val), u46 (upval)
        -- upvalues: IXPService (upval), u52 (upval), EnumScreens (upval), FFlagAppChatFixRootChatBackNavigation (upval)
        -- upvalues: a4 (val)
        a1.backButtonConnection = nil
        a1.backHandler = nil
        a1.suppressNextButtonBRelease = false

        function a1.registerBackHandler(a1_2) -- Line: 139; upvalues: a1 (val)
            a1.backHandler = a1_2
            return function() -- Line: 142; upvalues: a1 (upval), a1_2 (val)
                if a1.backHandler == a1_2 then
                    a1.backHandler = nil
                end
            end
        end

        function a1.shouldSuppressNavigateBack(a1_2) -- Line: 149; upvalues: a1 (val)
            if not a1.suppressNextButtonBRelease then
                return false
            end

            a1.suppressNextButtonBRelease = false
            local v1 = false

            if a1_2.eventData ~= nil then
                v1 = a1_2.eventData.KeyCode == Enum.KeyCode.ButtonB
            end

            return v1
        end

        function a1.onBackButtonPressed()
            -- Line: 159
            -- upvalues: a1 (val), getActiveChildNavigationOptions (upval), RoactNavigation (upval), a2 (upval)
            -- upvalues: u46 (upval), IXPService (upval), u52 (upval), EnumScreens (upval)
            -- upvalues: FFlagAppChatFixRootChatBackNavigation (upval), a4 (upval)
            local v1

            if a1.backHandler then
                a1.backHandler()
                return true
            end

            local navigation = a1.props.navigation
            local state = navigation.state
            local index = state.index
            local routes = state.routes and state.routes[index]

            if not routes or not routes.routes then
                v1 = RoactNavigation.getActiveChildNavigationOptions(navigation)
            else
                local v2 = navigation.getChildNavigation(routes.key)
                v1 = getActiveChildNavigationOptions(v2)
            end

            if a2 and v1.isRoot then
                if u46 then
                    IXPService:LogFlagLinkedUserLayerExposure(u52)
                end

                a1.props.navigation.navigate(EnumScreens.EmptyConversation)
                a2()

                if not FFlagAppChatFixRootChatBackNavigation and a4 and a1.props.chatIsVisible then
                    a4.showExitDialog()
                end

                return false
            end

            a1.props.navigation.pop()

            return true
        end

        function a1.onDirectBackButtonPressed() -- Line: 187; upvalues: a1 (val)
            a1.suppressNextButtonBRelease = a1.backHandler ~= nil
            return a1.onBackButtonPressed()
        end
    end

    function v1.willUpdate(a1, a2)
        -- Line: 194
        -- upvalues: getActiveChildParams (upval), FFlagSignalsNavDeferProjection (upval), getIsChatVisibleNow (upval)
        -- upvalues: getActiveChildNavigationOptions (upval), RoactNavigation (upval), GetTopBarStore (upval)
        local v1
        local state = a1.props.navigation.state
        local index = state.index
        local routes = state.routes and state.routes[index]
        local params = if not routes then state.params else getActiveChildParams(routes)
        local state_2 = a2.navigation.state
        local index_2 = state_2.index
        local routes_2 = state_2.routes and state_2.routes[index_2]
        local params_2 = if not routes_2 then state_2.params else getActiveChildParams(routes_2)
        local id = if not params then
            nil
        else
            if not params.conversation then
                params.conversationId
            else
                params.conversation.id
        local id_2 = if not params_2 then
            nil
        else
            if not params_2.conversation then
                params_2.conversationId
            else
                params_2.conversation.id

        if id ~= id_2 then
            a1.props.setActiveConversationId(id_2)
        end

        local chatIsVisible = if not FFlagSignalsNavDeferProjection then
            a2.chatIsVisible
        else
            getIsChatVisibleNow()

        if not chatIsVisible then
            return
        end

        local state_3 = a2.navigation.state
        local v2 = state_3.routes[state_3.index]
        local navigation = a2.navigation
        local state_4 = navigation.state
        local index_3 = state_4.index
        local routes_3 = state_4.routes and state_4.routes[index_3]

        if not routes_3 or not routes_3.routes then
            v1 = RoactNavigation.getActiveChildNavigationOptions(navigation)
        else
            local v3 = navigation.getChildNavigation(routes_3.key)
            v1 = getActiveChildNavigationOptions(v3)
        end

        local v4 = GetTopBarStore(false).getScreenTopBar(v2.routeName)()

        if v4.backButtonEnabled ~= nil then
            a1.props.setBackButtonEnabled(v4.backButtonEnabled)
        end

        if v1 and v1.tabBarVisible ~= nil then
            a1.props.setTabBarVisible(v1.tabBarVisible)
        end
    end

    function v1.didMount(a1) -- Line: 226; upvalues: a3 (val), a2 (val), EnumScreens (upval)
        if a3 and a2 then
            a1.backButtonConnection = a3:connect(a1.onDirectBackButtonPressed)
        end

        local parameters = a1.props.parameters
        local conversationId = parameters and parameters.conversationId

        if conversationId then
            a1.props.navigation.navigate(
                EnumScreens.ChatConversation,
                {conversationId = conversationId}
            )
        end
    end

    function v1.willUnmount(a1) -- Line: 239
        a1.props.setActiveConversationId(nil)

        a1.backHandler = nil
        a1.suppressNextButtonBRelease = false

        if a1.backButtonConnection then
            a1.backButtonConnection:disconnect()
        end
    end

    function v1.render(a1_2)
        -- Line: 249
        -- upvalues: Roact (upval), RoactChatStackNavigatorWithBackHandler (upval)
        -- upvalues: FFlagAppChatFoundationHeaderBar (upval), a1 (val)
        return Roact.createElement(
            RoactChatStackNavigatorWithBackHandler,
            {
                navigation = a1_2.props.navigation,
                screenProps = if not FFlagAppChatFoundationHeaderBar then nil else a1_2.props.screenProps,
                navigator = a1,
                onNavigateBack = a1_2.onBackButtonPressed,
                registerBackHandler = a1_2.registerBackHandler,
                shouldSuppressNavigateBack = a1_2.shouldSuppressNavigateBack,
            }
        )
    end

    v1.router = a1.router

    return v1
end
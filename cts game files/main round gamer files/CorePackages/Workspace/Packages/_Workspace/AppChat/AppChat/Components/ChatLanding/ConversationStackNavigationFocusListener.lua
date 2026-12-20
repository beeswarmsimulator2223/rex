-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationStackNavigationFocusListener
-- Decompile time: 8.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
local EnumScreens = require(AppChat.EnumScreens)
local Parent = AppChat.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local RoactUtils = require(Parent.RoactUtils)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local mutedError = require(Parent.Loggers).mutedError
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local getFirstFocusableDescendant = FocusNavigationUtils.getFirstFocusableDescendant
local flushPendingActivationOnFocus = FocusNavigationUtils.flushPendingActivationOnFocus
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatDebounceConversationFocusActivation = require(AppChat.Flags.FFlagAppChatDebounceConversationFocusActivation)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local useCurrentSquadParentChannelId = (require(Parent.SquadsCore.Hooks)).useCurrentSquadParentChannelId
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local u62 = {}
u62[Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.SquadJoin
u62[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u62[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 42
    -- upvalues: useDispatch (val), React (val), ReactFocusNavigation (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadParentChannelId (val), FFlagAppChatConsoleFocusFixes (val)
    -- upvalues: getFirstFocusableDescendant (val), EnumScreens (val), leaveSquad (val), SquadPromptType (val)
    -- upvalues: FFlagAppChatDebounceConversationFocusActivation (val), flushPendingActivationOnFocus (val)
    -- upvalues: mutedError (val), FocusNavigationEventNameEnum (val), InputHandlers (val), u62 (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u7 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local u11 = React.useContext(SquadExternalContractContext)
    local u13 = useCurrentSquadParentChannelId()
    local useCallback = React.useCallback
    local v1 = {
        a1.navigation,
        a1.leftContainerRef,
        a1.rightContainerRef,
        a1.conversationTopBarRef,
        a1.conversationPanelRef,
        u7,
    }
    local u24 = useCallback(
        function(a1_2)
            -- Line: 48
            -- upvalues: a1 (val), u7 (val), FFlagAppChatConsoleFocusFixes (upval), getFirstFocusableDescendant (upval)
            local ConversationStackNavigator = a1.navigation.getChildNavigation("ConversationStackNavigator")

            if u7 and ConversationStackNavigator and ConversationStackNavigator.state.index == 1 then
                local v1 = u7.focusedGuiObject:getValue()

                if v1 ~= nil and v1:IsDescendantOf(a1.rightContainerRef.current) then
                    if FFlagAppChatConsoleFocusFixes
                        and a1.conversationPanelRef.current
                        and v1:IsDescendantOf(a1.conversationPanelRef.current)
                        and a1.conversationTopBarRef.current then
                        local v2 = getFirstFocusableDescendant(a1.conversationTopBarRef.current)

                        if v2 then
                            u7:focusGuiObject(v2, true)
                            a1_2:cancel()

                            return
                        end
                    end

                    u7:focusGuiObject(a1.leftContainerRef.current, true)
                    a1_2:cancel()
                end
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {u13, u2, a1.navigation, u11.setSquadPrompt, u11.squadLocation}
    local u34 = useCallback_2(
        function(a1_2)
            -- Line: 82
            -- upvalues: u13 (val), a1 (val), EnumScreens (upval), u2 (val), leaveSquad (upval), SquadPromptType (upval)
            -- upvalues: u11 (val), FFlagAppChatDebounceConversationFocusActivation (upval)
            -- upvalues: flushPendingActivationOnFocus (upval), mutedError (upval)
            local function joinConversationSquad(a1_2)
                -- Line: 83
                -- upvalues: u13 (upval), a1 (upval), EnumScreens (upval), u2 (upval), leaveSquad (upval)
                -- upvalues: SquadPromptType (upval), u11 (upval)
                -- types: a1_2: string
                if u13 ~= nil and u13 ~= a1_2 then
                    u2(
                        leaveSquad(
                            SquadPromptType.JoinAnotherSquad,
                            u11.setSquadPrompt,
                            function() -- Line: 87; upvalues: a1 (upval), EnumScreens (upval), a1_2 (val)
                                a1.navigation.navigate(
                                    EnumScreens.SquadLobby,
                                    {conversationId = a1_2}
                                )
                            end,
                            u11.squadLocation,
                            true
                        )
                    )
                    return
                end

                a1.navigation.navigate(
                    EnumScreens.SquadLobby,
                    {conversationId = a1_2}
                )
            end

            local ConversationStackNavigator = a1.navigation.getChildNavigation("ConversationStackNavigator")

            if ConversationStackNavigator and ConversationStackNavigator.state.index == 1 then
                local v1

                if FFlagAppChatDebounceConversationFocusActivation then
                    v1 = flushPendingActivationOnFocus()

                    if v1 ~= nil then
                        joinConversationSquad(v1)
                        a1_2:cancel()

                        return
                    end
                end

                v1 = ConversationStackNavigator.state.routes[1]

                if v1.routeName == EnumScreens.ChatConversation and v1.params then
                    local conversationId = v1.params.conversationId

                    if not conversationId then
                        mutedError("ConversationStackNavigationFocusListener: Missing conversationId for ChatConversation.")
                        return
                    end

                    joinConversationSquad(conversationId)
                    a1_2:cancel()

                    return
                end

                mutedError("ConversationStackNavigationFocusListener: Found" .. (tostring(v1.routeName)) .. " at root.")
            end
        end,
        v2
    )
    local v3 = {u24, u34}
    v3 = ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 129
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u24 (val), u34 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(u24)}
                v1[FocusNavigationEventNameEnum.SquadJoin] = {handler = InputHandlers.onRelease(u34)}

                return v1
            end,
            v3
        ),
        (ReactFocusNavigation.useEventMap(u62))
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ref = v3},
        a1.children
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.CreateUnfilteredChatPartialModalScreen
-- Decompile time: 3.42 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local EnumScreens = require(AppChat.EnumScreens)
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local CreateUnfilteredChatPartialModalContainer = require(script.Parent.CreateUnfilteredChatPartialModalContainer)
local Logger = require(script.Parent.Logger)
local u31 = {}

return function(a1)
    -- Line: 19
    -- upvalues: Cryo (val), u31 (val), useEffectOnMount (val), Logger (val), useCallback (val), EnumScreens (val)
    -- upvalues: React (val), CreateUnfilteredChatPartialModalContainer (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u31, a1)
    local navigation = u6.navigation

    assert(type(navigation) ~= "nil", "CreateUnfilteredChatPartialModalScreen should be wrapped with React Navigation")

    local getParam = navigation
        and navigation.getParam and navigation.getParam("conversationId", nil)
    useEffectOnMount(function() -- Line: 25; upvalues: Logger (upval)
        Logger:info("LearnMorePartialModalScreen mounted")
    end)

    local v1 = {navigation}
    local v2 = useCallback(
        function() -- Line: 29; upvalues: navigation (val)
            navigation.goBack()
        end,
        v1
    )
    local v3 = {navigation}
    local v4 = useCallback(
        function(a1) -- Line: 33; upvalues: navigation (val), EnumScreens (upval)
            navigation.navigate(
                EnumScreens.ChatConversation,
                {conversationId = a1}
            )
        end,
        v3
    )
    local v5 = {navigation}
    v1 = useCallback(
        function(a1) -- Line: 37; upvalues: u6 (val), EnumScreens (upval)
            u6.navigation.navigate(
                EnumScreens.RoactChatToast,
                {toastProps = {toastContent = {toastTitle = a1}}}
            )
        end,
        v5
    )

    if getParam ~= nil then
        return React.createElement(
            CreateUnfilteredChatPartialModalContainer,
            {
                conversationId = getParam,
                onDismissed = v2,
                navigateToConversation = v4,
                navigateToToast = v1,
            }
        )
    end

    Logger:warning("ConversationId is required to open CreateUnfilteredChatPartialModalScreen")

    return nil
end
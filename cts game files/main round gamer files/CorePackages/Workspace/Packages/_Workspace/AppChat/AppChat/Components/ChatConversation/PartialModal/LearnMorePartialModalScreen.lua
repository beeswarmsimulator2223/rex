-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.LearnMorePartialModalScreen
-- Decompile time: 5.88 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local LearnMorePartialModalContainer = require(script.Parent.LearnMorePartialModalContainer)
local Logger = require(script.Parent.Logger)
local u28 = {}

return function(a1)
    -- Line: 18
    -- upvalues: Cryo (val), u28 (val), useEffectOnMount (val), Logger (val), useCallback (val), React (val)
    -- upvalues: LearnMorePartialModalContainer (val)
    -- types: a1: table
    local navigation = Cryo.Dictionary.union(u28, a1).navigation
    assert(type(navigation) ~= "nil", "LearnMorePartialModalScreen should be wrapped with React Navigation")

    local getParam = navigation
        and navigation.getParam and navigation.getParam("conversationId", nil)
    useEffectOnMount(function() -- Line: 24; upvalues: Logger (upval)
        Logger:info("LearnMorePartialModalScreen mounted")
    end)

    return React.createElement(
        LearnMorePartialModalContainer,
        {
            conversationId = getParam,
            onDismissed = useCallback(
                function() -- Line: 28; upvalues: navigation (val)
                    navigation.goBack()
                end,
                {navigation}
            ),
        }
    )
end
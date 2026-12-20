-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ParentContainer.ParentContainerContext
-- Decompile time: 1.80 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local SocialCommon = require(Parent.SocialCommon)

require(AppChat.App.InExperienceAppChatModal)

return React.createContext({
    getParentContainer = function() -- Line: 26
        return nil
    end,
    visibilitySignal = Instance.new("BindableEvent"),
    getRequestedRoute = function() -- Line: 30
        return nil
    end,
    requestedRouteSignal = Instance.new("BindableEvent"),
    clearRequestedRoute = function() -- Line: 34
    end,
    getShouldSetAppChatVisible = function() -- Line: 35
        return false
    end,
    entryPoint = SocialCommon.Enums.ChatEntryPointNames.Unknown,
    showParentContainer = function() -- Line: 39
    end,
    hideParentContainer = function() -- Line: 40
    end,
    updateCurrentSquadId = function() -- Line: 41
    end,
    openFriendsChatConversation = function(a1) -- Line: 42; upvalues: Promise (val); types: a1: string
        return Promise.resolve(false)
    end,
})
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ParentContainer.ParentContainerProvider
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local ParentContainerContext = require(script.Parent.ParentContainerContext)

return function(a1) -- Line: 11; upvalues: React (val), ParentContainerContext (val)
    return React.createElement(
        ParentContainerContext.Provider,
        {
            value = {
                getParentContainer = a1.getParentContainer,
                visibilitySignal = a1.visibilitySignal,
                getRequestedRoute = a1.getRequestedRoute,
                requestedRouteSignal = a1.requestedRouteSignal,
                clearRequestedRoute = a1.clearRequestedRoute,
                getShouldSetAppChatVisible = a1.getShouldSetAppChatVisible,
                entryPoint = a1.entryPoint,
                hideParentContainer = a1.hideParentContainer,
                showParentContainer = a1.showParentContainer,
                updateCurrentSquadId = a1.updateCurrentSquadId,
                openFriendsChatConversation = a1.openFriendsChatConversation,
            },
        },
        a1.children
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ExternalNavigationHandler.Container
-- Decompile time: 1.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local ExternalNavigationHandler = require(script.Parent.ExternalNavigationHandler)
local GetExternalNavigationRequestStore = require(AppChat.Stores.GetExternalNavigationRequestStore)

return (React.memo(function(a1)
    -- Line: 10
    -- upvalues: GetExternalNavigationRequestStore (val), useSignalState (val), React (val)
    -- upvalues: ExternalNavigationHandler (val), Cryo (val)
    local v1 = GetExternalNavigationRequestStore(false)
    return React.createElement(
        ExternalNavigationHandler,
        Cryo.Dictionary.join(
            a1,
            useSignalState(v1.getRequest),
            {completeExternalNavigation = v1.completeExternalNavigation}
        )
    )
end))
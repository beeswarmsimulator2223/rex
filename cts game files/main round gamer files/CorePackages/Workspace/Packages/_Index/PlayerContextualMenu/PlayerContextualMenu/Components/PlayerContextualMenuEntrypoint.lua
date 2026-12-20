-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.PlayerContextualMenuEntrypoint
-- Decompile time: 1.64 ms

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local React = require(Parent.React)
local HttpRequestContext = require(script.Parent.HttpRequest.HttpRequestContext)
local DefaultHttpRequestInstance = require(script.Parent.HttpRequest.DefaultHttpRequestInstance)
local PlayerContextualMenuContainer = require(PlayerContextualMenu.Components.PlayerContextualMenuContainer)

return function(a1)
    -- Line: 17
    -- upvalues: React (val), HttpRequestContext (val), DefaultHttpRequestInstance (val)
    -- upvalues: PlayerContextualMenuContainer (val)
    local createElement = React.createElement
    local Provider = HttpRequestContext.Provider
    local v1 = {}
    local httpRequest = a1.httpRequest or DefaultHttpRequestInstance
    v1.value = httpRequest

    return createElement(
        Provider,
        v1,
        {app = React.createElement(PlayerContextualMenuContainer, a1)}
    )
end
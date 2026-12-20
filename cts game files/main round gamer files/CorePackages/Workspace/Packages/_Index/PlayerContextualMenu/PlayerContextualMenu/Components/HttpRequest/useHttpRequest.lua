-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.HttpRequest.useHttpRequest
-- Decompile time: 0.36 ms

local Parent = (script:FindFirstAncestor("PlayerContextualMenu")).Parent
local React = require(Parent.React)
local HttpRequestContext = require(script.Parent.HttpRequestContext)

return function() -- Line: 7; upvalues: React (val), HttpRequestContext (val)
    return React.useContext(HttpRequestContext)
end
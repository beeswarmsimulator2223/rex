-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.DesignTokens.useDesignTokens
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("Style").Parent
local ArgCheck = require(Parent.ArgCheck)
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local DesignTokenContext = require(script.Parent.DesignTokenContext)

return function(a1)
    -- Line: 11
    -- upvalues: React (val), DesignTokenContext (val), Dash (val), ArgCheck (val)
    -- types: a1: function?
    local v1 = React.useContext(DesignTokenContext)
    local identity = a1 or Dash.identity

    ArgCheck.assert(v1, "Design Tokens not found, ensure AppStyleProvider has been configured correctly.")

    return identity(v1)
end
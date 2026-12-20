-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.TestUtils.MockProviders
-- Decompile time: 1.40 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local ContextProviders = require(AvatarWorkshop.Internal.ContextProviders)

return function(a1) -- Line: 17; upvalues: React (val), ContextProviders (val); types: a1: table
    return React.createElement(
        ContextProviders,
        {theme = "Dark"},
        a1.children
    )
end
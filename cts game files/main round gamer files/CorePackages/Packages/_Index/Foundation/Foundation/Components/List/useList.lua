-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.List.useList
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local ListContext = require(script.Parent.ListContext)

return function() -- Line: 8; upvalues: React (val), ListContext (val)
    return React.useContext(ListContext)
end
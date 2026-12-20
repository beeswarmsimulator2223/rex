-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInputGroup.useInputGroup
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local InputGroupContext = require(script.Parent.InputGroupContext)

return function() -- Line: 9; upvalues: React (val), InputGroupContext (val)
    return React.useContext(InputGroupContext)
end
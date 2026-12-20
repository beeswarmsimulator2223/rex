-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInputGroup.InputGroupContext
-- Decompile time: 0.36 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.InputPlacement)
require(Foundation.Enums.InputSize)

return (React.createContext({}))
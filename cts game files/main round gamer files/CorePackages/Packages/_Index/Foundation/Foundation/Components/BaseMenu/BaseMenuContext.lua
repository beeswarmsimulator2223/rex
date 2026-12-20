-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuContext
-- Decompile time: 0.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

return (React.createContext({depth = 1, size = (require(Foundation.Enums.InputSize)).Medium, hoverOpenPath = {}}))
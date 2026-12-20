-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioWidgets.WidgetsContext
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

require(script.Parent.Types)

local v1 = React.createContext(nil)
v1.displayName = "WidgetsContext"

return v1
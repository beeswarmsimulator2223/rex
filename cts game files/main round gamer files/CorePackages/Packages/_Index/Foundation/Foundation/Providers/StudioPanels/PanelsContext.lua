-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioPanels.PanelsContext
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

require(script.Parent.Types)

local v1 = React.createContext(nil)
v1.displayName = "PanelsContext"

return v1
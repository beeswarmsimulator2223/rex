-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Overlay.ViewportBreakpointContext
-- Decompile time: 0.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.Breakpoint)
require(Foundation.Providers.Responsive.ResponsiveContext)

return React.createContext(nil)
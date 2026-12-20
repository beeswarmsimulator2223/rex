-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Responsive.useResponsive
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local ResponsiveContext = require(script.Parent.ResponsiveContext)

return function() -- Line: 9; upvalues: React (val), ResponsiveContext (val)
    return React.useContext(ResponsiveContext)
end
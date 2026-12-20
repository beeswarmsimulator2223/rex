-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Responsive.useResponsiveLayout
-- Decompile time: 1.36 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local ResponsiveLayoutContext = require(Parent_2.ResponsiveLayoutContext)
local ResponsiveLayoutConfigReader = require(Parent_2.ResponsiveLayoutConfigReader)

return function(a1, a2)
    -- Line: 19
    -- upvalues: React (val), ResponsiveLayoutContext (val), ResponsiveLayoutConfigReader (val)
    -- types: a1: string, a2: string?
    local v1 = React.useContext(ResponsiveLayoutContext)
    return ResponsiveLayoutConfigReader.getValue(
        {config = v1.config, breakpoint = v1.breakpoint, kind = a2 or v1.kind},
        a1
    )
end
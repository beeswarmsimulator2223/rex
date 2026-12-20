-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Responsive.ResponsiveLayoutProvider
-- Decompile time: 2.98 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local ResponsiveLayoutContext = require(Parent_2.ResponsiveLayoutContext)
local ResponsiveLayoutConfigReader = require(Parent_2.ResponsiveLayoutConfigReader)

return function(a1)
    -- Line: 18
    -- upvalues: React (val), ResponsiveLayoutConfigReader (val), ResponsiveLayoutContext (val)
    -- types: a1: table
    local u2 = a1.width or 1
    local config = a1.config

    if not config then
        config = {}
    end

    local u10, u11 = React.useState(function()
        -- Line: 22
        -- upvalues: ResponsiveLayoutConfigReader (upval), config (val), u2 (val)
        return ResponsiveLayoutConfigReader.findBreakpoint(config, u2)
    end)
    local v1 = {config}

    React.useLayoutEffect(
        function() -- Line: 26; upvalues: u11 (val), ResponsiveLayoutConfigReader (upval), config (val), u2 (val)
            u11(ResponsiveLayoutConfigReader.findBreakpoint(config, u2))
        end,
        v1
    )

    local useLayoutEffect_2 = React.useLayoutEffect
    v1 = {u2, u10.min, u10.max}

    useLayoutEffect_2(
        function()
            -- Line: 30
            -- upvalues: u10 (val), u2 (val), u11 (val), ResponsiveLayoutConfigReader (upval), config (val)
            if u2 < u10.min or u10.max < u2 then
                u11(ResponsiveLayoutConfigReader.findBreakpoint(config, u2))
            end
        end,
        v1
    )

    return React.createElement(
        ResponsiveLayoutContext.Provider,
        {value = {config = config, breakpoint = u10.name}},
        a1.children
    )
end
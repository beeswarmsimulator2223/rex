-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Responsive.ResponsiveProvider
-- Decompile time: 1.73 ms

local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent_2 = Foundation.Parent
local React = require(Parent_2.React)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local GridConfig = require(Foundation.Utility.Responsive.GridConfig)
local ResponsiveContext = require(Parent.ResponsiveContext)
local withDefaults = require(Foundation.Utility.withDefaults)
local u28 = {config = {breakpoint = BreakpointConfig, grid = GridConfig}}

return function(a1)
    -- Line: 26
    -- upvalues: React (val), withDefaults (val), u28 (val), ResponsiveContext (val)
    -- types: a1: table
    return React.createElement(
        ResponsiveContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 27; upvalues: withDefaults (upval), a1 (val), u28 (upval)
                    return {
                        config = withDefaults(
                            a1.config or {},
                            u28.config
                        ),
                    }
                end,
                {a1.config}
            ),
        },
        a1.children
    )
end
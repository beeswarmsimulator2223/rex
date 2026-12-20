-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Responsive.Hooks.useResponsiveValue
-- Decompile time: 0.95 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Enums.Breakpoint)
require(Foundation.Providers.Responsive.ResponsiveContext)
require(Foundation.Components.Types)

local useBreakpoint = require(script.Parent.useBreakpoint)
local useResponsive = require(Foundation.Providers.Responsive.useResponsive)

return function(a1, a2) -- Line: 14; upvalues: useBreakpoint (val), useResponsive (val); types: a1: userdata?
    local v1 = useBreakpoint(a1)
    return a2[useResponsive().config.breakpoint.shortNames[v1]]
end
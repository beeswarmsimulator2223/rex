-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.useHeaderBarHeight
-- Decompile time: 0.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Enums.Breakpoint)

local constants = require(Foundation.Components.HeaderBar.constants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local useViewportBreakpoint = require(Foundation.Providers.Responsive.Hooks.useViewportBreakpoint)

return function() -- Line: 10; upvalues: useTokens (val), useViewportBreakpoint (val), constants (val)
    return (useTokens()).Size[("Size_%*"):format(constants.SIZE_BY_BREAKPOINT[(useViewportBreakpoint())])]
end
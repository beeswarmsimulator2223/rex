-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Responsive.BreakpointConfig
-- Decompile time: 1.12 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointShortName = require(Foundation.Enums.BreakpointShortName)
local v1 = {}
v1[Breakpoint.XSmall] = BreakpointShortName.xs
v1[Breakpoint.Small] = BreakpointShortName.sm
v1[Breakpoint.Medium] = BreakpointShortName.md
v1[Breakpoint.Large] = BreakpointShortName.lg
v1[Breakpoint.XLarge] = BreakpointShortName.xl
v1[Breakpoint.XXLarge] = BreakpointShortName.xxl

return {
    shortNames = v1,
    widths = {
        [Breakpoint.XSmall] = 360,
        [Breakpoint.Small] = 600,
        [Breakpoint.Medium] = 1140,
        [Breakpoint.Large] = 1520,
        [Breakpoint.XLarge] = 1920,
        [Breakpoint.XXLarge] = (1 / 0),
    },
    order = {
        Breakpoint.XSmall,
        Breakpoint.Small,
        Breakpoint.Medium,
        Breakpoint.Large,
        Breakpoint.XLarge,
        Breakpoint.XXLarge,
    },
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.supportPaneWidthRules
-- Decompile time: 1.17 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local Foundation = require(Parent.Foundation)
local AppComposition = require(Parent.AppComposition)
local SharedFlags = require(Parent.SharedFlags)
local Breakpoint = Foundation.Enums.Breakpoint
local resolveBreakpoint = AppComposition.resolveBreakpoint
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local Large = Breakpoint.Large
local u20 = {
    [Breakpoint.XSmall] = 1,
    [Breakpoint.Small] = 2,
    [Breakpoint.Medium] = 3,
    [Breakpoint.Large] = 4,
    [Breakpoint.XLarge] = 5,
    [Breakpoint.XXLarge] = 6,
}

local function isBreakpointAtLeast(a1, a2) -- Line: 30; upvalues: u20 (val)
    local v1 = u20[a1] or 0
    return (u20[a2] or 0) <= v1
end

return {
    isSplitEnabledForWidth = function(a1) -- Line: 34; types: a1: number
        return a1 >= 800
    end,
    shouldDefaultToCollapsed = function(a1)
        -- Line: 38
        -- upvalues: FFlagEnableSplitPane (val), resolveBreakpoint (val), Large (val), u20 (val)
        -- types: a1: number
        if not FFlagEnableSplitPane then
            return false
        end

        local v1 = u20[(resolveBreakpoint(a1))] or 0

        return not ((u20[Large] or 0) <= v1)
    end,
}
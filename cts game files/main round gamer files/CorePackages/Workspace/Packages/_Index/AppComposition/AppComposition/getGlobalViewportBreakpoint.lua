-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.getGlobalViewportBreakpoint
-- Decompile time: 0.81 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local Display = require(Parent.Display)
local Signals = require(Parent.Signals)

require(Parent.Foundation)

local FFlagAppCompositionContainerWidth = (require(Parent.SharedFlags)).FFlagAppCompositionContainerWidth
local createBreakpointComputed = require(AppComposition.createBreakpointComputed)
local resolveBreakpoint = require(AppComposition.resolveBreakpoint)

if FFlagAppCompositionContainerWidth then
    return (createBreakpointComputed(function(a1) -- Line: 14; upvalues: Display (val)
        return Display.GetDisplayStore(a1).getDesignSpaceViewportWidth(a1)
    end))
end

return (Signals.createComputed(function(a1) -- Line: 17; upvalues: Display (val), resolveBreakpoint (val)
    return resolveBreakpoint((Display.GetDisplayStore(a1).getDesignSpaceViewportWidth(a1)))
end))
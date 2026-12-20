-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.createBreakpointComputed
-- Decompile time: 0.51 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent

require(Parent.Foundation)

local Signals = require(Parent.Signals)
local resolveBreakpoint = require(AppComposition.resolveBreakpoint)

return function(a1) -- Line: 10; upvalues: Signals (val), resolveBreakpoint (val); types: a1: function
    return (Signals.createComputed(function(a1_2) -- Line: 13; upvalues: resolveBreakpoint (upval), a1 (val)
        return resolveBreakpoint(a1(a1_2))
    end))
end
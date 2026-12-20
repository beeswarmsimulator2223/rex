-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.resolveBreakpoint
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("AppComposition")).Parent
local Breakpoint = require(Parent.Foundation).Enums.Breakpoint
local u11 = {
    [Breakpoint.XSmall] = 360,
    [Breakpoint.Small] = 600,
    [Breakpoint.Medium] = 1140,
    [Breakpoint.Large] = 1520,
    [Breakpoint.XLarge] = 1920,
    [Breakpoint.XXLarge] = (1 / 0),
}
local u24 = {
    Breakpoint.XSmall,
    Breakpoint.Small,
    Breakpoint.Medium,
    Breakpoint.Large,
    Breakpoint.XLarge,
    Breakpoint.XXLarge,
}

return function(a1) -- Line: 26; upvalues: u24 (val), u11 (val), Breakpoint (val); types: a1: number
    for i, j in u24 do
        if a1 <= (u11[j] or 0) then
            return j
        end
    end

    return Breakpoint.XXLarge
end
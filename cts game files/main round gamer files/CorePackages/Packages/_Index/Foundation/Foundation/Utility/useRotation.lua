-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useRotation
-- Decompile time: 0.55 ms

local Parent = script:FindFirstAncestor("Foundation").Parent
require(Parent.React)

local useClock = require(Parent.ReactUtils).useClock

return function(a1) -- Line: 11; upvalues: useClock (val); types: a1: number?
    return (useClock()):map(function(a1_2) -- Line: 14; upvalues: a1 (val); types: a1_2: number
        return a1_2 * 360 * (a1 or 1)
    end)
end
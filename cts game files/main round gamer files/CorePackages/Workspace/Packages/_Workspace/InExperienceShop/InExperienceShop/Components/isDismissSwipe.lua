-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.isDismissSwipe
-- Decompile time: 0.95 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local FIntFreeTrialTopBarChipSwipeThreshold = require(InExperienceShop.Flags.FIntFreeTrialTopBarChipSwipeThreshold)

return function(a1, a2)
    -- Line: 7
    -- upvalues: FIntFreeTrialTopBarChipSwipeThreshold (val)
    -- types: a1: number, a2: number
    local v1 = false
    local v2 = math.abs(a1)

    if FIntFreeTrialTopBarChipSwipeThreshold <= v2 then
        v2 = math.abs(a1)
        v1 = math.abs(a2) < v2
    end

    return v1
end
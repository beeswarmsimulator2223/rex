-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.hasRedeemedTrialWithinWindow
-- Decompile time: 0.96 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

local FIntRedeemedTrialBlueDotMaxSecondsUntilEnd = require(InExperienceShop.Flags.FIntRedeemedTrialBlueDotMaxSecondsUntilEnd)

return function(a1) -- Line: 9; upvalues: FIntRedeemedTrialBlueDotMaxSecondsUntilEnd (val); types: a1: table
    local endTime
    local UnixTimestamp = DateTime.now().UnixTimestamp

    for i, j in a1 do
        endTime = j.endTime

        if endTime ~= nil
            and UnixTimestamp < endTime.UnixTimestamp + FIntRedeemedTrialBlueDotMaxSecondsUntilEnd then
            return true
        end
    end

    return false
end
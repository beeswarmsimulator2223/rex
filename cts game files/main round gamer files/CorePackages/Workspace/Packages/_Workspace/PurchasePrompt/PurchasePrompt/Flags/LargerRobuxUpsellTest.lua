-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.LargerRobuxUpsellTest
-- Decompile time: 5.13 ms

game:DefineFastFlag("InGameLargerRobuxUpsellIXP", false)
game:DefineFastFlag("InGameLargerRobuxUpsellIXPRolledOut", false)
game:DefineFastFlag("InGameLargerRobuxUpsellEnabled", false)
game:DefineFastString("InGameLargerRobuxUpsellIXPLayerParam", "isInExperiment")

local function isRolledOut() -- Line: 20
    return game:GetFastFlag("InGameLargerRobuxUpsellEnabled")
        or game:GetFastFlag("InGameLargerRobuxUpsellIXPRolledOut")
end

return {
    isEnabled = function() -- Line: 24
        return game:GetFastFlag("InGameLargerRobuxUpsellEnabled")
            or game:GetFastFlag("InGameLargerRobuxUpsellIXP")
    end,
    isEnabledForAll = function() -- Line: 16
        return game:GetFastFlag("InGameLargerRobuxUpsellEnabled")
    end,
    isUserEnrolled = function(a1) -- Line: 28
        if game:GetFastFlag("InGameLargerRobuxUpsellEnabled") then
            return true
        end

        local FastFlag = game:GetFastFlag("InGameLargerRobuxUpsellEnabled")
            or game:GetFastFlag("InGameLargerRobuxUpsellIXP")

        if not FastFlag then
            return false
        end

        local v1 = a1 or {}
        local FastString = game:GetFastString("InGameLargerRobuxUpsellIXPLayerParam")

        if v1[FastString] == nil then
            return game:GetFastFlag("InGameLargerRobuxUpsellEnabled")
                or game:GetFastFlag("InGameLargerRobuxUpsellIXPRolledOut")
        end

        return v1[FastString]
    end,
}
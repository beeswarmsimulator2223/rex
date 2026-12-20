-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.PlayerModule.CommonUtils.FlagUtil
-- Decompile time: 0.37 ms

return {
    getUserFlag = function(a1) -- Line: 11
        local success, err = pcall(function() -- Line: 12; upvalues: a1 (val)
            return UserSettings():IsUserFeatureEnabled(a1)
        end)
        return success and err
    end,
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.ixpHelper
-- Decompile time: 0.87 ms

local IXPService = game:GetService("IXPService")
return {
    getIxpLayerData = function(a1) -- Line: 3; upvalues: IXPService (val); types: a1: string
        local success, err = pcall(function() -- Line: 4; upvalues: IXPService (upval), a1 (val)
            return IXPService:GetUserLayerVariables(a1)
        end)
        return success and err or nil
    end,
    logUserLayerExposure = function(a1) -- Line: 11; upvalues: IXPService (val); types: a1: string
        pcall(function() -- Line: 12; upvalues: IXPService (upval), a1 (val)
            IXPService:LogUserLayerExposure(a1)
        end)
    end,
}
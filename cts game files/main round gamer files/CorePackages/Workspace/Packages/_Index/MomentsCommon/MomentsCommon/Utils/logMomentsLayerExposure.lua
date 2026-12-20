-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.logMomentsLayerExposure
-- Decompile time: 0.60 ms

return function(a1, a2) -- Line: 7; types: a1: string
    if a1 == "" then
        return
    end

    local u13 = a2

    if u13 == nil then
        if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
            return
        end

        u13 = game:GetService("IXPService")
    end

    pcall(function() -- Line: 20; upvalues: u13 (ref), a1 (val)
        u13:LogFlagLinkedUserLayerExposure(a1)
    end)
end
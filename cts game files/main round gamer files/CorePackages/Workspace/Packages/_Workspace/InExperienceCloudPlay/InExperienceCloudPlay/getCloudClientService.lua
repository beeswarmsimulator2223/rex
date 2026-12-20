-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.getCloudClientService
-- Decompile time: 0.64 ms

local EngineFeature = game:GetEngineFeature("CloudClientSessionApi")
return function(a1) -- Line: 12; upvalues: EngineFeature (val); types: a1: userdata?
    if not EngineFeature then
        return nil
    end

    return ((a1 or game):GetService("CloudClientService"))
end
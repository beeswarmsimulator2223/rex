-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.canCreateMoments
-- Decompile time: 0.82 ms

local Parent = script.Parent.Parent.Parent
local GetMomentsCapabilities = require(Parent.MomentsCommon).Stores.GetMomentsCapabilities
local EngineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

return function() -- Line: 14; upvalues: EngineFeature (val), GetMomentsCapabilities (val)
    return EngineFeature and GetMomentsCapabilities(false).getCanCreateMoments(false)
end
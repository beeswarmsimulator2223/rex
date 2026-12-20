-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.CreationFlowScreen.makeVoiceCoachmarkConfig
-- Decompile time: 0.71 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsCommon)

local MomentsTTSCoachmarkImpressionCache = require(MomentsCreation.Storage.MomentsTTSCoachmarkImpressionCache)

return function(a1, a2)
    -- Line: 21
    -- upvalues: MomentsTTSCoachmarkImpressionCache (val)
    -- types: a1: boolean, a2: boolean
    if a1 and a2 then
        return {
            kind = "voice",
            titleKey = "Feature.Moments.Label.VoiceCoachmarkTitle",
            textKey = "Feature.Moments.Label.VoiceCoachmarkBody",
            impressionCache = MomentsTTSCoachmarkImpressionCache,
        }
    end

    return nil
end
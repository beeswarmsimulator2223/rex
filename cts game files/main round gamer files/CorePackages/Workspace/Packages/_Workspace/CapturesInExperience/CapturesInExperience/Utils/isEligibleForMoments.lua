-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.isEligibleForMoments
-- Decompile time: 1.27 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent_2.installReducer.MomentsEligibility)

local FFlagCapturesCarouselMomentsButton = require(Parent_2.Flags.FFlagCapturesCarouselMomentsButton)
local GetMomentsCapabilities = require(Parent.MomentsCommon).Stores.GetMomentsCapabilities
local EngineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

return function(a1, a2)
    -- Line: 19
    -- upvalues: EngineFeature (val), GetMomentsCapabilities (val), FFlagCapturesCarouselMomentsButton (val)
    -- types: a2: number?
    if not EngineFeature or not GetMomentsCapabilities(false).getCanCreateMoments(false) then
        return false
    end

    return a1.byUniverseId[if not FFlagCapturesCarouselMomentsButton then game.GameId else if not a2 then game.GameId else a2]
        == true
end
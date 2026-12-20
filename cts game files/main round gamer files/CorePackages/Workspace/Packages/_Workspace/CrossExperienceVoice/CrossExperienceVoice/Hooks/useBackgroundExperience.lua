-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useBackgroundExperience
-- Decompile time: 1.13 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice
local useSelector = dependencies.RoactUtils.Hooks.RoactRodux.useSelector

return function() -- Line: 9; upvalues: GetFFlagEnableCrossExpVoice (val), useSelector (val)
    if not GetFFlagEnableCrossExpVoice() then
        return nil
    end

    return useSelector(function(a1) -- Line: 13
        if a1 and a1.Squad and a1.Squad.CrossExperienceVoice then
            return a1.Squad.CrossExperienceVoice.Experience
        end

        return nil
    end)
end
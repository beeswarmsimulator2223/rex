-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Reducers
-- Decompile time: 1.20 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local Rodux = (require(CrossExperience.dependencies)).Rodux
local Participants = require(script.Participants)
local Experience = require(script.Experience)

return function(a1) -- Line: 9; upvalues: Rodux (val), Participants (val), Experience (val)
    local Participants_2 = nil
    local Experience_2 = nil

    if a1 and a1.Participants then
        Participants_2 = a1.Participants
    end

    if a1 and a1.Experience then
        Experience_2 = a1.Experience
    end

    return Rodux.combineReducers({Participants = Participants(Participants_2), Experience = Experience(Experience_2)})
end
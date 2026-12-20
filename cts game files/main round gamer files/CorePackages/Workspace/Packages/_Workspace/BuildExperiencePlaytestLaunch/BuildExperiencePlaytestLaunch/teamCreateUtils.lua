-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.teamCreateUtils
-- Decompile time: 0.69 ms

local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local FFlagBuildExperienceLibrary = require(BuildExperiencePlaytestLaunch.Parent.SharedFlags).FFlagBuildExperienceLibrary

return {
    isViewer = function(a1) -- Line: 4; upvalues: FFlagBuildExperienceLibrary (val); types: a1: userdata?
        local _game = a1 or game
        return FFlagBuildExperienceLibrary
            and _game:GetEngineFeature("IsTeamCreateViewerEnabled")
                and _game:GetService("RunService"):IsTeamCreateViewer()
    end,
}
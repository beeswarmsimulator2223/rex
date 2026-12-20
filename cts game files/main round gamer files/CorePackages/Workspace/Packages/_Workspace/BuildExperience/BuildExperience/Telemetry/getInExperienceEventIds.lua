-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.getInExperienceEventIds
-- Decompile time: 1.30 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)

require(script.Parent.sendBuildExperienceEvent)

local teamCreateUtils = require(Parent.BuildExperiencePlaytestLaunch.teamCreateUtils)

return function()
    -- Line: 11
    -- upvalues: getCurrentExperienceProject (val), GetPlayButtonStore (val), teamCreateUtils (val)
    -- upvalues: BuildModeLaunch (val)
    local v1 = getCurrentExperienceProject()
    local v2 = GetPlayButtonStore().getResumeTarget(false)
    local sessionId = if v2 == nil then nil else v2.sessionId

    if v2 == nil and v1.placeId ~= nil and teamCreateUtils.isViewer() then
        sessionId = BuildModeLaunch:getChatSessionId(v1.placeId)
    end

    return {universeId = v1.universeId, placeId = v1.placeId, conversationId = sessionId}
end
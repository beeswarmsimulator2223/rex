-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.openLibrary
-- Decompile time: 1.01 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local ProgressLoading = require(Parent.ProgressLoading)
local launchExperience = require(Parent.BuildExperiencePlaytestLaunch.launchExperience)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local PregameOverride = ProgressLoading.PregameOverride

local function renderPregameSkeleton(a1) -- Line: 19; upvalues: BuildExperience (val), React (val); types: a1: table
    return React.createElement(require(BuildExperience.Components.Library.LibraryPregameSkeleton), a1)
end

return function(a1, a2)
    -- Line: 24
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceLibrary (val), PregameOverride (val)
    -- upvalues: renderPregameSkeleton (val), launchExperience (val)
    -- types: a1: number, a2: string?
    sendBuildExperienceEvent(
        "LIBRARY_IMPRESSION",
        {placeId = a1, conversationId = a2},
        {phase = "requested", surface = "App"}
    )

    if FFlagBuildExperienceLibrary then
        PregameOverride.setPregameOverride({placeId = a1, render = renderPregameSkeleton})
    end

    launchExperience(
        a1,
        "BuildLibrary",
        false,
        {sessionId = a2}
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.launchExperience
-- Decompile time: 4.88 ms

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagConnectionRelaunchBuildPlaytest = SharedFlags.FFlagConnectionRelaunchBuildPlaytest
local FFlagDeferInExperienceRbxmDownload = SharedFlags.FFlagDeferInExperienceRbxmDownload
local FFlagEnableDeferredAssetManagerService = SharedFlags.FFlagEnableDeferredAssetManagerService
local FFlagLuaAppPrivatePlaytestEarlyTesting = SharedFlags.FFlagLuaAppPrivatePlaytestEarlyTesting
local FFlagLuaAppPrivatePlaytestWithoutBuildMode = SharedFlags.FFlagLuaAppPrivatePlaytestWithoutBuildMode
local FFlagLuaAppPlayButtonShowedMaturityRating = SharedFlags.FFlagLuaAppPlayButtonShowedMaturityRating
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local ExperienceService_2 = require(Parent.ExperienceService)
local ExperienceService = ExperienceService_2.ExperienceService
local GameParams = ExperienceService_2.GameParams
local BuildModeLaunch = require(script.Parent.BuildModeLaunch)
local debug = CreatorAgentChat.debug

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 26
    -- upvalues: FFlagLuaAppPrivatePlaytestEarlyTesting (val), FFlagLuaAppPrivatePlaytestWithoutBuildMode (val)
    -- upvalues: BuildModeLaunch (val), FFlagConnectionRelaunchBuildPlaytest (val), GameParams (val)
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val), FFlagBuildExperienceLibrary (val), Parent (val)
    -- upvalues: FFlagDeferInExperienceRbxmDownload (val), FFlagEnableDeferredAssetManagerService (val), debug (val)
    -- upvalues: ExperienceService (val)
    -- types: a1: number, a2: string, a3: boolean?, a4: table?, a5: boolean?, a6: boolean?
    local v1 = if not a5 then a3 else if FFlagLuaAppPrivatePlaytestEarlyTesting then a3 else true

    if FFlagLuaAppPrivatePlaytestWithoutBuildMode then
        BuildModeLaunch:clear()
    end

    if not a5 or not FFlagLuaAppPrivatePlaytestWithoutBuildMode then
        local v2 = if not FFlagConnectionRelaunchBuildPlaytest then nil else v1
        BuildModeLaunch:set(if a4 == nil then nil else a4.sessionId, a1, v2)
    end

    local v3 = if not a5 or not FFlagLuaAppPrivatePlaytestEarlyTesting then
        GameParams.fromPlaceId(a1, v1)
    else
        GameParams.fromParams({isEarlyTesting = true, placeId = a1})

    if FFlagLuaAppPlayButtonShowedMaturityRating then
        v3.showedMaturityRating = a6 == true
    end

    if FFlagBuildExperienceLibrary then
        v3.isTeamCreateViewer = if a4 == nil then nil else true

        if a4 == nil then
            require(Parent.ProgressLoading).PregameOverride.setPregameOverride(nil)
        end

        if FFlagDeferInExperienceRbxmDownload and FFlagEnableDeferredAssetManagerService then
            local DeferredAssetManagerService = game:GetService("DeferredAssetManagerService")
            DeferredAssetManagerService.JoiningPlaceId = a1
            DeferredAssetManagerService.JoiningUniverseId = 0
        end
    end

    debug.log(
        "info",
        "LaunchExperience gameParams",
        {gameParams = v3, source = a2}
    )

    ExperienceService:LaunchExperience(v3, a2)
end
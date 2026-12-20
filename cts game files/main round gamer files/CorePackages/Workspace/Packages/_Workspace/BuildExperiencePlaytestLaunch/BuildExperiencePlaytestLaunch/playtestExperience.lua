-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.playtestExperience
-- Decompile time: 9.10 ms

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local Parent = BuildExperiencePlaytestLaunch.Parent
local SharedFlags = require(Parent.SharedFlags)
local teamCreateUtils = require(script.Parent.teamCreateUtils)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local BuildModeLaunch = require(script.Parent.BuildModeLaunch)
local PlaytestRejoin = require(script.Parent.PlaytestRejoin)
local launchExperience = require(script.Parent.launchExperience)
local leaveExperience = require(script.Parent.leaveExperience)
local teleportToPlace = require(script.Parent.teleportToPlace)
local debug = CreatorAgentChat.debug
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagLuaAppPrivatePlaytestEarlyTesting = SharedFlags.FFlagLuaAppPrivatePlaytestEarlyTesting
local FFlagLuaAppPlayButtonShowedMaturityRating = SharedFlags.FFlagLuaAppPlayButtonShowedMaturityRating
local FFlagBuildModeLaunchKeepsWrittenPayload = require(BuildExperiencePlaytestLaunch.Flags.FFlagBuildModeLaunchKeepsWrittenPayload)

local function isAlreadyInPlace(a1, a2) -- Line: 34; types: a1: number, a2: number
    local v1 = false

    if a2 ~= 0 then
        v1 = a2 == a1
    end

    return v1
end

local function listenForTeleportFailure(a1)
    -- Line: 38
    -- upvalues: Players (val), TeleportService (val)
    -- types: a1: function
    local LocalPlayer = Players.LocalPlayer
    local u8 = TeleportService.TeleportInitFailed:Connect(function(a1_2)
        -- Line: 42
        -- upvalues: LocalPlayer (val), a1 (val)
        if a1_2 == LocalPlayer then
            a1()
        end
    end)

    return function() -- Line: 48; upvalues: u8 (val)
        u8:Disconnect()
    end
end

return function(a1, a2, a3)
    -- Line: 53
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val), debug (val), teamCreateUtils (val)
    -- upvalues: FFlagLuaAppPrivatePlaytestEarlyTesting (val), Players (val), TeleportService (val)
    -- upvalues: BuildModeLaunch (val), FFlagBuildModeLaunchKeepsWrittenPayload (val), teleportToPlace (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), PlaytestRejoin (val), leaveExperience (val), launchExperience (val)
    -- types: a1: number, a2: string, a3: table?
    local currentPlaceId = if not a3 then
        game.PlaceId
    else
        if a3.currentPlaceId == nil then game.PlaceId else a3.currentPlaceId
    local isTeamTest = if not a3 then nil else a3.isTeamTest
    local isEarlyTesting = if not a3 then nil else a3.isEarlyTesting
    local showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
        nil
    else
        if not a3 then nil else a3.showedMaturityRating

    debug.log(
        "info",
        "playtestExperience",
        {
            isTeamTest = isTeamTest,
            isEarlyTesting = isEarlyTesting,
            showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else showedMaturityRating,
            placeId = a1,
            currentPlaceId = currentPlaceId,
            source = a2,
        }
    )

    local v1 = teamCreateUtils.isViewer()
    local v2 = isEarlyTesting and FFlagLuaAppPrivatePlaytestEarlyTesting
    local v3 = false

    if currentPlaceId ~= 0 then
        v3 = currentPlaceId == a1
    end

    if v3 and not v1 and not v2 then
        local u76 = nil

        if a3 and a3.onTeleportFailed then
            local onTeleportFailed = a3.onTeleportFailed

            local function u84() -- Line: 77; upvalues: u76 (ref), onTeleportFailed (val)
                if u76 then
                    u76()

                    u76 = nil
                end

                onTeleportFailed()
            end

            local LocalPlayer = Players.LocalPlayer
            local u92 = TeleportService.TeleportInitFailed:Connect(function(a1)
                -- Line: 42
                -- upvalues: LocalPlayer (val), u84 (val)
                if a1 == LocalPlayer then
                    u84()
                end
            end)

            function u76() -- Line: 48; upvalues: u92 (val)
                u92:Disconnect()
            end
        end

        BuildModeLaunch:set(nil, if not FFlagBuildModeLaunchKeepsWrittenPayload then nil else a1)
        teleportToPlace(a1)

        return "teleport_pending"
    end

    if not v1 then
        if not v1 then
            launchExperience(a1, a2, isTeamTest, nil, isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else showedMaturityRating)
        else
            leaveExperience(function()
                -- Line: 101
                -- upvalues: launchExperience (upval), a1 (val), a2 (val), isTeamTest (val), isEarlyTesting (val)
                -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), showedMaturityRating (val)
                launchExperience(a1, a2, isTeamTest, nil, isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else showedMaturityRating)
            end)
        end
    elseif FFlagBuildExperienceLibrary then
        PlaytestRejoin.request(a1, a2, isTeamTest, isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else showedMaturityRating)
        leaveExperience()
    elseif not v1 then
        launchExperience(a1, a2, isTeamTest, nil, isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else showedMaturityRating)
    else
        leaveExperience(function()
            -- Line: 101
            -- upvalues: launchExperience (upval), a1 (val), a2 (val), isTeamTest (val), isEarlyTesting (val)
            -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), showedMaturityRating (val)
            launchExperience(a1, a2, isTeamTest, nil, isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else showedMaturityRating)
        end)
    end

    return "experience_launch"
end
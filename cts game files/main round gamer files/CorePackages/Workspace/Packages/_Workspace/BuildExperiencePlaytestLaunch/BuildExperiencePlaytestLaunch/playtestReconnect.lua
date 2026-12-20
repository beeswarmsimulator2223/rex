-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.playtestReconnect
-- Decompile time: 2.00 ms

local BuildModeLaunch = require(script.Parent.BuildModeLaunch)
local PlaytestRejoin = require(script.Parent.PlaytestRejoin)
local leaveExperience = require(script.Parent.leaveExperience)
local teamCreateUtils = require(script.Parent.teamCreateUtils)

local function isTeamTest(a1) -- Line: 8; types: a1: userdata
    local success, err = pcall(function() -- Line: 9; upvalues: a1 (val)
        return a1:GetService("RunService"):IsTeamTest()
    end)
    return success and err == true
end

return {
    getRelaunchPlaceId = function(a1) -- Line: 15; upvalues: BuildModeLaunch (val), teamCreateUtils (val); types: a1: userdata?
        local _game = a1

        if not _game then
            _game = game
        end

        if BuildModeLaunch:hasBuildMode() and not teamCreateUtils.isViewer(_game) then
            if _game.PlaceId ~= 0 then
                local success, err = pcall(function() -- Line: 9; upvalues: _game (val)
                    return _game:GetService("RunService"):IsTeamTest()
                end)

                if success and err == true then
                    return _game.PlaceId
                end
            end

            return BuildModeLaunch:getTeamTestPlaceId()
        end

        return nil
    end,
    relaunch = function(a1) -- Line: 28; upvalues: PlaytestRejoin (val), leaveExperience (val); types: a1: number
        PlaytestRejoin.request(a1, "BuildPlaytestReconnect", true)
        leaveExperience()
    end,
}
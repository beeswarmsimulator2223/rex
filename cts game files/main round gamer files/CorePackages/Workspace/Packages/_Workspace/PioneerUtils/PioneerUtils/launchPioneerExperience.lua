-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils.launchPioneerExperience
-- Decompile time: 2.38 ms

local Parent = script:FindFirstAncestor("PioneerUtils").Parent
local Logger = require(Parent.Loggers).Logger
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local GameParams = require(Parent.ExperienceService).GameParams
local PioneerInfo = require(script.Parent.PioneerInfo)

local function pendingJoinTargetsPlace(a1) -- Line: 11; upvalues: ExperienceService (val); types: a1: number
    local success, err = pcall(function() -- Line: 12; upvalues: ExperienceService (upval)
        return ExperienceService:GetPendingJoinAttempt()
    end)

    if success and type(err) == "table" then
        local v1 = tonumber(err.placeId)
        local v2 = false

        if v1 ~= nil then
            v2 = v1 == a1
        end

        return v2
    end

    return false
end

return function() -- Line: 22; upvalues: PioneerInfo (val), Logger (val), ExperienceService (val), GameParams (val)
    local v1
    local v2 = PioneerInfo.getPioneerRootPlaceId()

    if not v2 then
        Logger:warning("launchPioneerExperience: could not resolve a valid Pioneer root place id")
        return
    end

    local success, err = pcall(function() -- Line: 12; upvalues: ExperienceService (upval)
        return ExperienceService:GetPendingJoinAttempt()
    end)

    if not success then
        v1 = false
    elseif type(err) == "table" then
        local v3 = tonumber(err.placeId)
        v1 = false

        if v3 ~= nil then
            v1 = v3 == v2
        end
    else
        v1 = false
    end

    if v1 then
        return
    end

    ExperienceService:LaunchExperience(GameParams.fromPlaceId(v2), "PioneerLaunch")
end
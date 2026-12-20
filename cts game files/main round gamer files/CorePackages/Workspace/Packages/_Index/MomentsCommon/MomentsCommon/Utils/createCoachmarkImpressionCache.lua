-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.createCoachmarkImpressionCache
-- Decompile time: 3.43 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local MomentsLocalStorage = require(MomentsCommon.Storage.MomentsLocalStorage)
local MomentsLocalStorageKeys = require(MomentsCommon.Storage.MomentsLocalStorageKeys)
local Players = game:GetService("Players")
local CoachmarkImpressions = MomentsLocalStorageKeys.CoachmarkImpressions

return function(a1)
    -- Line: 54
    -- upvalues: Players (val), MomentsLocalStorage (val), CoachmarkImpressions (val)
    -- types: a1: table
    local dismissedValue = a1.dismissedValue
    local coachmarkId = a1.coachmarkId
    local PlayersService = a1.PlayersService

    if not PlayersService then
        PlayersService = Players
    end

    local localStorage = a1.localStorage

    if not localStorage then
        localStorage = MomentsLocalStorage
    end

    local function getLocalUserId() -- Line: 61; upvalues: PlayersService (val)
        local LocalPlayer = PlayersService.LocalPlayer

        if LocalPlayer and LocalPlayer.UserId and 0 < LocalPlayer.UserId then
            return (tostring(LocalPlayer.UserId))
        end

        return nil
    end

    local function getStoredObject() -- Line: 69; upvalues: localStorage (val), CoachmarkImpressions (upval)
        local v1 = localStorage.getField(CoachmarkImpressions)

        if type(v1) == "table" then
            return v1
        end

        return {}
    end

    local function setValue(a1)
        -- Line: 74
        -- upvalues: PlayersService (val), localStorage (val), CoachmarkImpressions (upval), coachmarkId (val)
        -- types: a1: number
        local v1, v2
        local LocalPlayer = PlayersService.LocalPlayer

        if not (if not LocalPlayer or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
            nil
        else
            tostring(LocalPlayer.UserId)) then
            return
        end

        local v3 = localStorage.getField(CoachmarkImpressions)
        v3 = (if type(v3) ~= "table" then {} else v3)[v1]

        if type(v3) ~= "table" then
            v2[v1] = {}
        end

        v3[coachmarkId] = a1
        localStorage.setField(CoachmarkImpressions, v2)
    end

    return {
        getValue = function()
            -- Line: 90
            -- upvalues: PlayersService (val), dismissedValue (val), localStorage (val), CoachmarkImpressions (upval)
            -- upvalues: coachmarkId (val)
            local v1
            local LocalPlayer = PlayersService.LocalPlayer

            if not (if not LocalPlayer
                or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
                nil
            else
                tostring(LocalPlayer.UserId)) then
                return dismissedValue
            end

            local v2 = localStorage.getField(CoachmarkImpressions)
            local v3 = (if type(v2) ~= "table" then {} else v2)[v1]

            if type(v3) ~= "table" then
                return 0
            end

            return tonumber(v3[coachmarkId]) or 0
        end,
        incrementValue = function()
            -- Line: 104
            -- upvalues: setValue (val), PlayersService (val), dismissedValue (val), localStorage (val)
            -- upvalues: CoachmarkImpressions (upval), coachmarkId (val)
            local v1
            local LocalPlayer = PlayersService.LocalPlayer
            local v2 = if not LocalPlayer
                or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
                nil
            else
                tostring(LocalPlayer.UserId)

            if v2 then
                local v3 = localStorage.getField(CoachmarkImpressions)
                local v4 = (if type(v3) ~= "table" then {} else v3)[v2]
                v1 = type(v4) == "table" and tonumber(v4[coachmarkId]) or 0
            else
                v1 = dismissedValue
            end

            setValue(v1 + 1)
        end,
        dismissValue = function() -- Line: 108; upvalues: setValue (val), dismissedValue (val)
            setValue(dismissedValue)
        end,
    }
end
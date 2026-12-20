-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.PlaytestRejoin
-- Decompile time: 6.37 ms

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local MessageBusService = game:GetService("MessageBusService")
local Logger = require(Parent.Loggers).Logger
local launchExperience = require(script.Parent.launchExperience)
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local u39 = game:DefineFastInt("BuildExperiencePlaytestRejoinDelayMs", 250)
local u45 = game:DefineFastInt("BuildExperiencePlaytestRejoinExpiryMs", 60000)
local MessageId = MessageBusService:GetMessageId("Game", "onGameLeave")

local function now() -- Line: 31
    return DateTime.now().UnixTimestampMillis
end

local function takeIntent() -- Line: 35; upvalues: MemStorageService (val), HttpService (val), u45 (val), Logger (val)
    local Item = MemStorageService:GetItem("BuildExperiencePlaytestRejoin")

    if Item ~= nil and Item ~= "" then
        MemStorageService:SetItem("BuildExperiencePlaytestRejoin", "")

        local success, err = pcall(HttpService.JSONDecode, HttpService, Item)

        if success
            and type(err) == "table"
            and type(err.placeId) == "number"
            and type(err.source) == "string"
            and type(err.createdAt) == "number" then
            local v1 = DateTime.now().UnixTimestampMillis - err.createdAt

            if not (v1 < 0) and not (u45 < v1) then
                return err
            end

            Logger:warning("PlaytestRejoin: dropped a Playtest request that expired after {} ms", v1)

            return nil
        end

        return nil
    end

    return nil
end

local u53 = {}

function u53.request(a1, a2, a3, a4, a5)
    -- Line: 61
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val), MemStorageService (val), HttpService (val)
    -- types: a1: number, a2: string, a3: boolean?, a4: boolean?, a5: boolean?
    MemStorageService:SetItem(
        "BuildExperiencePlaytestRejoin",
        (HttpService:JSONEncode({
            placeId = a1,
            source = a2,
            isTeamTest = a3,
            isEarlyTesting = a4,
            showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a5,
            createdAt = DateTime.now().UnixTimestampMillis,
        }))
    )
end

function u53.resume(a1)
    -- Line: 79
    -- upvalues: takeIntent (val), u39 (val), launchExperience (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- types: a1: number?
    local u2 = takeIntent()

    if u2 == nil then
        return false
    end

    local v1 = a1 or u39

    if not (v1 > 0) then
        launchExperience(u2.placeId, u2.source, u2.isTeamTest, nil, u2.isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else u2.showedMaturityRating)
    else
        task.delay(
            v1 / 1000,
            function()
                -- Line: 87
                -- upvalues: launchExperience (upval), u2 (val), FFlagLuaAppPlayButtonShowedMaturityRating (upval)
                launchExperience(u2.placeId, u2.source, u2.isTeamTest, nil, u2.isEarlyTesting, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else u2.showedMaturityRating)
            end
        )
    end

    return true
end

function u53.listen() -- Line: 111; upvalues: u53 (val), MessageBusService (val), MessageId (val)
    u53.resume()

    local u10 = MessageBusService:Subscribe(
        MessageId,
        function() -- Line: 113; upvalues: u53 (upval)
            u53.resume()
        end,
        false,
        false
    )

    return function() -- Line: 116; upvalues: u10 (val)
        u10:Disconnect()
    end
end

return u53
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Analytics.logInExpCoplayTelemetry
-- Decompile time: 3.45 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local EventNames = require(SquadsCore.Analytics.EventNames)

require(SquadsCore.Enums.SquadCoplayJoin)

local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)
local FFlagEncodeSquadMembersUpdated = require(SquadsCore.Flags.FFlagEncodeSquadMembersUpdated)
local encodeSquadMembers = require(SquadsCore.Common.encodeSquadMembers)
local Cryo = require(Parent.Cryo)

require(Parent.RoduxSquads)

local encodeUserIds = if not FFlagEncodeSquadMembersUpdated then
    function(a1) -- Line: 21; upvalues: HttpService (val)
        local success, err = pcall(function() -- Line: 22; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONEncode(a1)
        end)

        if success then
            return err
        end

        return "[]"
    end
else
    require(SquadsCore.Common.encodeUserIds)

return function(a1, a2, a3, a4, a5)
    -- Line: 33
    -- upvalues: SquadLocationEnum (val), Players (val), FFlagEncodeSquadMembersUpdated (val), encodeUserIds (val)
    -- upvalues: encodeSquadMembers (val), Cryo (val), EventNames (val)
    -- types: a1: string, a2: table, a5: function
    if a3 == SquadLocationEnum.InExperience then
        local v1, v2
        local v3 = {}
        local v4 = {}

        for i, v in ipairs(a2) do
            v3[v.userId] = true
        end

        for i2, j in Players:GetPlayers() do
            if v3[j.UserId] then
                table.insert(v4, j.UserId)
            end
        end

        local v5 = nil

        if not FFlagEncodeSquadMembersUpdated then
            v5 = Cryo.List.map(
                a2,
                function(a1) -- Line: 63
                    return a1.userId
                end
            )
            v1 = encodeUserIds(v4)
            v2 = encodeUserIds(v5)
        else
            v1 = encodeUserIds(v4)
            v2 = encodeSquadMembers(a2)
        end

        local PartyCoplay = EventNames.PartyCoplay
        local v6 = {
            partyCoplayEvent = a4,
            partyId = a1,
            partyPlayersInGameInstanceCount = #v4,
            partyPlayersInGameInstanceUserIds = v1,
        }
        local v7 = if not FFlagEncodeSquadMembersUpdated then #v5 else #a2
        v6.partyTotalSize = v7
        v6.partyTotalSizeUserIds = v2

        a5(PartyCoplay, v6)
    end
end
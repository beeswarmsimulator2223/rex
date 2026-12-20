-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.PeopleListStore
-- Decompile time: 8.28 ms

local Players = game:GetService("Players")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local Cryo = require(Parent_2.Cryo)
local Signals = require(Parent_2.Signals)
local PeopleUtility = require(Parent.PeopleUtility)

return ((function() -- Line: 23; upvalues: Players (val), PeopleUtility (val), Signals (val), Cryo (val)
    local Players_2 = Players:GetPlayers()
    local u8 = PeopleUtility.sortPeople(Players_2)
    local v1, u13 = Signals.createSignal(u8)
    local v2, u18 = Signals.createSignal({})
    local u19 = {}
    local u20 = {}
    local u26 = Cryo.List.map(
        u8,
        function(a1) -- Line: 38
            return a1.UserId
        end
    )

    local function fetchProfiles(a1)
        -- Line: 43
        -- upvalues: u19 (ref), PeopleUtility (upval), Cryo (upval), u18 (val)
        -- types: a1: table
        local v1
        local v2 = {}
        local v3 = a1

        for i, j in v3 do
            v1 = tostring(j)

            if not u19[v1] then
                table.insert(v2, v1)
            end
        end

        if #v2 > 0 then
            v3 = PeopleUtility.getInExperienceCombinedName(v2)
            u19 = Cryo.Dictionary.join(u19, v3)

            u18(u19)
        end
    end

    local function fetchPlatformData(a1)
        -- Line: 66
        -- upvalues: u20 (ref), PeopleUtility (upval), Cryo (upval)
        -- types: a1: table
        local v1
        local v2 = {}
        local v3 = a1

        for i, j in v3 do
            v1 = tostring(j)

            if not u20[v1] then
                table.insert(v2, v1)
            end
        end

        if #v2 > 0 then
            v3 = PeopleUtility.getPlatformData(v2)
            u20 = Cryo.Dictionary.join(u20, v3)
        end
    end

    fetchProfiles(u26)
    fetchPlatformData(u26)

    Players.PlayerAdded:Connect(function(a1)
        -- Line: 87
        -- upvalues: u8 (ref), PeopleUtility (upval), Cryo (upval), u13 (val), u26 (ref), fetchProfiles (val)
        -- upvalues: fetchPlatformData (val)
        -- types: a1: userdata
        local v1 = 1

        for i, j in u8 do
            if PeopleUtility.comparePeople(a1, j) then
                v1 = i
                break
            end

            v1 = i + 1
        end

        u13(
            if not (#u8 < v1) then
                Cryo.List.join(
                    Cryo.List.getRange(u8, 1, v1 - 1),
                    {a1},
                    Cryo.List.getRange(u8, v1, #u8)
                )
            else
                Cryo.List.join(
                    u8,
                    {a1}
                )
        )

        u26 = Cryo.List.join(
            u26,
            {a1.UserId}
        )
        fetchProfiles({a1.UserId})
        fetchPlatformData({a1.UserId})
    end)

    Players.PlayerRemoving:Connect(function(a1)
        -- Line: 122
        -- upvalues: Cryo (upval), u8 (ref), u13 (val), u26 (ref), u19 (ref), u20 (ref), u18 (val)
        -- types: a1: userdata
        local v1 = u8
        local v2 = Cryo.List.filter(
            v1,
            function(a1_2) -- Line: 123; upvalues: a1 (val); types: a1_2: userdata
                return a1_2 ~= a1
            end
        )

        if #v2 == #u8 then
            return
        end

        u13(v2)

        local UserId = a1.UserId
        local v3 = u26
        u26 = Cryo.List.filter(
            v3,
            function(a1) -- Line: 138; upvalues: UserId (val); types: a1: number
                return a1 ~= UserId
            end
        )
        local v4 = tostring(UserId)
        u19[v4] = nil
        u20[v4] = nil

        u18(u19)
    end)

    return {
        people = v1,
        peopleProfiles = v2,
        getProfile = function(a1) -- Line: 150; upvalues: u19 (ref), fetchProfiles (val); types: a1: number
            local v1 = tostring(a1)

            if not u19[v1] then
                fetchProfiles({a1})
            end

            return u19[v1]
        end,
        getPlatformName = function(a1) -- Line: 162; upvalues: u20 (ref), fetchPlatformData (val); types: a1: number
            local v1 = tostring(a1)

            if not u20[v1] then
                fetchPlatformData({a1})
            end

            return u20[v1].platformName
        end,
        getPlatformProfileId = function(a1) -- Line: 174; upvalues: u20 (ref), fetchPlatformData (val); types: a1: number
            local v1 = tostring(a1)

            if not u20[v1] then
                fetchPlatformData({a1})
            end

            return u20[v1].platformProfileId
        end,
    }
end)())
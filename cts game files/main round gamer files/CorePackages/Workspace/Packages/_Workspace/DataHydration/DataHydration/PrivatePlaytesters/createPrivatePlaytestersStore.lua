-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.createPrivatePlaytestersStore
-- Decompile time: 8.29 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Promise = require(DataHydration.Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local playtestersRequests = require(script.Parent.playtestersRequests)
require(script.Parent.PrivatePlaytestersStoreTypes)

local createPlayersGetterCache = require(script.Parent.createPlayersGetterCache)
local FFlagBuildExperiencePlaytesterEligibleRetry = require(script.Parent.FFlagBuildExperiencePlaytesterEligibleRetry)

local function splitAddResult(a1, a2) -- Line: 45; types: a1: table, a2: table
    local v1 = {}
    local v2 = {}

    for i, j in a1 do
        if table.find(a2, j) == nil then
            table.insert(v2, j)
        else
            table.insert(v1, j)
        end
    end

    return {added = v1, rejected = v2}
end

local function isSafetyCheckFailure(a1) -- Line: 61
    if type(a1) ~= "table" then
        return false
    end

    return a1.responseCode == 51
end

return function(a1)
    -- Line: 68
    -- upvalues: createDataCache (val), createPlayersGetterCache (val), createDataResolver (val)
    -- upvalues: playtestersRequests (val), Promise (val), splitAddResult (val)
    -- upvalues: FFlagBuildExperiencePlaytesterEligibleRetry (val)
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u8 = createDataCache()
    local u10 = createPlayersGetterCache()
    local u15 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u8,
        fetchFn = function(a1, a2) -- Line: 87; upvalues: playtestersRequests (upval), u3 (val); types: a1: string
            return playtestersRequests.fetchPlaytesters(tonumber(a1), u3)
        end,
        onClear = u10.clear,
    })

    local function addEligibleAfterSafetyCheckFailure(a1, a2, a3, a4)
        -- Line: 109
        -- upvalues: playtestersRequests (upval), u3 (val), Promise (upval), u8 (val), splitAddResult (upval)
        -- types: a1: number, a2: table, a3: table
        return (playtestersRequests.fetchEligiblePlaytesters(a1, a3, u3)):andThen(
            function(a1_2)
                -- Line: 117
                -- upvalues: a3 (val), Promise (upval), a4 (val), u8 (upval), a1 (val), a2 (val)
                -- upvalues: playtestersRequests (upval), u3 (upval), splitAddResult (upval)
                -- types: a1_2: table
                local v1 = {}

                for i, j in a3 do
                    if table.find(a1_2, j) ~= nil then
                        table.insert(v1, j)
                    end
                end

                if #v1 == #a3 then
                    return Promise.reject(a4)
                end

                if #v1 ~= 0 then
                    return (playtestersRequests.addPlaytester(a1, v1, u3)):andThen(function(a1_2)
                        -- Line: 133
                        -- upvalues: u8 (upval), a1 (upval), splitAddResult (upval), a3 (upval)
                        -- types: a1_2: table
                        u8.replaceItem(tostring(a1), a1_2)
                        return (splitAddResult(a3, a1_2))
                    end)
                end

                u8.replaceItem(tostring(a1), a2)

                return {added = {}, rejected = a3}
            end,
            function() -- Line: 137; upvalues: Promise (upval), a4 (val)
                return Promise.reject(a4)
            end
        )
    end

    return {
        MAX_INVITES = 10,
        getAndFetchInvitedPlayers = function(a1) -- Line: 96; upvalues: u15 (val), u10 (val); types: a1: number
            local v1 = u15.getAndFetchItem((tostring(a1)))
            return {players = u10.getFor(v1.data), status = v1.status}
        end,
        sendInvites = function(a1, a2, a3)
            -- Line: 152
            -- upvalues: playtestersRequests (upval), u3 (val), u8 (val), Promise (upval)
            -- upvalues: FFlagBuildExperiencePlaytesterEligibleRetry (upval), splitAddResult (upval)
            -- upvalues: addEligibleAfterSafetyCheckFailure (val)
            -- types: a1: number, a2: table, a3: string?
            return (playtestersRequests.fetchPlaytesters(a1, u3)):andThen(function(a1_2)
                -- Line: 153
                -- upvalues: a2 (val), u8 (upval), a1 (val), Promise (upval)
                -- upvalues: FFlagBuildExperiencePlaytesterEligibleRetry (upval), playtestersRequests (upval)
                -- upvalues: u3 (upval), splitAddResult (upval), addEligibleAfterSafetyCheckFailure (upval)
                -- types: a1_2: table
                local v1 = math.max(0, 10 - #a1_2)
                local u6 = {}

                for i, j in a2 do
                    if v1 <= #u6 then
                        break
                    end

                    if table.find(a1_2, j) == nil then
                        table.insert(u6, j)
                    end
                end

                if #u6 == 0 then
                    u8.replaceItem(tostring(a1), a1_2)
                    return Promise.resolve({added = {}, rejected = {}})
                end

                if FFlagBuildExperiencePlaytesterEligibleRetry then
                    return ((playtestersRequests.addPlaytester(a1, u6, u3)):andThen(function(a1_2)
                        -- Line: 179
                        -- upvalues: u8 (upval), a1 (upval), splitAddResult (upval), u6 (val)
                        -- types: a1_2: table
                        u8.replaceItem(tostring(a1), a1_2)
                        return (splitAddResult(u6, a1_2))
                    end)):catch(function(a1_3)
                        -- Line: 183
                        -- upvalues: Promise (upval), addEligibleAfterSafetyCheckFailure (upval), a1 (upval), a1_2 (val)
                        -- upvalues: u6 (val)
                        if not (if type(a1_3) == "table" then a1_3.responseCode == 51 else false) then
                            return Promise.reject(a1_3)
                        end

                        return addEligibleAfterSafetyCheckFailure(a1, a1_2, u6, a1_3)
                    end)
                end

                return (playtestersRequests.addPlaytester(a1, u6, u3)):andThen(function(a1_2)
                    -- Line: 200
                    -- upvalues: u8 (upval), a1 (upval), u6 (val)
                    -- types: a1_2: table
                    u8.replaceItem(tostring(a1), a1_2)

                    local v1 = {}
                    local v2 = {}

                    for i, j in u6 do
                        if table.find(a1_2, j) == nil then
                            table.insert(v2, j)
                        else
                            table.insert(v1, j)
                        end
                    end

                    return {added = v1, rejected = v2}
                end)
            end)
        end,
        removeInvite = function(a1, a2)
            -- Line: 216
            -- upvalues: playtestersRequests (upval), u3 (val), u8 (val)
            -- types: a1: number, a2: number
            return (playtestersRequests.removePlaytester(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 219
                -- upvalues: u8 (upval), a1 (val)
                -- types: a1_2: table
                u8.replaceItem(tostring(a1), a1_2)
                return a1_2
            end)
        end,
    }
end
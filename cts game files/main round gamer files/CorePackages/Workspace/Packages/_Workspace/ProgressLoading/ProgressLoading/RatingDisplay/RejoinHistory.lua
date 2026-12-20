-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.RejoinHistory
-- Decompile time: 13.82 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent

require(Parent.DataHydration.ExperienceGuidelines)
require(script.Parent.RatingDisplayControllerTypes)

local FIntIarcRejoinWindowDays = require(ProgressLoading.Flags.FIntIarcRejoinWindowDays)
local FIntIarcRejoinMaxGamesPerUser = require(ProgressLoading.Flags.FIntIarcRejoinMaxGamesPerUser)
local FIntIarcRejoinMaxUsersPerDevice = require(ProgressLoading.Flags.FIntIarcRejoinMaxUsersPerDevice)

local function hasStorageKey() -- Line: 37; upvalues: ProgressLoading (val)
    return require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey)
end

local function emptyHistory() -- Line: 41
    return {v = 1, users = {}}
end

local function readHistory() -- Line: 46
    local success, err = pcall(function() -- Line: 47
        local HttpService = game:GetService("HttpService")
        local Item = (game:GetService("AppStorageService")):GetItem("IarcRejoinHistory")

        if Item ~= nil and Item ~= "" then
            return HttpService:JSONDecode(Item)
        end

        return {v = 1, users = {}}
    end)

    if success and type(err) == "table" and err.v == 1 and type(err.users) == "table" then
        local v1 = nil
        local v2 = nil

        for i, j in err.users, v1, v2 do
            if type(j) == "table" then
                for k, n in j do
                    if type(n) ~= "table" then
                        j[k] = nil
                    end
                end
            else
                err.users[i] = nil
            end
        end

        return err, true
    end

    return nil, false
end

local function writeHistory(a1) -- Line: 73; types: a1: table
    return (pcall(function() -- Line: 74; upvalues: a1 (val)
        local HttpService = game:GetService("HttpService")
        local AppStorageService = game:GetService("AppStorageService")

        AppStorageService:SetItem("IarcRejoinHistory", (HttpService:JSONEncode(a1)))
        AppStorageService:Flush()
    end))
end

local function removeOldest(a1, a2, a3) -- Line: 83; types: a1: table, a2: number, a3: function
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {key = i, t = a3(j)}
        )
    end

    if #v1 <= a2 then
        return
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 91
            return a1.t < a2.t
        end
    )

    local v2 = #v1 - a2

    for k = 1, v2 do
        a1[v1[k].key] = nil
    end
end

local function entryTime(a1) -- Line: 99; types: a1: table
    if type(a1.t) == "number" then
        return a1.t
    end

    return 0
end

local function latestTime(a1) -- Line: 103; types: a1: table
    local v1 = 0
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = math.max(v1, if type(j.t) ~= "number" then 0 else j.t)
    end

    return v1
end

local function evictOldest(a1, a2)
    -- Line: 112
    -- upvalues: removeOldest (val), FIntIarcRejoinMaxGamesPerUser (val), entryTime (val)
    -- upvalues: FIntIarcRejoinMaxUsersPerDevice (val), latestTime (val)
    -- types: a1: table, a2: string
    removeOldest(a1.users[a2], math.max(1, FIntIarcRejoinMaxGamesPerUser), entryTime)
    removeOldest(a1.users, math.max(1, FIntIarcRejoinMaxUsersPerDevice), latestTime)
end

local u35 = {
    universeId = true,
    widthPx = true,
    heightPx = true,
    aspectRatio = true,
    contentSource = true,
}
local serialize = nil

local function serializeList(a1) -- Line: 128; upvalues: serialize (ref); types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (serialize(j)))
    end

    table.sort(v1)

    return "[" .. (table.concat(v1, ",")) .. "]"
end

local function serializeMap(a1) -- Line: 137; upvalues: u35 (val), serialize (ref); types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = tostring(i)

        if not u35[v1] then
            table.insert(v2, (("%*:%*=%*"):format(#v1, v1, (serialize(j)))))
        end
    end

    table.sort(v2)

    return "{" .. (table.concat(v2, ",")) .. "}"
end

function serialize(a1) -- Line: 150; upvalues: serializeList (val), serializeMap (val)
    if type(a1) ~= "table" then
        local v1 = tostring(a1)
        return (("%*%*:%*"):format(type(a1), #v1, v1))
    end

    if #a1 > 0 then
        return (serializeList(a1))
    end

    return (serializeMap(a1))
end

return {
    STORAGE_KEY = "IarcRejoinHistory",
    fingerprint = function(a1) -- Line: 159; upvalues: serialize (ref)
        return string.format(string.rep("%02x", 8), string.byte((game:GetService("EncodingService")):ComputeStringHash(serialize(a1), Enum.HashAlgorithm.Sha256), 1, 8))
    end,
    evaluate = function(a1, a2, a3, a4, a5)
        -- Line: 165
        -- upvalues: ProgressLoading (val), readHistory (val), FIntIarcRejoinWindowDays (val)
        -- types: a1: number, a2: number, a3: string, a4: number, a5: boolean?
        if a1 <= 0 then
            return {skip = false, reason = "NoUser"}
        end

        if not require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey) then
            return {skip = false, reason = "NoStorageKey"}
        end

        local v1, v2 = readHistory()

        if v2 and v1 ~= nil then
            local v3 = v1.users[tostring(a1)]
            local v4 = v3 and v3[tostring(a2)]

            if type(v4) ~= "table" then
                return {skip = false, reason = "NoEntry"}
            end

            local t = v4.t
            local u40 = if type(t) ~= "number" then nil else math.floor((a4 - t) / 86400)
            local u46 = v4.r ~= a3

            local function show(a1) -- Line: 193; upvalues: u40 (val), u46 (val)
                return {skip = false, reason = a1, daysSinceRecorded = u40, ratingChanged = u46}
            end

            if u46 and not a5 then
                return {
                    skip = false,
                    reason = "FingerprintChanged",
                    daysSinceRecorded = u40,
                    ratingChanged = u46,
                }
            end

            if FIntIarcRejoinWindowDays == 0 then
                return {
                    skip = false,
                    reason = "WindowDisabled",
                    daysSinceRecorded = u40,
                    ratingChanged = u46,
                }
            end

            if FIntIarcRejoinWindowDays > 0 then
                if type(t) ~= "number" then
                    return {skip = false, reason = "Expired", daysSinceRecorded = u40, ratingChanged = u46}
                end

                if a4 < t then
                    return {
                        skip = false,
                        reason = "ClockSkew",
                        daysSinceRecorded = u40,
                        ratingChanged = u46,
                    }
                end

                local v5 = a4 - t

                if FIntIarcRejoinWindowDays * 86400 < v5 then
                    return {skip = false, reason = "Expired", daysSinceRecorded = u40, ratingChanged = u46}
                end
            end

            return {skip = true, reason = "Skipped", daysSinceRecorded = u40, ratingChanged = u46}
        end

        return {skip = false, reason = "StorageError"}
    end,
    record = function(a1, a2, a3, a4)
        -- Line: 219
        -- upvalues: ProgressLoading (val), readHistory (val), removeOldest (val), FIntIarcRejoinMaxGamesPerUser (val)
        -- upvalues: entryTime (val), FIntIarcRejoinMaxUsersPerDevice (val), latestTime (val)
        -- types: a1: number, a2: number, a3: string, a4: number
        if not (a1 <= 0) and require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey) then
            local u12 = readHistory()

            if not u12 then
                u12 = {v = 1, users = {}}
            end

            local v1 = tostring(a1)
            local v2 = u12.users[v1] or {}
            u12.users[v1] = v2
            v2[(tostring(a2))] = {r = a3, t = a4}

            removeOldest(u12.users[v1], math.max(1, FIntIarcRejoinMaxGamesPerUser), entryTime)
            removeOldest(u12.users, math.max(1, FIntIarcRejoinMaxUsersPerDevice), latestTime)

            return (pcall(function() -- Line: 74; upvalues: u12 (val)
                local HttpService = game:GetService("HttpService")
                local AppStorageService = game:GetService("AppStorageService")

                AppStorageService:SetItem("IarcRejoinHistory", (HttpService:JSONEncode(u12)))
                AppStorageService:Flush()
            end))
        end

        return false
    end,
}
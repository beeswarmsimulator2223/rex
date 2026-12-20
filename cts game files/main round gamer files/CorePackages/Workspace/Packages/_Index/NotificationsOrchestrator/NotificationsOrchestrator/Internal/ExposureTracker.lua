-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Internal.ExposureTracker
-- Decompile time: 19.61 ms

local v1
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local Parent = NotificationsOrchestrator.Parent
local createSessionScopedSignal = (require(Parent.SignalsUtils)).createSessionScopedSignal
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SafeAppStorageService = require(Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local FIntNotificationsOrchestratorExposureTrackerVersion = require(NotificationsOrchestrator.Flags.FIntNotificationsOrchestratorExposureTrackerVersion)

require(NotificationsOrchestrator.Types)

local u38, u39 = createSessionScopedSignal({})

local function currentUserId() -- Line: 60; upvalues: LocalUserIdStore (val), Players (val)
    local v1 = LocalUserIdStore.getCurrentUserId(false)

    if v1 ~= "" then
        return v1
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil and 0 < LocalPlayer.UserId then
        return (tostring(LocalPlayer.UserId))
    end

    return "default_userid"
end

local function systemNow() -- Line: 73
    return os.time()
end

local u42 = systemNow

local function currentVersionKey() -- Line: 83; upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val)
    return (tostring(FIntNotificationsOrchestratorExposureTrackerVersion))
end

local function emptyRecord() -- Line: 87
    return {count = 0, lastShownAt = 0, shownAt = {}}
end

local function decodeShownAt(a1) -- Line: 95
    if typeof(a1) ~= "table" then
        return {}
    end

    local v1 = {}

    for i, j in a1 do
        if typeof(j) == "number" then
            table.insert(v1, j)
        end
    end

    return v1
end

local function decodeRecord(a1) -- Line: 109; upvalues: decodeShownAt (val)
    if typeof(a1) == "number" then
        return {lastShownAt = 0, count = a1, shownAt = {}}
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    return {
        count = if typeof(a1.count) ~= "number" then 0 else a1.count,
        lastShownAt = if typeof(a1.lastShownAt) ~= "number" then 0 else a1.lastShownAt,
        shownAt = decodeShownAt(a1.shownAt),
    }
end

local function decodeRecords(a1) -- Line: 128; upvalues: decodeRecord (val); types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        if typeof(i) == "string" then
            v1 = decodeRecord(j)

            if v1 ~= nil then
                v2[i] = v1
            end
        end
    end

    return v2
end

local function readTracker() -- Line: 141; upvalues: SafeAppStorageService (val), HttpService (val)
    local NotificationsOrchestratorGlobalTracker = SafeAppStorageService.getItem("NotificationsOrchestratorGlobalTracker")

    if NotificationsOrchestratorGlobalTracker == "" then
        return {}
    end

    local success, err = pcall(function()
        -- Line: 147
        -- upvalues: HttpService (upval), NotificationsOrchestratorGlobalTracker (val)
        return HttpService:JSONDecode(NotificationsOrchestratorGlobalTracker)
    end)

    if success and typeof(err) == "table" then
        local v1 = {}

        for i, j in err do
            if typeof(i) == "string" then
                v1[i] = j
            end
        end

        return v1
    end

    return {}
end

local function writeTracker(a1)
    -- Line: 163
    -- upvalues: SafeAppStorageService (val), HttpService (val)
    -- types: a1: table
    SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(a1))
    SafeAppStorageService.flush()
end

local function dropOlderVersions(a1)
    -- Line: 170
    -- upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val)
    -- types: a1: table
    local v1
    local v2 = false

    for i in a1 do
        v1 = tonumber(i)

        if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
            a1[i] = nil
            v2 = true
        end
    end

    return v2
end

local function loadTracker()
    -- Line: 183
    -- upvalues: readTracker (val), FIntNotificationsOrchestratorExposureTrackerVersion (val)
    -- upvalues: SafeAppStorageService (val), HttpService (val)
    local v1
    local v2 = readTracker()
    local v3 = false

    for i in v2 do
        v1 = tonumber(i)

        if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
            v2[i] = nil
            v3 = true
        end
    end

    if v3 then
        SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v2))
        SafeAppStorageService.flush()
    end

    return v2
end

local function recordsForCurrentUser(a1)
    -- Line: 191
    -- upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val), LocalUserIdStore (val), Players (val)
    -- upvalues: decodeRecords (val)
    -- types: a1: table
    local v1
    local v2 = a1[tostring(FIntNotificationsOrchestratorExposureTrackerVersion)]

    if typeof(v2) ~= "table" then
        return {}
    end

    local v3 = LocalUserIdStore.getCurrentUserId(false)

    if v3 == "" then
        local LocalPlayer = Players.LocalPlayer
        v1 = if LocalPlayer == nil or not (0 < LocalPlayer.UserId) then
            "default_userid"
        else
            tostring(LocalPlayer.UserId)
    else
        v1 = v3
    end

    local v4 = v2[v1]

    if typeof(v4) ~= "table" then
        return {}
    end

    return (decodeRecords(v4))
end

local function readPersistedRecords()
    -- Line: 203
    -- upvalues: recordsForCurrentUser (val), readTracker (val)
    -- upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val), SafeAppStorageService (val)
    -- upvalues: HttpService (val)
    local v1
    local v2 = readTracker()
    local v3 = false

    for i in v2 do
        v1 = tonumber(i)

        if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
            v2[i] = nil
            v3 = true
        end
    end

    if v3 then
        SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v2))
        SafeAppStorageService.flush()
    end

    return (recordsForCurrentUser(v2))
end

local function writePersistedRecords(a1)
    -- Line: 207
    -- upvalues: readTracker (val), FIntNotificationsOrchestratorExposureTrackerVersion (val)
    -- upvalues: SafeAppStorageService (val), HttpService (val), LocalUserIdStore (val), Players (val)
    -- types: a1: table
    local v1
    local v2 = readTracker()
    local v3 = false
    local v4 = nil

    for i in v2, v4 do
        v1 = tonumber(i)

        if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
            v2[i] = nil
            v3 = true
        end
    end

    if v3 then
        SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v2))
        SafeAppStorageService.flush()
    end

    v3 = tostring(FIntNotificationsOrchestratorExposureTrackerVersion)
    local v5 = {}
    local v6 = v2[v3]

    if typeof(v6) == "table" then
        for j, k in v6 do
            if typeof(j) == "string" then
                v5[j] = k
            end
        end
    end

    local v7 = LocalUserIdStore.getCurrentUserId(false)

    if v7 == "" then
        local LocalPlayer = Players.LocalPlayer
        v4 = if LocalPlayer == nil or not (0 < LocalPlayer.UserId) then
            "default_userid"
        else
            tostring(LocalPlayer.UserId)
    else
        v4 = v7
    end

    v5[v4] = a1
    v2[v3] = v5

    SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v2))
    SafeAppStorageService.flush()
end

local function snapshot(a1) -- Line: 228; types: a1: table?
    if a1 == nil then
        return {count = 0, lastShownAt = 0, shownAt = {}}
    end

    return {
        count = a1.count,
        lastShownAt = a1.lastShownAt,
        shownAt = table.clone(a1.shownAt),
    }
end

local function retainRecent(a1, a2, a3) -- Line: 239; types: a1: table, a2: number, a3: number
    local v1 = a2 - a3
    local v2 = {}

    for i, j in a1 do
        if v1 <= j then
            table.insert(v2, j)
        end
    end

    return v2
end

local v2 = readTracker()
local v3 = false

for i in v2 do
    v1 = tonumber(i)

    if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
        v2[i] = nil
        v3 = true
    end
end

if v3 then
    SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v2))
    SafeAppStorageService.flush()
end

return {
    STORAGE_KEY = "NotificationsOrchestratorGlobalTracker",
    record = function(a1, a2)
        -- Line: 250
        -- upvalues: u42 (ref), u38 (val), u39 (val), recordsForCurrentUser (val), readTracker (val)
        -- upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val), SafeAppStorageService (val)
        -- upvalues: HttpService (val), writePersistedRecords (val)
        local v1, v2, v3
        local v4 = u42()

        if a2 == "session" then
            v2 = table.clone(u38(false))
            v3 = v2[a1]
            v2[a1] = {
                count = (if v3 == nil then 0 else v3.count) + 1,
                lastShownAt = v4,
                shownAt = {},
            }

            u39(v2)

            return
        end

        v3 = readTracker()
        local v5 = false
        local v6 = nil

        for i in v3, nil, v6 do
            v1 = tonumber(i)

            if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
                v3[i] = nil
                v5 = true
            end
        end

        if v5 then
            SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v3))
            SafeAppStorageService.flush()
        end

        v2 = recordsForCurrentUser(v3)
        v3 = v2[a1]
        v5 = if v3 == nil then
            {count = 0, lastShownAt = 0, shownAt = {}}
        else
            if v3 ~= nil then
                {
                    count = v3.count,
                    lastShownAt = v3.lastShownAt,
                    shownAt = table.clone(v3.shownAt),
                }
            else
                {count = 0, lastShownAt = 0, shownAt = {}}
        v5.count = v5.count + 1
        v5.lastShownAt = v4

        if typeof(a2) == "table" and a2.kind == "rolling" then
            table.insert(v5.shownAt, v4)

            local shownAt_2 = v5.shownAt
            v6 = v4 - a2.seconds
            local v7 = {}

            for j, k in shownAt_2 do
                if v6 <= k then
                    table.insert(v7, k)
                end
            end

            v5.shownAt = v7
        end

        v2[a1] = v5
        writePersistedRecords(v2)
    end,
    getExposure = function(a1, a2)
        -- Line: 277
        -- upvalues: u38 (val), recordsForCurrentUser (val), readTracker (val)
        -- upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val), SafeAppStorageService (val)
        -- upvalues: HttpService (val)
        local v1, v2

        if a2 == "session" then
            v2 = u38(false)[a1]

            if v2 == nil then
                return {count = 0, lastShownAt = 0, shownAt = {}}
            end

            return {
                count = v2.count,
                lastShownAt = v2.lastShownAt,
                shownAt = table.clone(v2.shownAt),
            }
        end

        local v3 = readTracker()
        local v4 = false

        for i in v3 do
            v1 = tonumber(i)

            if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
                v3[i] = nil
                v4 = true
            end
        end

        if v4 then
            SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v3))
            SafeAppStorageService.flush()
        end

        v2 = recordsForCurrentUser(v3)[a1]

        if v2 == nil then
            return {count = 0, lastShownAt = 0, shownAt = {}}
        end

        return {
            count = v2.count,
            lastShownAt = v2.lastShownAt,
            shownAt = table.clone(v2.shownAt),
        }
    end,
    getCount = function(a1, a2)
        -- Line: 284
        -- upvalues: u38 (val), recordsForCurrentUser (val), readTracker (val)
        -- upvalues: FIntNotificationsOrchestratorExposureTrackerVersion (val), SafeAppStorageService (val)
        -- upvalues: HttpService (val), u42 (ref)
        local v1

        if a2 ~= "session" then
            local v2
            local v3 = readTracker()
            local v4 = false

            for i in v3 do
                v2 = tonumber(i)

                if v2 ~= nil and v2 < FIntNotificationsOrchestratorExposureTrackerVersion then
                    v3[i] = nil
                    v4 = true
                end
            end

            if v4 then
                SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v3))
                SafeAppStorageService.flush()
            end

            v1 = recordsForCurrentUser(v3)[a1]
        else
            v1 = u38(false)[a1]
        end

        local v5 = if v1 ~= nil then
            {
                count = v1.count,
                lastShownAt = v1.lastShownAt,
                shownAt = table.clone(v1.shownAt),
            }
        else
            {count = 0, lastShownAt = 0, shownAt = {}}

        if typeof(a2) == "table" and a2.kind == "rolling" then
            local shownAt = v5.shownAt
            local v6 = u42() - a2.seconds
            local v7 = {}

            for j, k in shownAt do
                if v6 <= k then
                    table.insert(v7, k)
                end
            end

            return #v7
        end

        return v5.count
    end,
    now = function() -- Line: 79; upvalues: u42 (ref)
        return u42()
    end,
    initialize = function()
        -- Line: 224
        -- upvalues: readTracker (val), FIntNotificationsOrchestratorExposureTrackerVersion (val)
        -- upvalues: SafeAppStorageService (val), HttpService (val)
        local v1
        local v2 = readTracker()
        local v3 = false

        for i in v2 do
            v1 = tonumber(i)

            if v1 ~= nil and v1 < FIntNotificationsOrchestratorExposureTrackerVersion then
                v2[i] = nil
                v3 = true
            end
        end

        if v3 then
            SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(v2))
            SafeAppStorageService.flush()
        end
    end,
    setNowForTesting = function(a1) -- Line: 292; upvalues: u42 (ref), systemNow (val); types: a1: function?
        u42 = a1 or systemNow
    end,
    resetForTesting = function() -- Line: 296; upvalues: u39 (val), u42 (ref), systemNow (val)
        u39({})

        u42 = systemNow
    end,
}
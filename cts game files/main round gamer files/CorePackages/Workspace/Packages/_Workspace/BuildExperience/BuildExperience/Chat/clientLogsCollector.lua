-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.clientLogsCollector
-- Decompile time: 21.89 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local LogService = game:GetService("LogService")
local MemStorageService = game:GetService("MemStorageService")
local Players = game:GetService("Players")
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceAskForLogsSeverityRetention = require(BuildExperience.Flags.FFlagBuildExperienceAskForLogsSeverityRetention)
local StudioClientLogsTool = CreatorAgentChat.StudioClientLogsTool

game:DefineFastInt("MyStatsExperienceAskForLogsMaxEntries", 100)

local function getDefaultMaxEntriesPerSource() -- Line: 44
    return (math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries"))))
end

local u42 = {
    [Enum.MessageType.MessageOutput.Value] = "Output",
    [Enum.MessageType.MessageInfo.Value] = "Information",
    [Enum.MessageType.MessageWarning.Value] = "Warning",
    [Enum.MessageType.MessageError.Value] = "Error",
}
local u55 = {
    [Enum.MessageType.MessageOutput.Value] = 0,
    [Enum.MessageType.MessageInfo.Value] = 1,
    [Enum.MessageType.MessageWarning.Value] = 2,
    [Enum.MessageType.MessageError.Value] = 3,
}

local function getMessageTypeValue(a1) -- Line: 64
    if typeof(a1) == "EnumItem" then
        return a1.Value
    end

    if typeof(a1) == "number" then
        return a1
    end

    return nil
end

local function getMessageTypeLabel(a1) -- Line: 74; upvalues: u42 (val)
    local Value = if typeof(a1) ~= "EnumItem" then
        if typeof(a1) ~= "number" then nil else a1
    else
        a1.Value

    if Value ~= nil then
        return u42[Value] or tostring(Value)
    end

    if typeof(a1) == "EnumItem" then
        return a1.Name
    end

    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

local function encodeContext(a1) -- Line: 88; upvalues: HttpService (val)
    if typeof(a1) == "table" and next(a1) ~= nil then
        return HttpService:JSONEncode(a1)
    end

    return nil
end

local function getSeverityRank(a1) -- Line: 96; upvalues: u55 (val)
    local messageTypeValue = a1.messageTypeValue

    if messageTypeValue == nil then
        return 0
    end

    return u55[messageTypeValue] or 0
end

local function trimToCapBySeverity(a1, a2) -- Line: 106; upvalues: u55 (val); types: a1: table, a2: number
    local messageTypeValue, messageTypeValue_2, v1, v2, v3, v4, v5

    while a2 < #a1 do
        v2 = 1
        messageTypeValue_2 = a1[1].messageTypeValue
        v3 = messageTypeValue_2 ~= nil and u55[messageTypeValue_2] or 0
        v4 = #a1
        v1 = a1

        for i = 2, v4 do
            messageTypeValue = v1[i].messageTypeValue
            v5 = messageTypeValue ~= nil and u55[messageTypeValue] or 0

            if v5 < v3 then
                v3 = v5
                v2 = i
            end
        end

        table.remove(v1, v2)
    end
end

local function selectRetainedBySeverity(a1, a2) -- Line: 123; upvalues: u55 (val); types: a1: table, a2: number
    local messageTypeValue, messageTypeValue_2, v1, v2
    local v3 = {}

    if a2 <= 0 then
        return v3
    end

    local v4 = #a1

    if v4 <= a2 then
        table.move(a1, 1, v4, 1, v3)
        return v3
    end

    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8, v9 = a2, a1

    for i, j in a1, v6, v7 do
        messageTypeValue_2 = j.messageTypeValue
        v1 = messageTypeValue_2 ~= nil and u55[messageTypeValue_2] or 0
        v5[v1] = (v5[v1] or 0) + 1
    end

    local v10 = 0
    v6 = v8

    for k = 3, 0, -1 do
        v1 = v5[k] or 0

        if not (v1 < v6) then
            v10 = k
            break
        else
            v6 = v6 - v1
        end
    end

    v7 = (v5[v10] or 0) - v6
    local v11 = nil
    v1 = nil

    for n, m in v9, v11, v1 do
        messageTypeValue = m.messageTypeValue
        v2 = messageTypeValue ~= nil and u55[messageTypeValue] or 0

        if v10 < v2 then
            table.insert(v3, m)
        elseif v2 == v10 then
            if not (v7 > 0) then
                table.insert(v3, m)
            else
                v7 = v7 - 1
            end
        end
    end

    return v3
end

local function pushCapped(a1, a2, a3)
    -- Line: 173
    -- upvalues: FFlagBuildExperienceAskForLogsSeverityRetention (val), trimToCapBySeverity (val)
    -- types: a1: table, a3: number
    if a3 <= 0 then
        return
    end

    table.insert(a1, a2)

    if a3 < #a1 then
        if FFlagBuildExperienceAskForLogsSeverityRetention then
            trimToCapBySeverity(a1, a3)
            return
        end

        table.remove(a1, 1)
    end
end

local function toLogEntry(a1, a2, a3, a4) -- Line: 187; upvalues: u42 (val), HttpService (val)
    local v1 = if typeof(a1) ~= "string" then tostring(a1 or "") else a1
    local v2 = if typeof(a3) ~= "number" then nil else a3
    local v3 = {message = v1}
    local Value = if typeof(a2) ~= "EnumItem" then
        if typeof(a2) ~= "number" then nil else a2
    else
        a2.Value
    v3.messageType = if Value == nil then
        if typeof(a2) ~= "EnumItem" then
            if typeof(a2) ~= "string" then nil else if a2 == "" then nil else a2
        else
            a2.Name
    else
        u42[Value] or tostring(Value)
    v3.messageTypeValue = if typeof(a2) ~= "EnumItem" then
        if typeof(a2) ~= "number" then nil else a2
    else
        a2.Value
    v3.timestamp = v2
    v3.contextJson = if typeof(a4) ~= "table" then
        nil
    else
        if next(a4) ~= nil then HttpService:JSONEncode(a4) else nil

    return v3
end

local u76 = {}
local u77 = nil
local u78 = nil
local u79 = false
local u87 = math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))
local u88 = nil
local u89 = nil
local u90 = 0
local u91 = false
local u92 = nil
local u93 = nil

local function collectClientLogs(a1, a2)
    -- Line: 211
    -- upvalues: LogService (val), toLogEntry (val), FFlagBuildExperienceAskForLogsSeverityRetention (val)
    -- upvalues: trimToCapBySeverity (val)
    -- types: a2: number?
    local v1
    local v2 = a2 or math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))
    local v3 = {}

    for i, j in ((a1 or LogService):GetLogHistory()) do
        if typeof(j) == "table" then
            v1 = toLogEntry(j.message, j.messageType, j.timestamp, j.context)

            if not (v2 <= 0) then
                table.insert(v3, v1)

                if v2 < #v3 then
                    if not FFlagBuildExperienceAskForLogsSeverityRetention then
                        table.remove(v3, 1)
                    else
                        trimToCapBySeverity(v3, v2)
                    end
                end
            end
        end
    end

    return v3
end

local function trimServerLogs(a1)
    -- Line: 226
    -- upvalues: FFlagBuildExperienceAskForLogsSeverityRetention (val), trimToCapBySeverity (val), u76 (ref)
    -- types: a1: number
    if FFlagBuildExperienceAskForLogsSeverityRetention then
        trimToCapBySeverity(u76, a1)
        return
    end

    while a1 < #u76 do
        table.remove(u76, 1)
    end
end

local function startServerLogCollection(a1)
    -- Line: 262
    -- upvalues: u79 (ref), LogService (val), u87 (ref), trimServerLogs (val), u77 (ref), u76 (ref), toLogEntry (val)
    -- upvalues: FFlagBuildExperienceAskForLogsSeverityRetention (val), trimToCapBySeverity (val), u92 (ref), u78 (ref)
    -- upvalues: u93 (ref)
    -- types: a1: table?
    local v1 = a1 or {}
    local dataModel = v1.dataModel or game

    if dataModel.GameId == 0 then
        return false
    end

    if u79 then
        return true
    end

    local logService = v1.logService or LogService
    u87 = v1.maxEntriesPerSource
        or math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))

    trimServerLogs(u87)

    u77 = logService.ServerMessageOut:Connect(function(a1, a2, a3, a4)
        -- Line: 276
        -- upvalues: u76 (upval), toLogEntry (upval), u87 (upval)
        -- upvalues: FFlagBuildExperienceAskForLogsSeverityRetention (upval), trimToCapBySeverity (upval), u92 (upval)
        local v1 = u76
        local v2 = toLogEntry(a1, a2, a3, a4)
        local v3 = u87

        if not (v3 <= 0) then
            table.insert(v1, v2)

            if v3 < #v1 then
                if not FFlagBuildExperienceAskForLogsSeverityRetention then
                    table.remove(v1, 1)
                else
                    trimToCapBySeverity(v1, v3)
                end
            end
        end

        if u92 ~= nil then
            u92()
        end
    end)
    u78 = logService.ServerContextOut:Connect(function(a1)
        -- Line: 284
        -- upvalues: u76 (upval), toLogEntry (upval), u87 (upval)
        -- upvalues: FFlagBuildExperienceAskForLogsSeverityRetention (upval), trimToCapBySeverity (upval), u92 (upval)
        if typeof(a1) == "table" and a1._structuredContext ~= nil then
            local v1 = u76
            local v2 = toLogEntry(a1._message, a1._messageType, a1._timestamp, a1._structuredContext)
            local v3 = u87

            if not (v3 <= 0) then
                table.insert(v1, v2)

                if v3 < #v1 then
                    if not FFlagBuildExperienceAskForLogsSeverityRetention then
                        table.remove(v1, 1)
                    else
                        trimToCapBySeverity(v1, v3)
                    end
                end
            end

            if u92 ~= nil then
                u92()
            end
        end
    end)

    logService:RequestServerOutput()

    u79 = true

    if u93 ~= nil then
        u93(v1)
    end

    return true
end

local function getCollectedServerLogs(a1)
    -- Line: 307
    -- upvalues: FFlagBuildExperienceAskForLogsSeverityRetention (val), selectRetainedBySeverity (val), u76 (ref)
    -- types: a1: number?
    local v1 = a1 or math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))

    if FFlagBuildExperienceAskForLogsSeverityRetention then
        return (selectRetainedBySeverity(u76, v1))
    end

    local v2 = {}
    local v3 = math.max(1, #u76 - v1 + 1)
    local v4 = #u76

    for i = v3, v4 do
        table.insert(v2, u76[i])
    end

    return v2
end

local function getLogSnapshotKey(a1) -- Line: 321; types: a1: number
    return (("BuildExperiencePlaytestLogs:%*"):format(a1))
end

local function writeLogSnapshot(a1, a2, a3) -- Line: 325; upvalues: HttpService (val); types: a2: string, a3: table
    local success, err = pcall(HttpService.JSONEncode, HttpService, a3)

    if success and typeof(err) == "string" then
        pcall(a1.SetItem, a1, a2, err)
    end
end

function u93(a1)
    -- Line: 333
    -- upvalues: LogService (val), MemStorageService (val), Players (val), u90 (ref), u91 (ref), collectClientLogs (val)
    -- upvalues: getCollectedServerLogs (val), HttpService (val), u92 (ref), u88 (ref), u89 (ref)
    -- types: a1: table
    local dataModel = a1.dataModel or game
    local GameId = dataModel.GameId
    local PlaceId = dataModel.PlaceId
    local PlaceVersion = dataModel.PlaceVersion

    if typeof(GameId) == "number"
        and GameId ~= 0
        and typeof(PlaceId) == "number"
        and typeof(PlaceVersion) == "number" then
        local logService = a1.logService

        if not logService then
            logService = LogService
        end

        local memStorageService = a1.memStorageService

        if not memStorageService then
            memStorageService = MemStorageService
        end

        local playersService = a1.playersService or Players
        local maxEntriesPerSource = a1.maxEntriesPerSource

        if not maxEntriesPerSource then
            maxEntriesPerSource = math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))
        end

        local u43 = ("BuildExperiencePlaytestLogs:%*"):format(GameId)
        u90 = u90 + 1
        local u46 = u90
        u91 = false

        pcall(memStorageService.SetItem, memStorageService, u43, "")

        local function persistNow()
            -- Line: 358
            -- upvalues: u46 (val), u90 (upval), collectClientLogs (upval), logService (val), maxEntriesPerSource (val)
            -- upvalues: memStorageService (val), u43 (val), GameId (val), PlaceId (val), PlaceVersion (val)
            -- upvalues: getCollectedServerLogs (upval), HttpService (upval)
            if u46 ~= u90 then
                return
            end

            local success, err = pcall(collectClientLogs, logService, maxEntriesPerSource)

            if not success then
                return
            end

            local v1 = {
                schemaVersion = 1,
                universeId = GameId,
                placeId = PlaceId,
                placeVersion = PlaceVersion,
                clientLogs = err,
                serverLogs = getCollectedServerLogs(maxEntriesPerSource),
            }
            local v2 = HttpService
            local success_2, err_2 = pcall(HttpService.JSONEncode, v2, v1)

            if success_2 then
                if typeof(err_2) ~= "string" then
                    return
                end

                pcall(memStorageService.SetItem, memStorageService, u43, err_2)
            end
        end

        local function scheduleWrite()
            -- Line: 376
            -- upvalues: u46 (val), u90 (upval), u91 (upval), persistNow (val), a1 (val)
            if u46 == u90 and not u91 then
                u91 = true

                local function writeAfterDelay()
                    -- Line: 381
                    -- upvalues: u46 (upval), u90 (upval), u91 (upval), persistNow (upval)
                    if u46 ~= u90 then
                        return
                    end

                    u91 = false
                    persistNow()
                end

                if a1.schedule ~= nil then
                    a1.schedule(1, writeAfterDelay)
                    return
                end

                task.delay(1, writeAfterDelay)
            end
        end

        u92 = scheduleWrite
        u88 = logService.MessageOut:Connect(scheduleWrite)
        local LocalPlayer = playersService.LocalPlayer
        u89 = playersService.PlayerRemoving:Connect(function(a1)
            -- Line: 398
            -- upvalues: LocalPlayer (val), persistNow (val)
            if a1 == LocalPlayer then
                persistNow()
            end
        end)

        scheduleWrite()
    end
end

local function readLogSnapshot(a1)
    -- Line: 406
    -- upvalues: MemStorageService (val), HttpService (val)
    -- types: a1: table
    local universeId = a1.universeId
    local placeId = a1.placeId

    if typeof(universeId) == "number" and universeId ~= 0 and typeof(placeId) == "number" then
        local memStorageService = a1.memStorageService or MemStorageService
        local success, err = pcall(memStorageService.GetItem, memStorageService, (("BuildExperiencePlaytestLogs:%*"):format(universeId)))

        if success and typeof(err) == "string" and err ~= "" then
            local success_2, err_2 = pcall(HttpService.JSONDecode, HttpService, err)

            if success_2 and typeof(err_2) == "table" then
                if err_2.schemaVersion == 1
                    and err_2.universeId == universeId
                    and err_2.placeId == placeId
                    and typeof(err_2.placeVersion) == "number"
                    and typeof(err_2.clientLogs) == "table"
                    and typeof(err_2.serverLogs) == "table" then
                    return err_2
                end

                return nil
            end

            return nil
        end

        return nil
    end

    return nil
end

local function logsAreStale(a1, a2) -- Line: 437; types: a2: number?
    local v1 = false

    if a2 ~= nil then
        v1 = true

        if typeof(a1) == "number" then
            v1 = a1 < a2
        end
    end

    return v1
end

return {
    startServerLogCollection = startServerLogCollection,
    stopServerLogCollection = function(a1)
        -- Line: 236
        -- upvalues: u77 (ref), u78 (ref), u88 (ref), u89 (ref), u90 (ref), u91 (ref), u92 (ref), u79 (ref), u76 (ref)
        -- types: a1: boolean?
        if u77 ~= nil then
            u77:Disconnect()

            u77 = nil
        end

        if u78 ~= nil then
            u78:Disconnect()

            u78 = nil
        end

        if u88 ~= nil then
            u88:Disconnect()

            u88 = nil
        end

        if u89 ~= nil then
            u89:Disconnect()

            u89 = nil
        end

        u90 = u90 + 1
        u91 = false
        u92 = nil
        u79 = false

        if a1 == true then
            u76 = {}
        end
    end,
    collectToolResultContent = function(a1)
        -- Line: 441
        -- upvalues: readLogSnapshot (val), StudioClientLogsTool (val), startServerLogCollection (val)
        -- upvalues: collectClientLogs (val), getCollectedServerLogs (val)
        -- types: a1: table?
        local v1
        local v2 = a1 or {}
        local dataModel = v2.dataModel or game

        if dataModel.GameId == 0 then
            v1 = readLogSnapshot(v2)

            if v1 == nil then
                return StudioClientLogsTool.formatNotInGameContent()
            end

            local placeVersion = v1.placeVersion
            local minimumPlaceVersion = v2.minimumPlaceVersion
            local v3 = false

            if minimumPlaceVersion ~= nil then
                v3 = true

                if typeof(placeVersion) == "number" then
                    v3 = placeVersion < minimumPlaceVersion
                end
            end

            if v3 then
                return StudioClientLogsTool.formatStaleLogsContent()
            end

            return StudioClientLogsTool.formatLogsContent(v1.clientLogs, v1.serverLogs)
        end

        local PlaceVersion = dataModel.PlaceVersion
        local minimumPlaceVersion_2 = v2.minimumPlaceVersion
        v1 = false

        if minimumPlaceVersion_2 ~= nil then
            v1 = true

            if typeof(PlaceVersion) == "number" then
                v1 = PlaceVersion < minimumPlaceVersion_2
            end
        end

        if v1 then
            return StudioClientLogsTool.formatStaleLogsContent()
        end

        local maxEntriesPerSource = v2.maxEntriesPerSource
            or math.max(0, (game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))
        startServerLogCollection(v2)

        return StudioClientLogsTool.formatLogsContent(collectClientLogs(v2.logService, maxEntriesPerSource), (getCollectedServerLogs(maxEntriesPerSource)))
    end,
}
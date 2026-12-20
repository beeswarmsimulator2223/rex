-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Log.LogData
-- Decompile time: 13.56 ms

local v1
local LogService = game:GetService("LogService")
local TextService = game:GetService("TextService")
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainWindow = Constants.DefaultFontSize.MainWindow
local Log = Constants.Font.Log
local MaxStringSize = Constants.LogFormatting.MaxStringSize
local EnumToMsgTypeName = Constants.EnumToMsgTypeName
local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local u45 = tonumber((settings():GetFVariable("NewDevConsoleMaxLogCount")))
local u46 = {"ClassDescriptor failed to learn", "EventDescriptor failed to learn", "Type failed to learn"}
local convertTimeStamp = require(script.Parent.Parent.Parent.Util.convertTimeStamp)
local u58 = {}
u58.__index = u58

local function messageEntry(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: MaxStringSize (val), TextService (val), MainWindow (val), Log (val)
    -- types: a1: string, a2: string, a3: number, a4: table?
    local v1
    local v2 = #a1
    local v3 = Vector2.new()

    return {
        Expanded = false,
        Message = v1,
        CharCount = v2,
        Type = a3,
        Dims = TextService:GetTextSize(if not (v2 < MaxStringSize) then string.format("%s -- %s", a2, (string.sub(a1, 1, MaxStringSize))) else string.format("%s -- %s", a2, a1), MainWindow, Log, v3),
        Context = if not a4 then a4 else if next(a4) ~= nil then a4 else nil,
    }
end

local function ignoreWarningMessageOnAdd(a1) -- Line: 61; upvalues: u46 (val)
    if a1.Type ~= Enum.MessageType.MessageWarning.Value then
        return false
    end

    for i, v in ipairs(u46) do
        if string.find(a1.Message, v) ~= nil then
            return true
        end
    end

    return false
end

local function isMessageFiltered(a1, a2, a3) -- Line: 78; upvalues: EnumToMsgTypeName (val)
    if #a3 == 0 and not next(a2) then
        return false
    end

    if next(a2) and not a2[EnumToMsgTypeName[a1.Type]] then
        return false
    end

    if #a3 > 0 and string.find(a1.Message:lower(), a3:lower()) == nil then
        return false
    end

    return true
end

local function validActiveFilters(a1) -- Line: 99
    local v1 = false

    for k, v in pairs(a1) do
        v1 = v1 or v
    end

    return v1
end

local function filterMessages(a1, a2, a3, a4) -- Line: 107; upvalues: isMessageFiltered (val), messageEntry (val)
    a1:reset()

    local v1 = false

    for k, v in pairs(a3) do
        v1 = v1 or v
    end

    if #a4 == 0 and not v1 then
        return
    end

    local v2 = 0
    local v3 = a2:next()
    local v4, v5, v6 = a3, a4, a1

    while v3 do
        if isMessageFiltered(v3, v4, v5) then
            v2 = v2 + 1
            v6:push_back(v3)
        end

        v3 = v7:next()
    end

    if v2 == 0 then
        if #v5 > 0 then
            v6:push_back((messageEntry(string.format("\"%s\" was not found", v5), "", 0)))
            return
        end

        v6:push_back((messageEntry("No Messages were found", "", 0)))
    end
end

function u58:checkErrorWarningCounter(a2) -- Line: 137
    if a2 == Enum.MessageType.MessageWarning.Value then
        self._warningCount = self._warningCount + 1
        self._errorWarningSignal:Fire(self._errorCount, self._warningCount)

        return
    end

    if a2 == Enum.MessageType.MessageError.Value then
        self._errorCount = self._errorCount + 1
        self._errorWarningSignal:Fire(self._errorCount, self._warningCount)
    end
end

function u58.new(a1)
    -- Line: 147
    -- upvalues: u58 (val), CircularBuffer (val), u45 (val), EnumToMsgTypeName (val), Signal (val)
    local v1 = {}
    setmetatable(v1, u58)

    v1._initialized = false
    v1._isRunning = false
    v1._isClient = a1
    v1._logData = CircularBuffer.new(u45)
    v1._logDataSearched = CircularBuffer.new(u45)
    v1._searchTerm = ""
    v1._commandLineHistory = CircularBuffer.new(100)
    v1._commandLineIndex = 0
    v1._filters = {}

    for k, v in pairs(EnumToMsgTypeName) do
        v1._filters[v] = true
    end

    v1._errorCount = a1 and 0
    v1._warningCount = a1 and 0
    v1._logDataUpdate = Signal.new()
    v1._errorWarningSignal = a1 and Signal.new()
    v1._filterUpdated = Signal.new()

    return v1
end

function u58.Signal(a1) -- Line: 176
    return a1._logDataUpdate
end

function u58.errorWarningSignal(a1) -- Line: 180
    return a1._errorWarningSignal
end

function u58.filterUpdatedSignal(a1) -- Line: 184
    return a1._filterUpdated
end

function u58.setSearchTerm(a1, a2) -- Line: 188; upvalues: filterMessages (val)
    if a1._searchTerm ~= a2 then
        a1._searchTerm = a2

        if a1._searchTerm == "" then
            a1._logDataSearched:reset()
            a1._logDataUpdate:Fire(a1._logData)

            return
        end

        filterMessages(a1._logDataSearched, a1._logData:iterator(), a1._filters, a1._searchTerm)
        a1._logDataUpdate:Fire(a1._logDataSearched)
    end
end

function u58.getSearchTerm(a1) -- Line: 207
    return a1._searchTerm
end

function u58.getCommandLineHistory(a1) -- Line: 211
    return a1._commandLineHistory
end

function u58.getCommandLineIndex(a1) -- Line: 215
    return a1._commandLineIndex
end

function u58.setCommandLineIndex(a1, a2) -- Line: 219
    a1._commandLineIndex = a2
end

function u58.getFilters(a1) -- Line: 223
    return a1._filters
end

function u58.setFilter(a1, a2, a3) -- Line: 227; upvalues: filterMessages (val)
    local v1 = a1._filters[a2]
    a1._filters[a2] = a3
    local v2 = false

    for k, v in pairs(a1._filters) do
        v2 = v2 or v
    end

    if not v2 then
        a1._filters[a2] = v1
        return
    end

    filterMessages(a1._logDataSearched, a1._logData:iterator(), a1._filters, a1._searchTerm)
    a1._logDataUpdate:Fire(a1._logDataSearched)
    a1._filterUpdated:Fire()
end

function u58.setFilters(a1, a2) -- Line: 246; upvalues: filterMessages (val)
    a1._filters = a2
    local v1 = false

    for k, v in pairs(a2) do
        v1 = v1 or v
    end

    if not v1 then
        a1._logDataSearched:reset()
        a1._logDataUpdate:Fire(a1._logData)

        return
    end

    filterMessages(a1._logDataSearched, a1._logData:iterator(), a1._filters, a1._searchTerm)
    a1._logDataUpdate:Fire(a1._logDataSearched)
    a1._filterUpdated:Fire()
end

function u58.getLogData(a1) -- Line: 265
    if #a1._logDataSearched:getData() > 0 then
        return a1._logDataSearched
    end

    return a1._logData
end

function u58.getErrorWarningCount(a1) -- Line: 272
    return a1._errorCount, a1._warningCount
end

function u58.isRunning(a1) -- Line: 276
    return a1._initialized
end

function u58.start(a1)
    -- Line: 280
    -- upvalues: LogService (val), messageEntry (val), convertTimeStamp (val), ignoreWarningMessageOnAdd (val)
    -- upvalues: isMessageFiltered (val)
    if not a1._isClient then
        a1._connection = LogService.ServerMessageOut:connect(function(a1_2, a2, a3, a4)
            -- Line: 325
            -- upvalues: messageEntry (upval), convertTimeStamp (upval), ignoreWarningMessageOnAdd (upval), a1 (val)
            -- upvalues: isMessageFiltered (upval)
            local v1 = messageEntry(a1_2 or "[DevConsole Error 3]", convertTimeStamp(a3), a2.Value, a4)

            if not ignoreWarningMessageOnAdd(v1) then
                a1._logData:push_back(v1)

                if not (#a1._logDataSearched:getData() > 0) then
                    a1._logDataUpdate:Fire(a1._logData)
                elseif isMessageFiltered(v1, a1._filters, a1._searchTerm) then
                    a1._logDataSearched:push_back(v1)
                    a1._logDataUpdate:Fire(a1._logDataSearched)
                end
            end
        end)
        pcall(function()
            -- Line: 347
            -- upvalues: a1 (val), LogService (upval), messageEntry (upval), convertTimeStamp (upval)
            -- upvalues: ignoreWarningMessageOnAdd (upval), isMessageFiltered (upval)
            a1._variantConnection = LogService.ServerContextOut:connect(function(a1_2)
                -- Line: 348
                -- upvalues: messageEntry (upval), convertTimeStamp (upval), ignoreWarningMessageOnAdd (upval)
                -- upvalues: a1 (upval), isMessageFiltered (upval)
                if type(a1_2) == "table" and a1_2._structuredContext then
                    local v1 = a1_2._message or ""
                    local v2 = a1_2._messageType or 0
                    local v3 = a1_2._timestamp or 0
                    local _structuredContext = a1_2._structuredContext
                    local v4 = messageEntry(v1, convertTimeStamp(v3), v2, _structuredContext)

                    if not ignoreWarningMessageOnAdd(v4) then
                        a1._logData:push_back(v4)

                        if not (#a1._logDataSearched:getData() > 0) then
                            a1._logDataUpdate:Fire(a1._logData)
                        elseif isMessageFiltered(v4, a1._filters, a1._searchTerm) then
                            a1._logDataSearched:push_back(v4)
                            a1._logDataUpdate:Fire(a1._logDataSearched)
                        end
                    end
                end
            end)
        end)

        LogService:RequestServerOutput()
    else
        if not a1._initialized then
            a1._initialized = true
            local v1 = {}

            if #v1 == 0 then
                local v2

                for i, v in ipairs((LogService:GetLogHistory())) do
                    v2 = messageEntry(v.message or "[DevConsole Error 1]", convertTimeStamp(v.timestamp), v.messageType.Value, v.context)

                    if not ignoreWarningMessageOnAdd(v2) then
                        a1:checkErrorWarningCounter(v.messageType.Value)
                        a1._logData:push_back(v2)
                    end
                end
            end
        end

        a1._connection = LogService.MessageOut:connect(function(a1_2, a2, a3)
            -- Line: 302
            -- upvalues: messageEntry (upval), convertTimeStamp (upval), ignoreWarningMessageOnAdd (upval), a1 (val)
            -- upvalues: isMessageFiltered (upval)
            local v1 = messageEntry(a1_2 or "[DevConsole Error 2]", convertTimeStamp(os.time()), a2.Value, a3)

            if not ignoreWarningMessageOnAdd(v1) then
                a1:checkErrorWarningCounter(a2.Value)
                a1._logData:push_back(v1)

                if not (#a1._logDataSearched:getData() > 0) then
                    a1._logDataUpdate:Fire(a1._logData)
                elseif isMessageFiltered(v1, a1._filters, a1._searchTerm) then
                    a1._logDataSearched:push_back(v1)
                    a1._logDataUpdate:Fire(a1._logDataSearched)
                end
            end
        end)
    end

    a1._isRunning = true
end

function u58.stop(a1) -- Line: 384
    a1._initialized = false
    a1._isRunning = false

    if a1._connection then
        a1._connection:Disconnect()
    end

    if a1._variantConnection then
        a1._variantConnection:Disconnect()
    end
end

return u58
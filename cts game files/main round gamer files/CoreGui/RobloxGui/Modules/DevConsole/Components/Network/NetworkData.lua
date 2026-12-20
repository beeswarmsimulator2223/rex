-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.NetworkData
-- Decompile time: 7.82 ms

local LogService = game:GetService("LogService")
local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).NetworkFormatting.ChartHeaderNames
local u35 = tonumber((settings():GetFVariable("NewDevConsoleMaxHttpCount")))
local u36 = {}

u36[ChartHeaderNames[1]] = function(a1, a2) -- Line: 12
    return a1.Num < a2.Num
end

u36[ChartHeaderNames[2]] = function(a1, a2) -- Line: 15
    return a1.Method < a2.Method
end

u36[ChartHeaderNames[3]] = function(a1, a2) -- Line: 18
    return a1.Status < a2.Status
end

u36[ChartHeaderNames[4]] = function(a1, a2) -- Line: 21
    return a1.Time < a2.Time
end

u36[ChartHeaderNames[5]] = function(a1, a2) -- Line: 24
    return a1.RequestType < a2.RequestType
end

u36[ChartHeaderNames[6]] = function(a1, a2) -- Line: 27
    return a1.Url < a2.Url
end

local function newHttpEntry(a1, a2, a3, a4, a5, a6, a7) -- Line: 32
    return {
        Num = a1,
        Method = a2,
        Status = a3,
        Time = a4,
        RequestType = a5,
        Url = a6,
        Response = a7,
    }
end

local u50 = {}
u50.__index = u50

function u50.new(a1)
    -- Line: 47
    -- upvalues: u50 (val), LogService (val), Signal (val), CircularBuffer (val), u35 (val), ChartHeaderNames (val)
    local v1 = {}
    setmetatable(v1, u50)

    v1._isRunning = false
    v1._isClient = a1
    local HttpResultOut = a1 and LogService.HttpResultOut or LogService.ServerHttpResultOut
    v1._httpResultSignal = HttpResultOut
    v1._httpEntryAdded = Signal.new()
    v1._httpSummaryTable = {}
    v1._httpSummaryCount = 0
    v1._httpEntryBuffer = CircularBuffer.new(u35)
    v1._httpLifeTimeEntryCount = 0
    v1._sortType = ChartHeaderNames[1]

    return v1
end

function u50:addHttpEntry(a2) -- Line: 65
    self._httpLifeTimeEntryCount = self._httpLifeTimeEntryCount + 1
    self._httpEntryBuffer:push_back({
        Num = self._httpLifeTimeEntryCount,
        Method = a2.Method,
        Status = a2.Status,
        Time = a2.Time,
        RequestType = a2.RequestType,
        Url = a2.URL,
        Response = a2.Response,
    })

    local RequestType_2 = a2.RequestType
    local v1 = self._httpSummaryTable[RequestType_2]

    if not v1 then
        self._httpSummaryCount = self._httpSummaryCount + 1
        self._httpSummaryTable[RequestType_2] = {
            RequestCount = 1,
            FailedCount = 0,
            RequestType = RequestType_2,
            AverageTime = a2.Time,
            MinTime = a2.Time,
            MaxTime = a2.Time,
        }

        if not (400 <= a2.Status) then
            return
        end

        local v2 = self._httpSummaryTable[a2.RequestType]
        v2.FailedCount = 1

        return
    end

    v1.RequestCount = v1.RequestCount + 1

    if 400 <= a2.Status then
        v1.FailedCount = v1.FailedCount + 1
    end

    v1.AverageTime = (v1.AverageTime * v1.RequestCount + a2.Time - v1.AverageTime)
        / v1.RequestCount

    if a2.Time < v1.MinTime then
        v1.MinTime = a2.Time
    end

    if v1.MaxTime < a2.Time then
        v1.MaxTime = a2.Time
    end
end

function u50.setSortType(a1, a2) -- Line: 117; upvalues: u36 (val)
    if not u36[a2] then
        error(string.format("attempted to pass invalid sortType: %s", (tostring(a2))), 2)
        return
    end

    a1._sortType = a2
    a1._httpEntryAdded:Fire(a1._httpSummaryTable, a1._httpSummaryCount, (a1:getSortedEntries()))
end

function u50.getSortType(a1) -- Line: 130
    return a1._sortType
end

function u50:resetHttpEntryList() -- Line: 134; upvalues: LogService (val)
    self._httpSummaryTable = {}
    self._httpEntryBuffer:reset()

    self._httpLifeTimeEntryCount = 0

    if self._isClient then
        local HttpResultHistory = LogService:GetHttpResultHistory()

        if HttpResultHistory then
            for k, v in pairs(HttpResultHistory) do
                self:addHttpEntry(v)
            end
        end
    end
end

function u50.Signal(a1) -- Line: 149
    return a1._httpEntryAdded
end

function u50:getSortedEntries() -- Line: 153; upvalues: u36 (val)
    local v1 = self._httpEntryBuffer:iterator()
    local v2 = v1:next()
    local v3 = {}
    local v4 = 1

    while v2 do
        v3[v4] = v2
        v4 = v4 + 1
        v2 = v1:next()
    end

    table.sort(v3, u36[self._sortType])

    return v3
end

function u50.getCurrentData(a1) -- Line: 170
    return {
        summaryTable = a1._httpSummaryTable,
        summaryCount = a1._httpSummaryCount,
        entryList = a1:getSortedEntries(),
    }
end

function u50.isRunning(a1) -- Line: 178
    return a1._isRunning
end

function u50.start(a1) -- Line: 182; upvalues: LogService (val)
    if not a1._httpResultConnection then
        if a1._additionHttpSetup then
            a1._additionHttpSetup()
        end

        a1._httpResultConnection = a1._httpResultSignal:connect(function(a1_2) -- Line: 188; upvalues: a1 (val)
            a1:addHttpEntry(a1_2)
            a1._httpEntryAdded:Fire(a1._httpSummaryTable, a1._httpSummaryCount, (a1:getSortedEntries()))
        end)
        a1:resetHttpEntryList()

        if not a1._isClient then
            a1._onHttpResultApprovedConnection = LogService.OnHttpResultApproved:connect(function(a1_2)
                -- Line: 200
                -- upvalues: LogService (upval), a1 (val)
                LogService:RequestHttpResultApproved()

                if a1_2 then
                    a1._onHttpResultApprovedConnection:Disconnect()

                    a1._onHttpResultApprovedConnection = nil
                end
            end)
            LogService:RequestServerHttpResult()
        end

        a1._isRunning = true
    end
end

function u50.stop(a1) -- Line: 213
    if a1._httpResultConnection then
        a1._httpResultConnection:Disconnect()

        a1._httpResultConnection = nil
    end

    a1._isRunning = false
end

return u50
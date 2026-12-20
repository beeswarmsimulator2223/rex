-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Memory.ClientMemoryData
-- Decompile time: 12.79 ms

local recursiveSort
local FFlagDevConsoleKeyCollisionFix = require(script.Parent.Flags.FFlagDevConsoleKeyCollisionFix)
local Signal = require(script.Parent.Parent.Parent.Signal)
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local MeshContentProvider = game:GetService("MeshContentProvider")
local KeyframeSequenceProvider = game:GetService("KeyframeSequenceProvider")
local Stats = game:GetService("Stats")
local StatsUtils = require(script.Parent.Parent.Parent.Parent.Stats.StatsUtils)
local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).MemoryFormatting.ChartHeaderNames
local u70 = tonumber((settings():GetFVariable("NewDevConsoleMaxGraphCount")))
local u71 = {}

u71[ChartHeaderNames[1]] = function(a1, a2) -- Line: 24
    return a1.name < a2.name
end

u71[ChartHeaderNames[2]] = function(a1, a2) -- Line: 27
    return a1.dataStats.dataSet:back().data < a2.dataStats.dataSet:back().data
end

local u76 = {}
u76.__index = u76

function u76.new() -- Line: 35; upvalues: u76 (val), Signal (val), ChartHeaderNames (val)
    local v1 = {}
    setmetatable(v1, u76)

    v1._pollingId = 0
    v1._totalMemory = 0
    v1._memoryData = {}
    v1._memoryDataSorted = {}
    v1._treeViewUpdatedSignal = Signal.new()
    v1._totalMemoryUpdated = Signal.new()
    v1._sortType = ChartHeaderNames[1]
    v1._isRunning = false
    v1._doGranularMemUpdate = {}
    v1._granularMemTable = {}

    return v1
end

local function GetMemoryPerformanceStatsItem() -- Line: 54; upvalues: Stats (val), StatsUtils (val)
    local PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")

    if not PerformanceStats then
        return nil
    end

    return (PerformanceStats:FindFirstChild(StatsUtils.StatNames[StatsUtils.StatType_Memory]))
end

local function fetchSoundMemoryData() -- Line: 65; upvalues: SoundService (val)
    local v1 = {}

    for k, v in pairs((SoundService:GetSoundMemoryData())) do
        table.insert(
            v1,
            {name = k, value = v}
        )
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 79
            return a2.value < a1.value
        end
    )

    return v1
end

local function fetchGraphicsTextureMemoryData() -- Line: 86; upvalues: Stats (val)
    local PaginatedMemoryByTexture = Stats:GetPaginatedMemoryByTexture(Enum.TextureQueryType.NonHumanoid, 0, 100)
    local PaginatedMemoryByTexture_2 = Stats:GetPaginatedMemoryByTexture(Enum.TextureQueryType.NonHumanoidOrphaned, 0, 100)
    local v1 = {}

    local function aggregateData(a1, a2) -- Line: 91
        local v1

        for i, v in ipairs(a2.Results) do
            v1 = v.MemoryInBytes / 1048576
            table.insert(
                a1,
                {name = v.TextureId, value = v1}
            )
        end
    end

    aggregateData(v1, PaginatedMemoryByTexture)
    aggregateData(v1, PaginatedMemoryByTexture_2)

    table.sort(
        v1,
        function(a1, a2) -- Line: 104
            return a2.value < a1.value
        end
    )

    return v1
end

local function fetchGraphicsTextureCharacterMemoryData()
    -- Line: 110
    -- upvalues: Stats (val), FFlagDevConsoleKeyCollisionFix (val)
    local v1
    local PaginatedMemoryByTexture = Stats:GetPaginatedMemoryByTexture(Enum.TextureQueryType.Humanoid, 0, 100)
    local PaginatedMemoryByTexture_2 = Stats:GetPaginatedMemoryByTexture(Enum.TextureQueryType.HumanoidOrphaned, 0, 100)
    local v2 = {}

    local function aggregateData(a1, a2) -- Line: 115; upvalues: FFlagDevConsoleKeyCollisionFix (upval)
        local v1, v2, v3, v4, v5, v6, v7

        for i, v in ipairs(a2.Results) do
            v6 = v.MemoryInBytes / 1048576
            v7 = {}
            v1 = {}

            for k, i2 in pairs(string.split(v.TextureId, " ")) do
                if string.sub(i2, 1, 2) == "T[" then
                    table.insert(v1, i2)
                end
            end

            v2 = {}

            for k2, j in pairs(v1) do
                v4 = string.split(j, ".mesh:")[2]
                v5 = string.find(v4, ":", 12)

                if v5 ~= nil then
                    v5 = v5 - 1
                end

                v2[(string.sub(v4, 1, v5))] = true
            end

            for k3, k4 in pairs(v2) do
                table.insert(
                    v7,
                    {name = k3}
                )
            end

            table.sort(
                v7,
                function(a1, a2) -- Line: 157
                    return a1.name < a2.name
                end
            )

            if not FFlagDevConsoleKeyCollisionFix then
                table.insert(
                    v8,
                    {name = "Composite Texture", value = v6, moreInfo = v7}
                )
            else
                v3 = {name = "Composite Texture", id = v.TextureId, value = v6, moreInfo = v7}
                table.insert(v8, v3)
            end
        end
    end

    aggregateData(v2, PaginatedMemoryByTexture)
    aggregateData(v2, PaginatedMemoryByTexture_2)

    return v2
end

local function fetchGraphicsMeshPartsMemoryData() -- Line: 184; upvalues: MeshContentProvider (val)
    local v1
    local v2 = {}

    for k, v in pairs((MeshContentProvider:getContentMemoryData())) do
        v1 = v / 1048576
        table.insert(
            v2,
            {name = k, value = v1}
        )
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 196
            return a2.value < a1.value
        end
    )

    return v2
end

local function fetchFuncAnimation() -- Line: 203; upvalues: KeyframeSequenceProvider (val)
    local v1
    local v2 = {}

    for k, v in pairs((KeyframeSequenceProvider:GetMemStats())) do
        v1 = v / 1048576
        table.insert(
            v2,
            {name = k, value = v1}
        )
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 215
            return a2.value < a1.value
        end
    )

    return v2
end

local function fetchFontMemoryData() -- Line: 222; upvalues: TextService (val)
    local v1 = {}

    for k, v in pairs((TextService:GetFontMemoryData())) do
        table.insert(
            v1,
            {name = k, value = v / 1048576}
        )
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 233
            return a2.value < a1.value
        end
    )

    return v1
end

function u76:updateCachedData(a2, a3) -- Line: 240
    if self._doGranularMemUpdate[a2] then
        self._doGranularMemUpdate[a2] = false
        self._granularMemTable[a2] = (a3())
    end
end

function u76.getAdditionalMemoryFunc(a1, a2)
    -- Line: 247
    -- upvalues: fetchSoundMemoryData (val), fetchGraphicsTextureMemoryData (val)
    -- upvalues: fetchGraphicsTextureCharacterMemoryData (val), fetchGraphicsMeshPartsMemoryData (val)
    -- upvalues: fetchFuncAnimation (val), fetchFontMemoryData (val)
    local u13 = nil

    if a2 == "Sounds" then
        u13 = fetchSoundMemoryData
    elseif a2 == "GraphicsTexture" then
        u13 = fetchGraphicsTextureMemoryData
    elseif a2 == "GraphicsTextureCharacter" then
        u13 = fetchGraphicsTextureCharacterMemoryData
    elseif a2 == "GraphicsMeshParts" then
        u13 = fetchGraphicsMeshPartsMemoryData
    elseif a2 ~= "csgDictionary" then
        if a2 == "Animation" then
            u13 = fetchFuncAnimation
        elseif a2 == "gui/FontData" and game:GetEngineFeature("TextServiceGetFontMemoryData") then
            u13 = fetchFontMemoryData
        end
    end

    if u13 then
        return function() -- Line: 269; upvalues: a1 (val), a2 (val), u13 (ref)
            a1:updateCachedData(a2, u13)
            return a1._granularMemTable[a2]
        end
    end

    return nil
end

function u76:recursiveUpdateEntry(a2, a3, a4)
    -- Line: 278
    -- upvalues: StatsUtils (val), CircularBuffer (val), u70 (val)
    local v1, v2, v3, v4, v5
    local v6 = StatsUtils.GetMemoryAnalyzerStatName(a4.DisplayName)
    local Value = a4:GetValue()
    local Children = a4:GetChildren()

    if a2[v6] then
        local v7
        local max = a2[v6].max
        local min = a2[v6].min
        v5 = {data = Value, time = self._lastUpdate}

        if a2[v6].additionalInfoFunc and a2[v6].dataSet:back().data ~= v5.data then
            self._doGranularMemUpdate[v6] = true
        end

        local v8 = a2[v6].dataSet:push_back(v5)

        if not v8 then
            v2, v1 = a2, self
        else
            v7 = a2[v6].dataSet:iterator()
            local v9 = v7:next()

            if max ~= v8.data then
                v2, v1 = a2, self
            else
                max = min
                v2, v1 = a2, self

                while v9 do
                    max = v9.data < max and max or v9.data
                    v9 = v7:next()
                end
            end

            if min == v8.data then
                min = max

                while v9 do
                    min = min < v9.data and min or v9.data
                    v9 = v7:next()
                end
            end
        end

        v7 = v2[v6]
        v7.max = max < Value and Value or max
        v7 = v2[v6]
        v7.min = min < Value and min or Value
    else
        v3 = CircularBuffer.new(u70)
        v3:push_back({data = Value, time = self._lastUpdate})

        v4 = {min = Value, max = Value, dataSet = v3}
        v5 = false

        if #Children > 0 then
            v5 = {}
        end

        v4.children = v5
        v5 = false

        if #Children > 0 then
            v5 = {}
        end

        v4.sortedChildren = v5
        a2[v6] = v4
        v4 = self:getAdditionalMemoryFunc(v6)

        if v4 then
            a2[v6].additionalInfoFunc = v4
            self._doGranularMemUpdate[v6] = true
        end

        table.insert(
            a3,
            {name = v6, dataStats = a2[v6]}
        )

        v2 = a2
    end

    v3 = v2[v6]
    v4 = {}

    for i, v in ipairs(Children) do
        v4[v.DisplayName] = true
        v1:recursiveUpdateEntry(v3.children, v3.sortedChildren, v)
    end

    if v3.children then
        for k, i2 in pairs(v3.children) do
            if v4[k] == nil then
                v3.children[k] = nil

                for i3, j in ipairs(v3.sortedChildren) do
                    if k == j.name then
                        table.remove(v3.sortedChildren, i3)
                        break
                    end
                end
            end
        end
    end
end

function u76.totalMemSignal(a1) -- Line: 392
    return a1._totalMemoryUpdated
end

function u76.treeUpdatedSignal(a1) -- Line: 396
    return a1._treeViewUpdatedSignal
end

function u76.getSortType(a1) -- Line: 400
    return a1._sortType
end

function recursiveSort(a1, a2) -- Line: 404; upvalues: recursiveSort (val)
    table.sort(a1, a2)

    for k, v in pairs(a1) do
        if v.dataStats.sortedChildren then
            recursiveSort(v.dataStats.sortedChildren, a2)
        end
    end
end

function u76.setSortType(a1, a2) -- Line: 413; upvalues: u71 (val), recursiveSort (val)
    if not u71[a2] then
        error(string.format("attempted to pass invalid sortType: %s", (tostring(a2))), 2)
        return
    end

    a1._sortType = a2
    recursiveSort(a1._memoryDataSorted, u71[a1._sortType])
end

function u76.getMemoryData(a1) -- Line: 423
    return a1._memoryDataSorted
end

function u76.isRunning(a1) -- Line: 427
    return a1._isRunning
end

function u76.start(a1) -- Line: 431; upvalues: Stats (val), StatsUtils (val)
    spawn(function() -- Line: 432; upvalues: a1 (val), Stats (upval), StatsUtils (upval)
        local PerformanceStats, v1
        a1._pollingId = a1._pollingId + 1
        local _pollingId = a1._pollingId
        a1._isRunning = true

        while _pollingId == a1._pollingId do
            PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")

            if not (if PerformanceStats then
                PerformanceStats:FindFirstChild(StatsUtils.StatNames[StatsUtils.StatType_Memory])
            else
                nil) then
                return
            end

            a1._lastUpdate = os.time()
            a1:recursiveUpdateEntry(a1._memoryData, a1._memoryDataSorted, v1)

            if a1._totalMemory ~= v1:getValue() then
                a1._totalMemory = v1:getValue()
                a1._totalMemoryUpdated:Fire(a1._totalMemory)
            end

            a1._treeViewUpdatedSignal:Fire(a1._memoryDataSorted)
            wait(3)
        end

        a1._isRunning = false
    end)
end

function u76.stop(a1) -- Line: 457
    a1._pollingId = a1._pollingId + 1
end

return u76
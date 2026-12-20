-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Memory.Memory.Common.MemoryTracker
-- Decompile time: 18.06 ms

local u5 = game:DefineFastInt("CorescriptMemoryPeriodSeconds", 30)
local FFlagEnableCorescriptMemoryTracker = require(script.Parent.Parent.Flags.FFlagEnableCorescriptMemoryTracker)
local u18 = game:DefineFastFlag("EnableMemorySnapshotCategories", false)
local Stats = game:GetService("Stats")
local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("Memory")).Parent
local DeviceTier = require(Parent.Devices).DeviceTier
local MemoryScope = require(script.Parent.MemoryScope)

local function GetMemoryPerformanceStatsItem() -- Line: 20; upvalues: Stats (val)
    local PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")

    if not PerformanceStats then
        return nil
    end

    return (PerformanceStats:FindFirstChild("Memory"))
end

local function GetChildValue(a1, a2) -- Line: 29; types: a1: userdata, a2: string?
    local v1

    if a2 == nil then
        return (tostring((a1:GetValue())))
    end

    local v2 = a1

    for i, v in ipairs(string.split(a2, "#")) do
        v1 = v2:FindFirstChild(v)

        if v1 and v1:IsA("StatsItem") then
            v2 = v1
            continue
        end

        return "-1"
    end

    return (tostring((v2:GetValue())))
end

local function GetLuaHeapMb() -- Line: 44
    local success, err = pcall(gcinfo)

    if success and err then
        return string.format("%.2f", err / 1024)
    end

    return "-1"
end

local function GetCorescriptMemory() -- Line: 52; upvalues: Stats (val)
    local PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")
    local v1 = if PerformanceStats then PerformanceStats:FindFirstChild("Memory") else nil

    if v1 then
        for i, j in v1:GetChildren() do
            if j:IsA("StatsItem") and j.DisplayName == "CoreScriptMemory" then
                return j:GetValue()
            end
        end
    end

    return nil
end

local u48 = {
    eventName = "CorescriptMemory",
    throttlingPercentage = 10000,
    description = "Memory consumption for corescript, in MB",
    links = "https://docs.google.com/document/d/1BEOgxPzSelCLEHdrHdD_8Kh4ssIcGLlndDXrLmIBNmk",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 7, 16},
}
local u55 = {
    eventName = "CorescriptSessionMaxMemory",
    throttlingPercentage = 10000,
    description = "Maximum memory consumption for corescript in the session, in MB",
    links = "https://docs.google.com/document/d/1BEOgxPzSelCLEHdrHdD_8Kh4ssIcGLlndDXrLmIBNmk",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 7, 16},
}
local u62 = {
    eventName = "CorescriptSessionAvgMemory",
    throttlingPercentage = 10000,
    description = "Average memory consumption for corescript in the session, in MB",
    links = "https://docs.google.com/document/d/1BEOgxPzSelCLEHdrHdD_8Kh4ssIcGLlndDXrLmIBNmk",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2026, 3, 4},
}
local u70 = {}
u70.__index = u70

function u70.new(a1, a2) -- Line: 120; upvalues: u70 (val); types: a1: string?
    return (setmetatable(
        {
            memoryMb = 0,
            maxMemoryMb = 0,
            avgMemoryMb = 0,
            sampleCount = 0,
            status = 2,
            context = a1,
            memoryScope = a2,
        },
        u70
    ))
end

function u70:start() -- Line: 135; upvalues: u5 (val), GetCorescriptMemory (val)
    self.status = 1
    self.loggingTask = task.delay(
        u5,
        function() -- Line: 137; upvalues: GetCorescriptMemory (upval), self (val)
            local v1 = GetCorescriptMemory()

            if v1 then
                self.maxMemoryMb = math.max(v1, self.maxMemoryMb)
                self.sampleCount = self.sampleCount + 1
                self.avgMemoryMb = self.avgMemoryMb
                    + (v1 - self.avgMemoryMb) / self.sampleCount

                self:report(self.context, v1)
            end

            if self.status == 1 then
                self:start()
            end
        end
    )
end

function u70.pause(a1) -- Line: 151
    if a1.loggingTask then
        task.cancel(a1.loggingTask)

        a1.loggingTask = nil
    end

    a1.status = 2
end

function u70.resume(a1) -- Line: 159
    if a1.status == 2 then
        a1:start()
    end
end

function u70.destroy(a1) -- Line: 165
    if a1.loggingTask then
        task.cancel(a1.loggingTask)

        a1.loggingTask = nil
    end

    a1.status = 3

    if 0 < a1.maxMemoryMb then
        a1:reportMaxMemoryUsed(a1.context, a1.maxMemoryMb)
    end

    if 0 < a1.sampleCount then
        a1:reportAvgMemoryUsed(a1.context, a1.avgMemoryMb)
    end
end

function u70:_buildCustomFields(a2) -- Line: 179; upvalues: DeviceTier (val); types: a2: string?
    return {
        deviceTier = DeviceTier.GetDeviceMemoryTier(),
        context = a2,
        memoryScope = self.memoryScope,
    }
end

function u70:report(a2, a3) -- Line: 187; upvalues: TelemetryService (val), u48 (val)
    TelemetryService:LogStat(
        u48,
        {customFields = self:_buildCustomFields(a2)},
        a3
    )
end

function u70:reportMaxMemoryUsed(a2, a3) -- Line: 191; upvalues: MemoryScope (val), TelemetryService (val), u55 (val)
    if self.memoryScope == MemoryScope.UniversalApp then
        return
    end

    TelemetryService:LogStat(
        u55,
        {customFields = self:_buildCustomFields(a2)},
        a3
    )
end

function u70:reportAvgMemoryUsed(a2, a3) -- Line: 202; upvalues: MemoryScope (val), TelemetryService (val), u62 (val)
    if self.memoryScope == MemoryScope.UniversalApp then
        return
    end

    TelemetryService:LogStat(
        u62,
        {customFields = self:_buildCustomFields(a2)},
        a3
    )
end

function u70.getSnapshot() -- Line: 213; upvalues: Stats (val), GetChildValue (val), u18 (val)
    local v1, v2
    local PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")

    if not (if PerformanceStats then PerformanceStats:FindFirstChild("Memory") else nil) then
        v2 = {}
        local success, err = pcall(gcinfo)
        v2.luaHeapMb = if not success then
            "-1"
        else
            if not err then "-1" else string.format("%.2f", err / 1024)

        return v2
    end

    v2 = {}
    local success_2, err_2 = pcall(gcinfo)
    v2.luaHeapMb = if not success_2 then
        "-1"
    else
        if not err_2 then "-1" else string.format("%.2f", err_2 / 1024)
    v2.totalMemory = tostring((v1:GetValue()))
    v2.coreMemory = GetChildValue(v1, "CoreMemory")
    v2.placeMemory = GetChildValue(v1, "PlaceMemory")
    v2.placeLuaHeap = GetChildValue(v1, "PlaceMemory#LuaHeap")
    v2.coreScriptMemory = GetChildValue(v1, "CoreScriptMemory")
    v2.untrackedMemory = GetChildValue(v1, "UntrackedMemory")

    if u18 then
        v2.placeInstances = GetChildValue(v1, "PlaceMemory#Instances")
        v2.placeSignals = GetChildValue(v1, "PlaceMemory#Signals")
        v2.placeScript = GetChildValue(v1, "PlaceMemory#Script")
        v2.placePhysicsCollision = GetChildValue(v1, "PlaceMemory#PhysicsCollision")
        v2.placeGraphicsSolidModels = GetChildValue(v1, "PlaceMemory#GraphicsSolidModels")
        v2.placeGraphicsMeshParts = GetChildValue(v1, "PlaceMemory#GraphicsMeshParts")
        v2.placeGraphicsParticles = GetChildValue(v1, "PlaceMemory#GraphicsParticles")
        v2.placeGraphicsTerrain = GetChildValue(v1, "PlaceMemory#GraphicsTerrain")
        v2.placeGraphicsTexture = GetChildValue(v1, "PlaceMemory#GraphicsTexture")
        v2.placeGraphicsTextureCharacter = GetChildValue(v1, "PlaceMemory#GraphicsTextureCharacter")
        v2.placeSounds = GetChildValue(v1, "PlaceMemory#Sounds")
        v2.placeTerrainVoxels = GetChildValue(v1, "PlaceMemory#TerrainVoxels")
        v2.placeGui = GetChildValue(v1, "PlaceMemory#Gui")
        v2.placeAnimation = GetChildValue(v1, "PlaceMemory#Animation")
        v2.placeNavigation = GetChildValue(v1, "PlaceMemory#Navigation")
        v2.coreRenderTarget = GetChildValue(v1, "CoreMemory#render/target")
        v2.coreRenderGpuGeomMgr = GetChildValue(v1, "CoreMemory#render/gpu_geom_mgr")
        v2.coreRenderTextureLocal = GetChildValue(v1, "CoreMemory#render/texture/local")
        v2.coreRenderFonts = GetChildValue(v1, "CoreMemory#render/fonts")
        v2.coreRenderLightgrid = GetChildValue(v1, "CoreMemory#render/lightgrid")
        v2.coreGuiFontData = GetChildValue(v1, "CoreMemory#gui/FontData")
        v2.coreRenderEnvmap = GetChildValue(v1, "CoreMemory#render/envmap")
        v2.coreRenderShader = GetChildValue(v1, "CoreMemory#render/shader")
        v2.coreRenderSystem = GetChildValue(v1, "CoreMemory#render/system")
        v2.coreDynamicTexture = GetChildValue(v1, "CoreMemory#dynamic/texture")
        v2.coreDynamicMesh = GetChildValue(v1, "CoreMemory#dynamic/mesh")
    end

    return v2
end

function u70.getLuaHeapOnly() -- Line: 296
    local v1 = {}
    local success, err = pcall(gcinfo)
    v1.luaHeapMb = if not success then
        "-1"
    else
        if not err then "-1" else string.format("%.2f", err / 1024)

    return v1
end

local u82 = nil

return function(a1, a2)
    -- Line: 302
    -- upvalues: FFlagEnableCorescriptMemoryTracker (val), u82 (ref), u70 (val)
    -- types: a1: string?
    if not FFlagEnableCorescriptMemoryTracker then
        return nil
    end

    if not u82 then
        u82 = u70.new(a1, a2)
    end

    return u82
end
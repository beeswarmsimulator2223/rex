-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsProfiler.CoreScriptsProfiler.CoreScriptsProfiler
-- Decompile time: 2.85 ms

local ScriptProfilerService = game:GetService("ScriptProfilerService")
local Players = game:GetService("Players")
local u10 = {}
u10.__index = u10

function u10.new(a1)
    -- Line: 37
    -- upvalues: u10 (val), Players (val), ScriptProfilerService (val)
    -- types: a1: function?
    local v1 = setmetatable(
        {},
        u10
    )
    v1._isProfiling = false
    v1._isClient = false
    v1._player = Players.LocalPlayer
    v1._connection = if not a1 then
        nil
    else
        ScriptProfilerService.OnNewData:Connect(function(a1_2, a2)
            -- Line: 45
            -- upvalues: a1 (val)
            -- types: a1_2: userdata?, a2: string
            local v1 = a1_2 ~= nil

            if a1 then
                a1(v1, a2)
            end
        end)

    return v1
end

function u10:ClientStart(a2) -- Line: 58; upvalues: ScriptProfilerService (val); types: self: table, a2: number?
    if self._isProfiling then
        return
    end

    ScriptProfilerService:ClientStart(self._player, a2 or 1000)

    self._isProfiling = true
    self._isClient = true
end

function u10:ClientStop() -- Line: 70; upvalues: ScriptProfilerService (val)
    if self._isProfiling and self._isClient then
        ScriptProfilerService:ClientStop(self._player)
        ScriptProfilerService:ClientRequestData(self._player)

        self._isProfiling = false
        self._isClient = false
    end
end

function u10:ServerStart(a2) -- Line: 82; upvalues: ScriptProfilerService (val); types: self: table, a2: number?
    if self._isProfiling then
        return
    end

    ScriptProfilerService:ServerStart(a2 or 1000)

    self._isProfiling = true
    self._isClient = false
end

function u10:ServerStop() -- Line: 94; upvalues: ScriptProfilerService (val)
    if self._isProfiling and not self._isClient then
        ScriptProfilerService:ServerStop()
        ScriptProfilerService:ServerRequestData()

        self._isProfiling = false
    end
end

function u10.IsProfiling(a1) -- Line: 105
    return a1._isProfiling
end

function u10:Disconnect() -- Line: 109
    if self._connection then
        self._connection:Disconnect()

        self._connection = nil
    end
end

return u10
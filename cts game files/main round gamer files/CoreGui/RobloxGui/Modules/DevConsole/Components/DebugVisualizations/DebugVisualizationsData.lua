-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DebugVisualizations.DebugVisualizationsData
-- Decompile time: 7.28 ms

local Signal = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).DebugVisualizationsFormatting.ChartHeaderNames
local DebugVisualizationsStaticContent = require(script.Parent.DebugVisualizationsStaticContent)
local u26 = game:DefineFastFlag("SlimDevConsole2", false)
local u32 = game:DefineFastFlag("SlimTintModeTelemetry", false)
local DebugVisualizationsTelemetry = require(script.Parent.DebugVisualizationsTelemetry)
local u38 = {}

u38[ChartHeaderNames[1]] = function(a1, a2) -- Line: 13
    return a1.name < a2.name
end

u38[ChartHeaderNames[2]] = function(a1, a2) -- Line: 16
    if a1.settingInfo.Value ~= a2.settingInfo.Value then
        return a1.settingInfo.Value
    end

    return a1.name < a2.name
end

u38[ChartHeaderNames[3]] = function(a1, a2) -- Line: 19
    if a1.settingInfo.Type ~= a2.settingInfo.Type then
        return a1.settingInfo.Type < a2.settingInfo.Type
    end

    return a1.name < a2.name
end

u38[ChartHeaderNames[4]] = function(a1, a2) -- Line: 24
    return a1.name < a2.name
end

local u47 = {}
u47.__index = u47

function u47.new() -- Line: 32; upvalues: u47 (val), Signal (val), ChartHeaderNames (val)
    local v1 = {}
    setmetatable(v1, u47)

    v1._visualizationsUpdated = Signal.new()
    v1._visualizationsData = {}
    v1._visualizationCounter = 0
    v1._sortedVisualizationData = {}
    v1._sortType = ChartHeaderNames[3]
    v1._isRunning = false

    return v1
end

function u47.setSortType(a1, a2) -- Line: 45; upvalues: u38 (val)
    if not u38[a2] then
        error(string.format("attempted to pass invalid sortType: %s", (tostring(a2))), 2)
        return
    end

    a1._sortType = a2
    table.sort(a1._sortedVisualizationData, u38[a1._sortType])
    a1._visualizationsUpdated:Fire(a1._sortedVisualizationData)
end

function u47.getSortType(a1) -- Line: 55
    return a1._sortType
end

function u47.Signal(a1) -- Line: 59
    return a1._visualizationsUpdated
end

function u47.getCurrentData(a1) -- Line: 63
    return a1._sortedVisualizationData
end

function u47:updateDebugVisualizationDataEntry(a2, a3) -- Line: 69
    if a3 == nil then
        self._visualizationsData[a2] = nil

        for k, v in pairs(self._sortedVisualizationData) do
            if v.name == a2 then
                table.remove(self._sortedVisualizationData, k)
                return
            end
        end

        return
    end

    if self._visualizationsData[a2] then
        self._visualizationsData[a2] = a3
        return
    end

    self._visualizationCounter = self._visualizationCounter + 1
    self._visualizationsData[a2] = a3

    table.insert(
        self._sortedVisualizationData,
        {
            name = a2,
            settingInfo = self._visualizationsData[a2],
            valueChangeCallback = function(a1, a2) -- Line: 85; upvalues: self (val)
                self:_toggleValue(a1, a2)
            end,
            counter = self._visualizationCounter,
        }
    )
end

function u47.isRunning(a1) -- Line: 96
    return a1._isRunning
end

function u47:_toggleValue(a2, a3)
    -- Line: 100
    -- upvalues: u26 (val), u32 (val), DebugVisualizationsTelemetry (val), u38 (val)
    if u26 then
        local v1 = self._visualizationsData[a2]

        if v1 and v1.Kind == "Dropdown" then
            local v2 = (settings()):GetService(v1.Service)
            v2[v1.Setter](v2, a3)

            v1.Value = a3

            if u32 and a2 == "SlimTintMode" then
                DebugVisualizationsTelemetry.logSlimTintModeSelected(a3)
            end

            table.sort(self._sortedVisualizationData, u38[self._sortType])
            self._visualizationsUpdated:Fire(self._sortedVisualizationData)

            return
        end
    end

    local Physics = settings().Physics

    if Physics[a2] ~= nil then
        if a3 and self._visualizationsData[a2].Type == "Box" then
            local v3

            for k, v in pairs(self._visualizationsData) do
                if v.Type == "Box" and Physics[v.Name] ~= nil then
                    Physics[v.Name] = false
                    v3 = self._visualizationsData[v.Name]
                    v3.Value = false
                end
            end
        end

        Physics[a2] = a3
        self._visualizationsData[a2].Value = a3

        table.sort(self._sortedVisualizationData, u38[self._sortType])
        self._visualizationsUpdated:Fire(self._sortedVisualizationData)
    end
end

function _constructInfo(a1, a2) -- Line: 136; upvalues: u26 (val)
    local v1 = nil
    local v2 = nil
    local v3 = nil

    if not u26 or a2.kind ~= "Dropdown" then
        local Physics = settings().Physics
        v1 = false

        if Physics[a1] ~= nil then
            v1 = Physics[a1]
        end
    else
        local success, err = pcall(function() -- Line: 142; upvalues: a2 (val)
            return (settings()):GetService(a2.service)
        end)

        if success and err then
            v1 = err[a2.getter](err)
            v3 = {}
            v2 = {}

            for i, v in ipairs((err:GetAvailableTintModes(Enum.SlimViewContext.Player, true))) do
                v3[i] = Enum.SlimTintMode[v]
                v2[i] = v
            end
        end
    end

    local v4 = ""

    for i2, i3 in ipairs(a2.tags) do
        v4 = v4 .. i3
        v4 = v4 .. (if i2 == #a2.tags then "" else ", ")
    end

    local v5 = {
        Name = a2.name,
        Value = v1,
        Type = a2.type,
        Kind = if not u26 then nil else a2.kind,
        Tags = a2.tags,
        Tagstring = v4,
        Description = a2.description,
        LearnMoreUrl = if not u26 then nil else a2.learnMoreUrl,
    }

    if u26 and a2.kind == "Dropdown" then
        v5.DropDownList = v2
        v5.EnumItems = v3
        v5.Service = a2.service
        v5.Setter = a2.setter
    end

    return v5
end

function u47.start(a1) -- Line: 190; upvalues: DebugVisualizationsStaticContent (val), u38 (val)
    local v1

    for k, v in pairs(DebugVisualizationsStaticContent) do
        v1 = _constructInfo(k, v)
        a1:updateDebugVisualizationDataEntry(k, v1)
    end

    table.sort(a1._sortedVisualizationData, u38[a1._sortType])

    a1._isRunning = true
end

function u47.stop(a1) -- Line: 198
    a1._isRunning = false
end

return u47
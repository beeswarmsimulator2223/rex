-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ActionBindings.ActionBindingsData
-- Decompile time: 5.05 ms

local ContextActionService = game:GetService("ContextActionService")
local Signal = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).ActionBindingsFormatting.ChartHeaderNames
local u21 = {}

u21[ChartHeaderNames[1]] = function(a1, a2) -- Line: 9
    return a1.counter < a2.counter
end

u21[ChartHeaderNames[2]] = function(a1, a2) -- Line: 12
    if a1.actionInfo.priorityLevel == a2.actionInfo.priorityLevel then
        return a1.counter < a2.counter
    end

    return a1.actionInfo.priorityLevel < a2.actionInfo.priorityLevel
end

u21[ChartHeaderNames[3]] = function(a1, a2) -- Line: 18
    if a1.actionInfo.isCore == a2.actionInfo.isCore then
        return a1.counter < a2.counter
    end

    return a1.actionInfo.isCore
end

u21[ChartHeaderNames[4]] = function(a1, a2) -- Line: 25
    return (a1.name:lower()) < a2.name:lower()
end

u21[ChartHeaderNames[5]] = function(a1, a2) -- Line: 28
    return (tostring(a1.actionInfo.inputTypes[1]))
        < tostring(a2.actionInfo.inputTypes[1])
end

local u32 = {}
u32.__index = u32

function u32.new() -- Line: 36; upvalues: u32 (val), Signal (val), ChartHeaderNames (val)
    local v1 = {}
    setmetatable(v1, u32)

    v1._bindingsUpdated = Signal.new()
    v1._bindingsData = {}
    v1._bindingCounter = 0
    v1._sortedBindingData = {}
    v1._sortType = ChartHeaderNames[1]
    v1._isRunning = false

    return v1
end

function u32.setSortType(a1, a2) -- Line: 49; upvalues: u21 (val)
    if not u21[a2] then
        error(string.format("attempted to pass invalid sortType: %s", (tostring(a2))), 2)
        return
    end

    a1._sortType = a2
    table.sort(a1._sortedBindingData, u21[a1._sortType])
    a1._bindingsUpdated:Fire(a1._sortedBindingData)
end

function u32.getSortType(a1) -- Line: 59
    return a1._sortType
end

function u32.Signal(a1) -- Line: 63
    return a1._bindingsUpdated
end

function u32.getCurrentData(a1) -- Line: 67
    return a1._sortedBindingData
end

function u32:updateBindingDataEntry(a2, a3) -- Line: 73
    if a3 == nil then
        self._bindingsData[a2] = nil

        for k, v in pairs(self._sortedBindingData) do
            if v.name == a2 then
                table.remove(self._sortedBindingData, k)
                return
            end
        end

        return
    end

    if self._bindingsData[a2] then
        self._bindingsData[a2] = a3
        return
    end

    self._bindingCounter = self._bindingCounter + 1
    self._bindingsData[a2] = a3

    table.insert(
        self._sortedBindingData,
        {
            name = a2,
            actionInfo = self._bindingsData[a2],
            counter = self._bindingCounter,
        }
    )
end

function u32.isRunning(a1) -- Line: 98
    return a1._isRunning
end

function u32.start(a1) -- Line: 102; upvalues: ContextActionService (val)
    for k, v in pairs((ContextActionService:GetAllBoundActionInfo())) do
        v.isCore = false
        a1:updateBindingDataEntry(k, v)
    end

    for k2, i in pairs((ContextActionService:GetAllBoundCoreActionInfo())) do
        i.isCore = true
        a1:updateBindingDataEntry(k2, i)
    end

    if not a1._actionChangedConnection then
        a1._actionChangedConnection = ContextActionService.BoundActionChanged:connect(function(a1_2, a2, a3)
            -- Line: 117
            -- upvalues: a1 (val)
            a1:updateBindingDataEntry(a1_2, nil)
            a1:updateBindingDataEntry(a2, a3)
            a1._bindingsUpdated:Fire(a1._sortedBindingData)
        end)
    end

    if not a1._actionAddedConnection then
        a1._actionAddedConnection = ContextActionService.BoundActionAdded:connect(function(a1_2, a2, a3, a4)
            -- Line: 126
            -- upvalues: a1 (val)
            a3.isCore = a4
            a1:updateBindingDataEntry(a1_2, a3)
            a1._bindingsUpdated:Fire(a1._sortedBindingData)
        end)
    end

    if not a1._actionRemovedConnection then
        a1._actionRemovedConnection = ContextActionService.BoundActionRemoved:connect(function(a1_2, a2, a3)
            -- Line: 135
            -- upvalues: a1 (val)
            a1:updateBindingDataEntry(a1_2, nil)
            a1._bindingsUpdated:Fire(a1._sortedBindingData)
        end)
    end

    a1._isRunning = true
end

function u32.stop(a1) -- Line: 143
    if a1.actionChangedConnector then
        a1.actionChangedConnector:Disconnect()

        a1.actionChangedConnector = nil
    end

    if a1.actionAddedConnector then
        a1.actionAddedConnector:Disconnect()

        a1.actionAddedConnector = nil
    end

    if a1.actionRemovedConnector then
        a1.actionRemovedConnector:Disconnect()

        a1.actionRemovedConnector = nil
    end

    a1._isRunning = false
end

return u32
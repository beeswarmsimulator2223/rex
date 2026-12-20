-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.ErrorQueue
-- Decompile time: 5.71 ms

local Parent = script.Parent.Parent
local RunService = game:GetService("RunService")
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local u14 = {}
u14.__index = u14
local u34 = t.tuple(
    t.callback,
    t.optional(
        t.strictInterface({
            queueTimeLimit = t.optional(t.numberPositive),
            queueErrorLimit = t.optional(t.numberPositive),
            queueKeyLimit = t.optional(t.numberPositive),
            flushImmediately = t.optional(t.boolean),
        })
    )
)

function u14.new(a1, a2) -- Line: 57; upvalues: u34 (val), u14 (val); types: a1: function, a2: table?
    assert((u34(a1, a2)))

    local v1 = a2 or {}
    local v2 = {
        _totalErrorCount = 0,
        _totalKeyCount = 0,
        _runningTime = 0,
        _reportMethod = a1,
        _queueTimeLimit = v1.queueTimeLimit or 30,
        _queueErrorLimit = v1.queueErrorLimit or 30,
        _queueKeyLimit = v1.queueKeyLimit or 10,
        _flushImmediately = v1.flushImmediately == true,
        _errors = {},
    }

    setmetatable(v2, u14)

    return v2
end

function u14.hasError(a1, a2) -- Line: 84; types: a1: table, a2: string
    if type(a2) == "string" and a2 ~= "" then
        return a1._errors[a2] ~= nil
    end

    return false
end

function u14.addError(a1, a2, a3) -- Line: 92; types: a1: table, a2: string
    if type(a2) == "string" and a2 ~= "" then
        if a1._errors[a2] then
            local v1 = a1._errors[a2]
            v1.count = a1._errors[a2].count + 1
        else
            a1._errors[a2] = {count = 1, data = a3}
            a1._totalKeyCount = a1._totalKeyCount + 1
        end

        a1._totalErrorCount = a1._totalErrorCount + 1

        if a1:isReadyToReport() then
            a1:reportAllErrors()
        end
    end
end

function u14:isReadyToReport() -- Line: 116
    local v1 = true

    if not (self._queueKeyLimit <= self._totalKeyCount) then
        v1 = true

        if not (self._queueErrorLimit <= self._totalErrorCount) then
            v1 = false

            if 0 < self._totalErrorCount then
                v1 = self._queueTimeLimit <= self._runningTime
            end
        end
    end

    return v1
end

function u14:reportAllErrors() -- Line: 122; upvalues: Cryo (val)
    local v1 = Cryo.Dictionary.join(
        self._errors,
        {}
    )
    self._errors = {}
    self._totalErrorCount = 0
    self._totalKeyCount = 0
    self._runningTime = 0

    for k, v in pairs(v1) do
        self._reportMethod(k, v.data, v.count)
    end
end

function u14:_onRenderStep(a2) -- Line: 137; types: self: table, a2: number
    self._runningTime = self._runningTime + a2

    if self:isReadyToReport() then
        self:reportAllErrors()
    end
end

function u14.startTimer(a1) -- Line: 145; upvalues: RunService (val)
    if a1._renderSteppedConnection == nil then
        a1._runningTime = if not a1._flushImmediately then 0 else a1._queueTimeLimit
        a1._renderSteppedConnection = RunService.RenderStepped:Connect(function(a1_2) -- Line: 149; upvalues: a1 (val)
            a1:_onRenderStep(a1_2)
        end)
    end
end

function u14.stopTimer(a1) -- Line: 155
    if a1._renderSteppedConnection ~= nil then
        a1._renderSteppedConnection:Disconnect()

        a1._runningTime = 0
        a1._renderSteppedConnection = nil
    end
end

return u14
-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.createSingleMotor
-- Decompile time: 3.57 ms

local RunService = game:GetService("RunService")
local createSignal = require(script.Parent.createSignal)
local u10 = {prototype = {}}
u10.__index = u10.prototype

function u10.prototype:start() -- Line: 28; upvalues: RunService (val)
    if self.__running then
        return
    end

    self.__connection = RunService.Heartbeat:Connect(function(a1) -- Line: 33; upvalues: self (val)
        self:step(a1)
    end)
    self.__running = true
end

function u10.prototype:stop() -- Line: 40
    if self.__connection ~= nil then
        self.__connection:Disconnect()
    end

    self.__running = false
end

function u10.prototype:step(a2) -- Line: 48
    assert(typeof(a2) == "number")

    if self.__state.complete or self.__goal == nil then
        return
    end

    local v1 = self.__goal:step(self.__state, a2)

    if v1 ~= nil then
        self.__state = v1
    end

    self.__onStep:fire(self.__state.value)

    if self.__state.complete and self.__running then
        self:stop()
        self.__onComplete:fire(self.__state.value)
    end
end

function u10.prototype.setGoal(a1, a2) -- Line: 73
    a1.__goal = a2
    a1.__state.complete = false

    a1:start()
end

function u10.prototype.onStep(a1, a2) -- Line: 79
    assert(typeof(a2) == "function")
    return a1.__onStep:subscribe(a2)
end

function u10.prototype.onComplete(a1, a2) -- Line: 85
    assert(typeof(a2) == "function")
    return a1.__onComplete:subscribe(a2)
end

function u10.prototype.destroy(a1) -- Line: 91
    a1:stop()
end

return function(a1) -- Line: 9; upvalues: createSignal (val), u10 (val)
    assert(typeof(a1) == "number")

    local v1 = {
        __running = false,
        __state = {complete = true, value = a1},
        __onComplete = createSignal(),
        __onStep = createSignal(),
    }
    setmetatable(v1, u10)

    return v1
end
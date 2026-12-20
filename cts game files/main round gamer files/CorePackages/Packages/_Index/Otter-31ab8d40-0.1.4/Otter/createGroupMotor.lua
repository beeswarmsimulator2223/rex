-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.createGroupMotor
-- Decompile time: 5.19 ms

local RunService = game:GetService("RunService")
local assign = require(script.Parent.assign)
local createSignal = require(script.Parent.createSignal)
local u15 = {prototype = {}}
u15.__index = u15.prototype

function u15.prototype:start() -- Line: 36; upvalues: RunService (val)
    if self.__running then
        return
    end

    self.__connection = RunService.Heartbeat:Connect(function(a1) -- Line: 41; upvalues: self (val)
        self:step(a1)
    end)
    self.__running = true
end

function u15.prototype:stop() -- Line: 48
    if self.__connection ~= nil then
        self.__connection:Disconnect()

        self.__running = false
    end
end

function u15.prototype:step(a2) -- Line: 55
    local v1, v2
    assert(typeof(a2) == "number")

    if self.__allComplete then
        return
    end

    local v3 = true
    local v4 = {}
    local v5, v6 = self, a2

    for k, v in pairs(self.__states) do
        if not v.complete then
            v2 = v5.__goals[k]

            if v2 == nil then
                v.complete = true
            else
                v1 = v2:step(v, v6)

                if v1 ~= nil then
                    v = v1
                    v5.__states[k] = v1
                end
            end

            if not v.complete then
                v3 = false
            end
        end

        v4[k] = v.value
    end

    local __allComplete = v5.__allComplete
    v5.__allComplete = v3

    v5.__onStep:fire(v4)

    if v5.__allComplete and not __allComplete and v5.__running then
        v5:stop()
        v5.__onComplete:fire(v4)
    end
end

function u15.prototype.setGoal(a1, a2) -- Line: 102; upvalues: assign (val)
    local v1
    assert(typeof(a2) == "table")

    a1.__goals = assign(
        {},
        a1.__goals,
        a2
    )
    local v2 = a1

    for k in pairs(a2) do
        v1 = v2.__states[k]

        if v1 == nil then
            error(("Cannot set goal for the value %s because it doesn't exist"):format((tostring(k))), 2)
        end

        v1.complete = false
    end

    v2.__allComplete = false
    v2:start()
end

function u15.prototype.onStep(a1, a2) -- Line: 121
    assert(typeof(a2) == "function")
    return a1.__onStep:subscribe(a2)
end

function u15.prototype.onComplete(a1, a2) -- Line: 127
    assert(typeof(a2) == "function")
    return a1.__onComplete:subscribe(a2)
end

function u15.prototype.destroy(a1) -- Line: 133
    a1:stop()
end

return function(a1) -- Line: 10; upvalues: createSignal (val), u15 (val)
    assert(typeof(a1) == "table")

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = {complete = true, value = v}
    end

    local v2 = {
        __allComplete = true,
        __running = false,
        __goals = {},
        __states = v1,
        __onComplete = createSignal(),
        __onStep = createSignal(),
    }
    setmetatable(v2, u15)

    return v2
end
-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter.createGroupMotor
-- Decompile time: 4.37 ms

local Parent = script.Parent.Parent
local Object = require(Parent.Collections).Object
local createSignal = (require(Parent.Signal)).createSignal
local AnimationStepSignal = require(script.Parent.AnimationStepSignal)

require(script.Parent.types)

local u21 = {}
u21.__index = u21

function u21:start(a2) -- Line: 82; upvalues: AnimationStepSignal (val); types: self: table, a2: boolean
    if self.__running then
        return
    end

    self.__connection = AnimationStepSignal:Connect(function(a1) -- Line: 87; upvalues: self (val)
        self:step(a1)
    end)
    self.__running = true

    if a2 then
        self:step(0)
    end
end

function u21:stop() -- Line: 98
    if self.__connection ~= nil then
        self.__connection:Disconnect()

        self.__running = false
    end
end

function u21:step(a2) -- Line: 105; types: self: table, a2: number
    local v1, v2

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
                v1 = v2.step(v, v6)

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

    v5.__fireOnStep(v4)

    if v5.__allComplete and not __allComplete and v5.__running then
        v5:stop()
        v5.__fireOnComplete(v4)
    end
end

function u21.setGoal(a1, a2) -- Line: 150; upvalues: Object (val); types: a1: table, a2: table
    local v1
    a1.__goals = Object.assign(
        {},
        a1.__goals,
        a2
    )
    local v2 = false
    local v3 = {}
    local v4 = a1

    for k, v in pairs(a2) do
        v1 = v4.__states[k]

        if v.startingValue then
            v2 = true
            v1.value = v.startingValue

            if v1.initialValue then
                v1.initialValue = v.startingValue
            end
        end

        v3[k] = v1.value

        if v1 == nil then
            error(("Cannot set goal for the value %s because it doesn't exist"):format((tostring(k))), 2)
        end

        v1.complete = false
    end

    v4.__allComplete = false
    v4:start(v2)
end

function u21.onStep(a1, a2) -- Line: 177
    local u6 = a1.__onStep:subscribe(a2)
    return function() -- Line: 180; upvalues: u6 (val)
        u6:unsubscribe()
    end
end

function u21.onComplete(a1, a2) -- Line: 185
    local u6 = a1.__onComplete:subscribe(a2)
    return function() -- Line: 188; upvalues: u6 (val)
        u6:unsubscribe()
    end
end

function u21.destroy(a1) -- Line: 193
    a1:stop()
end

return function(a1) -- Line: 53; upvalues: createSignal (val), u21 (val); types: a1: table
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = {complete = true, value = v}
    end

    local v2, v3 = createSignal()
    local v4, v5 = createSignal()
    local v6 = {
        __allComplete = true,
        __running = false,
        __goals = {},
        __states = v1,
        __onComplete = v2,
        __fireOnComplete = v3,
        __onStep = v4,
        __fireOnStep = v5,
    }

    setmetatable(v6, u21)

    return v6
end
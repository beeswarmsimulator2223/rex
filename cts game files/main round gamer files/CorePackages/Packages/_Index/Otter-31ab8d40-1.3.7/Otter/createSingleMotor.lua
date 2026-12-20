-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter.createSingleMotor
-- Decompile time: 3.76 ms

local Parent_2 = script.Parent.Parent
local createSignal = (require(Parent_2.Signal)).createSignal
local AnimationStepSignal = require(script.Parent.AnimationStepSignal)

require(script.Parent.types)

local u17 = {}
u17.__index = u17

function u17:start() -- Line: 63; upvalues: AnimationStepSignal (val)
    if self.__running then
        return
    end

    self.__connection = AnimationStepSignal:Connect(function(a1) -- Line: 68; upvalues: self (val)
        self:step(a1)
    end)
    self.__running = true

    if self.__goal and self.__goal.startingValue then
        self.__state.value = self.__goal.startingValue

        if self.__state.initialValue then
            self.__state.initialValue = self.__goal.startingValue
        end

        self:step(0)
    end
end

function u17:stop() -- Line: 83
    if self.__connection ~= nil then
        self.__connection:Disconnect()
    end

    self.__running = false
end

function u17:step(a2) -- Line: 91; types: self: table, a2: number
    if self.__state.complete or self.__goal == nil then
        return
    end

    local v1 = self.__goal.step(self.__state, a2)

    if v1 ~= nil then
        self.__state = v1
    end

    self.__fireOnStep(self.__state.value)

    if self.__state.complete and self.__running then
        self:stop()
        self.__fireOnComplete(self.__state.value)
    end
end

function u17.setGoal(a1, a2) -- Line: 114
    a1.__goal = a2
    a1.__state.complete = false

    a1:start()
end

function u17.onStep(a1, a2) -- Line: 120
    local u6 = a1.__onStep:subscribe(a2)
    return function() -- Line: 123; upvalues: u6 (val)
        u6:unsubscribe()
    end
end

function u17.onComplete(a1, a2) -- Line: 128
    local u6 = a1.__onComplete:subscribe(a2)
    return function() -- Line: 131; upvalues: u6 (val)
        u6:unsubscribe()
    end
end

function u17.destroy(a1) -- Line: 136
    a1:stop()
end

return function(a1) -- Line: 41; upvalues: createSignal (val), u17 (val)
    local v1, v2 = createSignal()
    local v3, v4 = createSignal()
    local v5 = {
        __running = false,
        __state = {complete = true, value = a1},
        __onComplete = v1,
        __fireOnComplete = v2,
        __onStep = v3,
        __fireOnStep = v4,
    }

    setmetatable(v5, u17)

    return v5
end
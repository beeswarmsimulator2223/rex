-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderDirectionalInput
-- Decompile time: 8.74 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Services = require(Foundation.Utility.Wrappers.Services)
local SliderStepDirection = require(script.Parent.SliderStepDirection)
local calculateAdjacentStepValue = require(script.Parent.calculateAdjacentStepValue)
local constants = require(script.Parent.constants)

local function getStepSignForKeyCode(a1, a2) -- Line: 25; upvalues: constants (val); types: a2: boolean
    local v1

    if table.find(constants.stepIncrement[if not a2 then "horizontal" else "vertical"], a1) then
        return 1
    end

    if table.find(constants.stepDecrement[v1], a1) then
        return -1
    end

    return nil
end

local function isExitKey(a1) -- Line: 35; upvalues: constants (val)
    return table.find(constants.exit, a1) ~= nil
end

local function getRepeatInterval(a1, a2) -- Line: 39; types: a1: number, a2: number?
    if a2 ~= nil and a2 > 0 then
        return 0.1
    end

    if a1 >= 15 then
        return 0.03
    end

    if a1 >= 5 then
        return 0.06
    end

    return 0.1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 58
    -- upvalues: React (val), SliderStepDirection (val), calculateAdjacentStepValue (val), constants (val)
    -- upvalues: Services (val)
    -- types: a1: boolean, a2: number?, a3: userdata, a4: boolean, a5: table
    local u8 = React.useRef({step = a2, range = a3, handlers = a5})
    u8.current = {step = a2, range = a3, handlers = a5}
    local v1 = {a1, a4}

    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: a1 (val), u8 (val), SliderStepDirection (upval), calculateAdjacentStepValue (upval)
            -- upvalues: constants (upval), a4 (val), Services (upval)
            if not a1 then
                return
            end

            local u1 = nil
            local u2 = 0
            local u3 = nil
            local u4 = 0
            local u5 = 0

            local function performStep(a1)
                -- Line: 88
                -- upvalues: u8 (upval), SliderStepDirection (upval), calculateAdjacentStepValue (upval)
                -- types: a1: number
                local current = u8.current
                local Increment = if not (a1 > 0) then
                    SliderStepDirection.Decrement
                else
                    SliderStepDirection.Increment

                current.handlers.onStep(calculateAdjacentStepValue(current.handlers.getValue(), Increment, current.range, current.step))
            end

            local function stopStepping(a1)
                -- Line: 98
                -- upvalues: u1 (ref), u2 (ref), u3 (ref)
                -- types: a1: userdata?
                if a1 ~= nil and a1 ~= u1 then
                    return
                end

                u1 = nil
                u2 = 0

                if u3 then
                    task.cancel(u3)

                    u3 = nil
                end
            end

            local function startStepping(a1, a2)
                -- Line: 110
                -- upvalues: u1 (ref), u2 (ref), u3 (ref), u8 (upval), SliderStepDirection (upval)
                -- upvalues: calculateAdjacentStepValue (upval)
                -- types: a1: userdata, a2: number
                if a1 == u1 and a2 == u2 then
                    return
                end

                u1 = nil
                u2 = 0

                if u3 then
                    task.cancel(u3)

                    u3 = nil
                end

                u1 = a1
                u2 = a2
                local current = u8.current
                local Increment = if not (a2 > 0) then
                    SliderStepDirection.Decrement
                else
                    SliderStepDirection.Increment

                current.handlers.onStep(calculateAdjacentStepValue(current.handlers.getValue(), Increment, current.range, current.step))

                u3 = task.spawn(function()
                    -- Line: 121
                    -- upvalues: u1 (upval), a1 (val), u2 (upval), a2 (val), u8 (upval), SliderStepDirection (upval)
                    -- upvalues: calculateAdjacentStepValue (upval)
                    local Increment, current, step, wait
                    task.wait(0.4)

                    local v1 = 0

                    while u1 == a1 do
                        if u2 ~= a2 then
                            break
                        end

                        current = u8.current
                        Increment = if not (a2 > 0) then
                            SliderStepDirection.Decrement
                        else
                            SliderStepDirection.Increment

                        current.handlers.onStep(calculateAdjacentStepValue(current.handlers.getValue(), Increment, current.range, current.step))

                        v1 = v1 + 1
                        wait = task.wait
                        step = u8.current.step

                        wait(if step == nil then if not (v1 >= 15) then if not (v1 >= 5) then 0.1 else 0.06 else 0.03 else if not (step > 0) then if not (v1 >= 15) then if not (v1 >= 5) then 0.1 else 0.06 else 0.03 else 0.1)
                    end
                end)
            end

            local function evaluateInput(a1)
                -- Line: 135
                -- upvalues: constants (upval), u8 (upval), a4 (upval), startStepping (val), u4 (ref), u5 (ref)
                -- upvalues: u1 (ref), u2 (ref), u3 (ref)
                -- types: a1: userdata
                local KeyCode = a1.KeyCode

                if table.find(constants.exit, KeyCode) ~= nil then
                    u8.current.handlers.onExit()
                    return
                end

                local KeyCode_2 = a1.KeyCode
                local v1 = if not a4 then "horizontal" else "vertical"
                local v2 = if not table.find(constants.stepIncrement[v1], KeyCode_2) then
                    if not table.find(constants.stepDecrement[v1], KeyCode_2) then nil else -1
                else
                    1

                if v2 then
                    startStepping(a1, v2)
                    return
                end

                if table.find(constants.analogStep, a1.KeyCode) then
                    local v3 = math.abs(if not a4 then a1.Position.X else a1.Position.Y)

                    if constants.thumbstickDeadzone <= v3 then
                        local Y
                        v3 = if not (Y > 0) then -1 else 1
                        v1 = false

                        if u4 ~= 0 then
                            v1 = v3 ~= u4
                        end

                        u5 = if not v1 then 0 else u5 + 1

                        if v1 and u5 < 3 then
                            if a1 ~= nil and a1 ~= u1 then
                                return
                            end

                            u1 = nil
                            u2 = 0

                            if not u3 then
                                return
                            end

                            task.cancel(u3)

                            u3 = nil

                            return
                        end

                        u4 = v3
                        startStepping(a1, v3)

                        return
                    end

                    u4 = 0
                    u5 = 0

                    if a1 ~= nil and a1 ~= u1 then
                        return
                    end

                    u1 = nil
                    u2 = 0

                    if u3 then
                        task.cancel(u3)

                        u3 = nil
                    end
                end
            end

            local u11 = {}
            local v1 = Services.UserInputService.InputBegan:Connect(evaluateInput)
            local v2 = Services.UserInputService.InputChanged:Connect(evaluateInput)
            u11[1] = v1
            u11[2] = v2
            u11[3] = Services.UserInputService.InputEnded:Connect(function(a1)
                -- Line: 168
                -- upvalues: constants (upval), u4 (ref), u5 (ref), u1 (ref), u2 (ref), u3 (ref)
                -- types: a1: userdata
                if table.find(constants.analogStep, a1.KeyCode) then
                    u4 = 0
                    u5 = 0
                end

                if a1 ~= nil and a1 ~= u1 then
                    return
                end

                u1 = nil
                u2 = 0

                if u3 then
                    task.cancel(u3)

                    u3 = nil
                end
            end)

            return function() -- Line: 182; upvalues: u1 (ref), u2 (ref), u3 (ref), u11 (val)
                u1 = nil
                u2 = 0

                if u3 then
                    task.cancel(u3)

                    u3 = nil
                end

                for i, j in u11 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )
end
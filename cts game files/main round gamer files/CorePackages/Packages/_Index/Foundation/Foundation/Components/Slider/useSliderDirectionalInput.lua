-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Slider.useSliderDirectionalInput
-- Decompile time: 11.22 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Services = require(Foundation.Utility.Wrappers.Services)
local SliderStepDirection = require(Foundation.Components.InternalSlider.SliderStepDirection)
local SliderStepSize = require(Foundation.Components.InternalSlider.SliderStepSize)
local Flags = require(Foundation.Utility.Flags)
local calculateAdjacentStepValue = require(Foundation.Components.InternalSlider.calculateAdjacentStepValue)
local calculateDirectionalStepValue = require(script.Parent.calculateDirectionalStepValue)
local constants = require(Foundation.Components.InternalSlider.constants)

local function getStepForKeyCode(a1, a2)
    -- Line: 33
    -- upvalues: Flags (val), constants (val), SliderStepSize (val)
    -- types: a2: boolean
    local v1

    if not Flags.FoundationSliderCapture then
        if table.find(constants.coarseIncrement, a1) then
            return {sign = 1, size = SliderStepSize.Page}
        end

        if table.find(constants.coarseDecrement, a1) then
            return {sign = -1, size = SliderStepSize.Page}
        end
    end

    if table.find(constants.stepIncrement[if not a2 then "horizontal" else "vertical"], a1) then
        return {sign = 1, size = SliderStepSize.Step}
    end

    if table.find(constants.stepDecrement[v1], a1) then
        return {sign = -1, size = SliderStepSize.Step}
    end

    return nil
end

local function isExitKey(a1) -- Line: 52; upvalues: constants (val)
    return table.find(constants.exit, a1) ~= nil
end

local function getRepeatInterval(a1, a2) -- Line: 56; upvalues: Flags (val); types: a1: number, a2: number?
    if not Flags.FoundationSliderCapture then
        return 0.1
    end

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
    -- Line: 73
    -- upvalues: React (val), SliderStepSize (val), SliderStepDirection (val), Flags (val)
    -- upvalues: calculateAdjacentStepValue (val), calculateDirectionalStepValue (val), constants (val)
    -- upvalues: getStepForKeyCode (val), Services (val)
    -- types: a1: boolean, a2: number?, a3: userdata, a4: boolean, a5: table
    local u8 = React.useRef({step = a2, range = a3, handlers = a5})
    u8.current = {step = a2, range = a3, handlers = a5}
    local v1 = {a1, a4}

    React.useEffect(
        function()
            -- Line: 92
            -- upvalues: a1 (val), SliderStepSize (upval), u8 (val), SliderStepDirection (upval), Flags (upval)
            -- upvalues: calculateAdjacentStepValue (upval), calculateDirectionalStepValue (upval), constants (upval)
            -- upvalues: getStepForKeyCode (upval), a4 (val), Services (upval)
            if not a1 then
                return
            end

            local u1 = nil
            local u2 = 0
            local Step = SliderStepSize.Step
            local u5 = nil
            local u6 = 0
            local u7 = 0

            local function performStep(a1, a2)
                -- Line: 104
                -- upvalues: u8 (upval), SliderStepDirection (upval), Flags (upval), calculateAdjacentStepValue (upval)
                -- upvalues: calculateDirectionalStepValue (upval)
                -- types: a1: number
                local current = u8.current
                local Increment = if not (a1 > 0) then
                    SliderStepDirection.Decrement
                else
                    SliderStepDirection.Increment

                current.handlers.onStep(if not Flags.FoundationSliderCapture then calculateDirectionalStepValue(current.handlers.getValue(), Increment, current.range, current.step, a2) else calculateAdjacentStepValue(current.handlers.getValue(), Increment, current.range, current.step, a2))
            end

            local function stopStepping(a1)
                -- Line: 128
                -- upvalues: u1 (ref), u2 (ref), u5 (ref)
                -- types: a1: userdata?
                if a1 ~= nil and a1 ~= u1 then
                    return
                end

                u1 = nil
                u2 = 0

                if u5 then
                    task.cancel(u5)

                    u5 = nil
                end
            end

            local function startStepping(a1, a2, a3)
                -- Line: 140
                -- upvalues: u1 (ref), u2 (ref), Step (ref), u5 (ref), performStep (val), u8 (upval), Flags (upval)
                -- types: a1: userdata, a2: number
                if a1 == u1 and a2 == u2 and a3 == Step then
                    return
                end

                u1 = nil
                u2 = 0

                if u5 then
                    task.cancel(u5)

                    u5 = nil
                end

                u1 = a1
                u2 = a2
                Step = a3

                performStep(a2, a3)

                u5 = task.spawn(function()
                    -- Line: 152
                    -- upvalues: u1 (upval), a1 (val), u2 (upval), a2 (val), Step (upval), a3 (val), performStep (upval)
                    -- upvalues: u8 (upval), Flags (upval)
                    local step, wait
                    task.wait(0.4)

                    local v1 = 0

                    while u1 == a1 do
                        if u2 ~= a2 or Step ~= a3 then
                            break
                        end

                        performStep(a2, a3)

                        v1 = v1 + 1
                        wait = task.wait
                        step = u8.current.step

                        wait(if not Flags.FoundationSliderCapture then 0.1 else if step == nil then if not (v1 >= 15) then if not (v1 >= 5) then 0.1 else 0.06 else 0.03 else if not (step > 0) then if not (v1 >= 15) then if not (v1 >= 5) then 0.1 else 0.06 else 0.03 else 0.1)
                    end
                end)
            end

            local function evaluateInput(a1)
                -- Line: 166
                -- upvalues: Flags (upval), constants (upval), u8 (upval), getStepForKeyCode (upval), a4 (upval)
                -- upvalues: startStepping (val), u6 (ref), u7 (ref), u1 (ref), u2 (ref), u5 (ref)
                -- upvalues: SliderStepSize (upval)
                -- types: a1: userdata
                if Flags.FoundationSliderCapture then
                    local KeyCode = a1.KeyCode

                    if table.find(constants.exit, KeyCode) ~= nil then
                        local onExit = u8.current.handlers.onExit

                        if onExit then
                            onExit()
                        end

                        return
                    end
                end

                local v1 = getStepForKeyCode(a1.KeyCode, a4)

                if v1 then
                    startStepping(a1, v1.sign, v1.size)
                    return
                end

                if table.find(constants.analogStep, a1.KeyCode) then
                    local v2 = math.abs(if not a4 then a1.Position.X else a1.Position.Y)

                    if constants.thumbstickDeadzone <= v2 then
                        local Y
                        v2 = if not (Y > 0) then -1 else 1
                        local v3 = false

                        if u6 ~= 0 then
                            v3 = v2 ~= u6
                        end

                        u7 = if not v3 then 0 else u7 + 1

                        if Flags.FoundationSliderCapture and v3 and u7 < 3 then
                            if a1 ~= nil and a1 ~= u1 then
                                return
                            end

                            u1 = nil
                            u2 = 0

                            if not u5 then
                                return
                            end

                            task.cancel(u5)

                            u5 = nil

                            return
                        end

                        u6 = v2
                        startStepping(a1, v2, SliderStepSize.Step)

                        return
                    end

                    u6 = 0
                    u7 = 0

                    if a1 ~= nil and a1 ~= u1 then
                        return
                    end

                    u1 = nil
                    u2 = 0

                    if u5 then
                        task.cancel(u5)

                        u5 = nil
                    end
                end
            end

            local u13 = {}
            local v1 = Services.UserInputService.InputBegan:Connect(evaluateInput)
            local v2 = Services.UserInputService.InputChanged:Connect(evaluateInput)
            u13[1] = v1
            u13[2] = v2
            u13[3] = Services.UserInputService.InputEnded:Connect(function(a1)
                -- Line: 202
                -- upvalues: constants (upval), u6 (ref), u7 (ref), u1 (ref), u2 (ref), u5 (ref)
                -- types: a1: userdata
                if table.find(constants.analogStep, a1.KeyCode) then
                    u6 = 0
                    u7 = 0
                end

                if a1 ~= nil and a1 ~= u1 then
                    return
                end

                u1 = nil
                u2 = 0

                if u5 then
                    task.cancel(u5)

                    u5 = nil
                end
            end)

            return function() -- Line: 216; upvalues: u1 (ref), u2 (ref), u5 (ref), u13 (val)
                u1 = nil
                u2 = 0

                if u5 then
                    task.cancel(u5)

                    u5 = nil
                end

                for i, j in u13 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )
end
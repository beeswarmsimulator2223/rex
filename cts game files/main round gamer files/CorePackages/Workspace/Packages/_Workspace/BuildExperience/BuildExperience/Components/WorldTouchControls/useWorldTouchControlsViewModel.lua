-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.WorldTouchControls.useWorldTouchControlsViewModel
-- Decompile time: 10.89 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local RunService = game:GetService("RunService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.WorldTouchControls.createWorldTouchInput)

local joystickMath = require(BuildExperience.WorldTouchControls.joystickMath)

local function toScreenPoint(a1) -- Line: 33; types: a1: userdata
    return Vector2.new(a1.Position.X, a1.Position.Y)
end

local function isPress(a1) -- Line: 37; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.Touch then
        v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
    end

    return v1
end

return function(a1)
    -- Line: 41
    -- upvalues: React (val), Foundation (val), RunService (val), joystickMath (val), toScreenPoint (val)
    -- types: a1: table
    local touchInput = a1.touchInput
    local stickRadius = a1.stickRadius
    local v1, u7 = React.useBinding(Vector2.zero)
    local u11 = React.useRef(nil)
    local u15 = React.useRef(nil)
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local v2, u25 = React.useBinding(0)
    local useEffect = React.useEffect
    local v3 = {a1.isVisible, reducedMotion, u25}

    useEffect(
        function() -- Line: 51; upvalues: a1 (val), u25 (val), reducedMotion (val), RunService (upval)
            if not a1.isVisible then
                u25(0)
                return nil
            end

            if reducedMotion then
                u25(1)
                return nil
            end

            u25(0)

            local u14 = 0
            local u15 = nil
            u15 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 63
                -- upvalues: u14 (ref), u25 (upval), u15 (ref)
                -- types: a1: number
                u14 = u14 + a1
                local v1 = math.min(u14 / 0.2, 1)

                u25(1 - (1 - v1) * (1 - v1))

                if v1 >= 1 and u15 ~= nil then
                    u15:Disconnect()
                end
            end)

            return function() -- Line: 71; upvalues: u15 (ref)
                if u15 ~= nil then
                    u15:Disconnect()
                end
            end
        end,
        v3
    )

    v3 = {touchInput}
    local u39 = React.useCallback(
        function() -- Line: 78; upvalues: u11 (val), touchInput (val), u7 (val)
            u11.current = nil
            touchInput.setMove(Vector2.zero)
            u7(Vector2.zero)
        end,
        v3
    )
    local v4 = {touchInput}
    local u45 = React.useCallback(
        function() -- Line: 83; upvalues: u15 (val), touchInput (val)
            u15.current = nil
            touchInput.setElevate(0)
        end,
        v4
    )

    local function moveStick(a1)
        -- Line: 88
        -- upvalues: u11 (val), touchInput (val), joystickMath (upval), stickRadius (val), u7 (val)
        -- types: a1: userdata
        local current = u11.current

        if current ~= nil and current.center ~= nil then
            touchInput.setMove(joystickMath.getMoveVector(current.center, a1, stickRadius, 0.15))
            u7(joystickMath.getKnobOffset(current.center, a1, stickRadius))
        end
    end

    local function beginElevate(a1_2)
        -- Line: 104
        -- upvalues: a1 (val), u15 (val), touchInput (val)
        -- types: a1_2: number
        return function(a1_3, a2)
            -- Line: 105
            -- upvalues: a1 (upval), u15 (upval), touchInput (upval), a1_2 (val)
            -- types: a1_3: userdata, a2: userdata
            if a1.isVisible and u15.current == nil then
                local v1 = true

                if a2.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = a2.UserInputType == Enum.UserInputType.MouseButton1
                end

                if v1 then
                    u15.current = {input = a2}
                    touchInput.setElevate(a1_2)
                end
            end
        end
    end

    local useEffect_2 = React.useEffect
    local v5 = {a1.isVisible, a1.userInputService, stickRadius, u39, u45}

    useEffect_2(
        function()
            -- Line: 114
            -- upvalues: a1 (val), u39 (val), u45 (val), u11 (val), moveStick (val), toScreenPoint (upval), u15 (val)
            if not a1.isVisible then
                u39()
                u45()

                return nil
            end

            local userInputService = a1.userInputService or game:GetService("UserInputService")

            local function isStickMove(a1) -- Line: 121; upvalues: u11 (upval); types: a1: userdata
                local current = u11.current

                if current == nil then
                    return false
                end

                local v1 = true

                if a1 ~= current.input then
                    v1 = false

                    if current.input.UserInputType == Enum.UserInputType.MouseButton1 then
                        v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
                    end
                end

                return v1
            end

            local u20 = userInputService.InputChanged:Connect(function(a1)
                -- Line: 132
                -- upvalues: u11 (upval), moveStick (upval), toScreenPoint (upval)
                -- types: a1: userdata
                local v1
                local current = u11.current

                if current ~= nil then
                    v1 = true

                    if a1 ~= current.input then
                        v1 = false

                        if current.input.UserInputType == Enum.UserInputType.MouseButton1 then
                            v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
                        end
                    end
                else
                    v1 = false
                end

                if v1 then
                    moveStick(toScreenPoint(a1))
                end
            end)
            local u25 = userInputService.InputEnded:Connect(function(a1)
                -- Line: 137
                -- upvalues: u11 (upval), u39 (upval), u15 (upval), u45 (upval)
                -- types: a1: userdata
                if u11.current ~= nil and u11.current.input == a1 then
                    u39()
                end

                if u15.current ~= nil and u15.current.input == a1 then
                    u45()
                end
            end)
            local u30 = userInputService.WindowFocusReleased:Connect(function()
                -- Line: 145
                -- upvalues: u39 (upval), u45 (upval)
                u39()
                u45()
            end)

            return function() -- Line: 149; upvalues: u20 (val), u25 (val), u30 (val), u39 (upval), u45 (upval)
                u20:Disconnect()
                u25:Disconnect()
                u30:Disconnect()
                u39()
                u45()
            end
        end,
        v5
    )

    local v6 = {
        knobOffset = v1,
        opacity = v2,
        onStickInputBegan = function(a1_2, a2)
            -- Line: 97
            -- upvalues: a1 (val), u11 (val), moveStick (val), toScreenPoint (upval)
            -- types: a1_2: userdata, a2: userdata
            if a1.isVisible and u11.current == nil then
                local v1 = true

                if a2.UserInputType ~= Enum.UserInputType.Touch then
                    v1 = a2.UserInputType == Enum.UserInputType.MouseButton1
                end

                if v1 then
                    u11.current = {
                        input = a2,
                        center = a1_2.AbsolutePosition + a1_2.AbsoluteSize / 2,
                    }
                    moveStick(toScreenPoint(a2))
                end
            end
        end,
    }
    local u60 = 1

    function v6.onRaiseInputBegan(a1_2, a2)
        -- Line: 105
        -- upvalues: a1 (val), u15 (val), touchInput (val), u60 (val)
        -- types: a1_2: userdata, a2: userdata
        if a1.isVisible and u15.current == nil then
            local v1 = true

            if a2.UserInputType ~= Enum.UserInputType.Touch then
                v1 = a2.UserInputType == Enum.UserInputType.MouseButton1
            end

            if v1 then
                u15.current = {input = a2}
                touchInput.setElevate(u60)
            end
        end
    end

    local u62 = -1

    function v6.onLowerInputBegan(a1_2, a2)
        -- Line: 105
        -- upvalues: a1 (val), u15 (val), touchInput (val), u62 (val)
        -- types: a1_2: userdata, a2: userdata
        if a1.isVisible and u15.current == nil then
            local v1 = true

            if a2.UserInputType ~= Enum.UserInputType.Touch then
                v1 = a2.UserInputType == Enum.UserInputType.MouseButton1
            end

            if v1 then
                u15.current = {input = a2}
                touchInput.setElevate(u62)
            end
        end
    end

    return v6
end
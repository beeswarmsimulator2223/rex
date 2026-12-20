-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.ShortcutBar.ProgressIconAnimated
-- Decompile time: 7.20 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Parent_3 = script.Parent.Parent.Parent.Parent.Parent
local React = require(Parent_3.React)

require(script.Parent.Types)

local ProgressIcon = require(script.Parent.ProgressIcon)

local function useRenderStepped(a1, a2, a3)
    -- Line: 33
    -- upvalues: React (val), RunService (val)
    -- types: a1: table, a2: table, a3: table
    local u6 = React.useRef(0)
    local u10 = React.useRef(0)
    local isAnimationRunning = a1.isAnimationRunning
    local isKeyPressed = a1.isKeyPressed
    local isKeyHolding = a1.isKeyHolding
    local onKeyHolding = a2.onKeyHolding
    local onAnimationRunning = a2.onAnimationRunning
    local onComplete = a2.onComplete
    local onReset = a2.onReset
    local animationTriggerTime = a3.animationTriggerTime
    local animationKeyHoldingTime = a3.animationKeyHoldingTime
    local animationCoolDownTime = a3.animationCoolDownTime
    local v1 = {onKeyHolding, animationTriggerTime}
    local u27 = React.useCallback(
        function(a1)
            -- Line: 54
            -- upvalues: u10 (val), animationTriggerTime (val), onKeyHolding (val)
            -- types: a1: number
            u10.current = u10.current + a1

            if animationTriggerTime <= u10.current then
                onKeyHolding()
            end
        end,
        v1
    )
    local v2 = {onAnimationRunning, animationKeyHoldingTime, onComplete}
    local u35 = React.useCallback(
        function(a1)
            -- Line: 61
            -- upvalues: u6 (val), animationKeyHoldingTime (val), onAnimationRunning (val), onComplete (val)
            -- types: a1: number
            u6.current = math.clamp(u6.current + a1 / animationKeyHoldingTime, 0, 1)
            onAnimationRunning(u6.current)

            if 1 <= u6.current then
                onComplete()
            end
        end,
        v2
    )
    local v3 = {onAnimationRunning, animationCoolDownTime, onReset}
    local u43 = React.useCallback(
        function(a1)
            -- Line: 69
            -- upvalues: u6 (val), animationCoolDownTime (val), onAnimationRunning (val), onReset (val)
            -- types: a1: number
            u6.current = math.clamp(u6.current - a1 / animationCoolDownTime, 0, 1)
            onAnimationRunning(u6.current)

            if u6.current <= 0 then
                onReset()
            end
        end,
        v3
    )
    local v4 = {isKeyPressed, isKeyHolding, isAnimationRunning, u27, u35, u43}

    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: isKeyHolding (val), u6 (val), u35 (val), isKeyPressed (val), u27 (val)
            -- upvalues: isAnimationRunning (val), u43 (val), RunService (upval), u10 (val)
            local u17 = nil
            local v1 = nil

            if isKeyHolding then
                u6.current = 0
                v1 = u35
            elseif isKeyPressed then
                v1 = u27
            elseif isAnimationRunning then
                v1 = u43
            end

            if v1 then
                u17 = RunService.RenderStepped:Connect(v1)
            end

            if u17 then
                return function() -- Line: 94; upvalues: isKeyPressed (upval), u10 (upval), u17 (ref)
                    if isKeyPressed then
                        u10.current = 0
                    end

                    u17:Disconnect()
                end
            end

            return function() -- Line: 102
            end
        end,
        v4
    )
end

return function(a1)
    -- Line: 113
    -- upvalues: React (val), useRenderStepped (val), UserInputService (val), ProgressIcon (val)
    local v1, u5 = React.useState(false)
    local v2, u10 = React.useState(false)
    local u14, u15 = React.useState(false)
    local v3, u20 = React.useState(false)
    local v4, u25 = React.useBinding(nil)
    local v5 = React.useCallback(
        function() -- Line: 121; upvalues: u10 (val), u15 (val)
            u10(true)
            u15(true)
        end,
        {}
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 126; upvalues: u25 (val)
            u25(a1)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v7 = {a1.onHoldComplete}

    useRenderStepped(
        {isKeyPressed = v1, isKeyHolding = v2, isAnimationRunning = u14},
        {
            onKeyHolding = v5,
            onAnimationRunning = v6,
            onComplete = useCallback_3(
                function() -- Line: 130; upvalues: u5 (val), u10 (val), u15 (val), u20 (val), a1 (val)
                    u5(false)
                    u10(false)
                    u15(false)
                    u20(true)

                    if a1.onHoldComplete then
                        a1.onHoldComplete()
                    end
                end,
                v7
            ),
            onReset = React.useCallback(
                function() -- Line: 140; upvalues: u15 (val), u25 (val)
                    u15(false)
                    u25(nil)
                end,
                {}
            ),
        },
        {
            animationTriggerTime = a1.animationTriggerTime,
            animationKeyHoldingTime = a1.animationKeyHoldingTime,
            animationCoolDownTime = a1.animationCoolDownTime,
        }
    )

    local useCallback_5 = React.useCallback
    local v8 = {a1.keyCode, u14}
    local u61 = useCallback_5(
        function(a1_2) -- Line: 160; upvalues: a1 (val), u5 (val), u20 (val), u14 (val), u10 (val), u25 (val)
            if a1_2.UserInputType ~= Enum.UserInputType.Keyboard
                and a1_2.UserInputType ~= Enum.UserInputType.Gamepad1 then
                return
            end

            if a1_2.KeyCode == a1.keyCode then
                if a1_2.UserInputState == Enum.UserInputState.Begin then
                    u5(true)
                    u20(false)

                    if u14 then
                        u10(true)
                        return
                    end

                    u25(nil)

                    return
                end

                if a1_2.UserInputState == Enum.UserInputState.End then
                    u5(false)
                    u10(false)
                end
            end
        end,
        v8
    )
    local useEffect = React.useEffect
    local v9 = {u61, a1.progress}

    useEffect(
        function() -- Line: 184; upvalues: a1 (val), UserInputService (upval), u61 (val)
            if a1.progress then
                return function() -- Line: 186
                end
            end

            local u8 = UserInputService.InputBegan:Connect(u61)
            local u14 = UserInputService.InputEnded:Connect(u61)

            return function() -- Line: 191; upvalues: u8 (val), u14 (val)
                u8:Disconnect()
                u14:Disconnect()
            end
        end,
        v9
    )

    local v10 = false

    if a1.progress or v2 or u14 or v3 then
        v10 = true
    end

    return React.createElement(
        ProgressIcon,
        {
            progress = a1.progress or v4,
            icon = a1.icon,
            iconHolding = a1.iconHolding,
            isHolding = v10,
        }
    )
end
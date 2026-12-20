-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Hooks.useViewportGamepadOrbit
-- Decompile time: 4.49 ms

local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)
local Constants = require(AvatarViewport.Constants)
local ViewportGamepadInput = require(AvatarViewport.ViewportGamepadInput)

return function(a1)
    -- Line: 26
    -- upvalues: Constants (val), ViewportGamepadInput (val), React (val), UserInputService (val)
    -- upvalues: ContextActionService (val), RunService (val)
    -- types: a1: table
    local enabled = if a1.enabled ~= nil then a1.enabled else true
    local actionName = a1.actionName

    if not actionName then
        actionName = Constants.GamepadOrbitActionName
    end

    local thumbstickDeadzone = a1.thumbstickDeadzone

    if not thumbstickDeadzone then
        thumbstickDeadzone = ViewportGamepadInput.defaultDeadzone
    end

    local yawSpeedDegPerSecond = a1.yawSpeedDegPerSecond

    if not yawSpeedDegPerSecond then
        yawSpeedDegPerSecond = ViewportGamepadInput.getDefaultYawSpeedDegPerSecond()
    end

    local zoomGestureSpeedPerSecond = a1.zoomGestureSpeedPerSecond

    if not zoomGestureSpeedPerSecond then
        zoomGestureSpeedPerSecond = ViewportGamepadInput.getDefaultZoomGestureSpeedPerSecond()
    end

    local zoomAxisThreshold = a1.zoomAxisThreshold

    if not zoomAxisThreshold then
        zoomAxisThreshold = ViewportGamepadInput.defaultZoomAxisThreshold
    end

    local thumbstickKeyCode = a1.thumbstickKeyCode

    if not thumbstickKeyCode then
        thumbstickKeyCode = Enum.KeyCode.Thumbstick2
    end

    local u32 = React.useRef(false)
    local u36 = React.useRef(false)
    local u41 = React.useRef(a1.applyYawDelta)
    local u45 = React.useRef(a1.applyZoomGesture)
    local u49 = React.useRef(a1.onOrbitEnded)
    u41.current = a1.applyYawDelta
    u45.current = a1.applyZoomGesture
    u49.current = a1.onOrbitEnded
    local v1 = {
        enabled,
        actionName,
        thumbstickDeadzone,
        yawSpeedDegPerSecond,
        zoomGestureSpeedPerSecond,
        zoomAxisThreshold,
        thumbstickKeyCode,
    }

    React.useEffect(
        function()
            -- Line: 46
            -- upvalues: enabled (val), UserInputService (upval), ContextActionService (upval), actionName (val)
            -- upvalues: u32 (val), ViewportGamepadInput (upval), thumbstickDeadzone (val), zoomAxisThreshold (val)
            -- upvalues: u36 (val), u49 (val), thumbstickKeyCode (val), RunService (upval), yawSpeedDegPerSecond (val)
            -- upvalues: u41 (val), zoomGestureSpeedPerSecond (val), u45 (val)
            if enabled and UserInputService.GamepadEnabled then
                local zero = Vector2.zero
                ContextActionService:UnbindCoreAction(actionName)

                ContextActionService:BindCoreAction(
                    actionName,
                    function(a1, a2, a3)
                        -- Line: 57
                        -- upvalues: zero (ref), u32 (upval), ViewportGamepadInput (upval), thumbstickDeadzone (upval)
                        -- upvalues: zoomAxisThreshold (upval), u36 (upval), u49 (upval)
                        -- types: a1: string, a3: userdata
                        if a2 == Enum.UserInputState.Change then
                            zero = Vector2.new(a3.Position.X, a3.Position.Y)
                            u32.current = ViewportGamepadInput.isRotating(zero, thumbstickDeadzone)

                            if u32.current then
                                u36.current = true
                            else
                                local v1 = math.abs(zero.Y)

                                if zoomAxisThreshold < v1 then
                                    u36.current = true
                                end
                            end
                        elseif a2 == Enum.UserInputState.End
                            or a2 == Enum.UserInputState.Cancel then
                            zero = Vector2.zero
                            u32.current = false

                            if u36.current and u49.current then
                                u49.current()
                            end

                            u36.current = false
                        end

                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    thumbstickKeyCode
                )

                local u22 = RunService.RenderStepped:Connect(function(a1)
                    -- Line: 80
                    -- upvalues: ViewportGamepadInput (upval), zero (ref), yawSpeedDegPerSecond (upval)
                    -- upvalues: thumbstickDeadzone (upval), u41 (upval), zoomGestureSpeedPerSecond (upval)
                    -- upvalues: zoomAxisThreshold (upval), u45 (upval)
                    -- types: a1: number
                    local v1 = ViewportGamepadInput.computeYawDeltaDegrees(zero, a1, yawSpeedDegPerSecond, thumbstickDeadzone)

                    if v1 ~= 0 and u41.current then
                        u41.current(v1)
                    end

                    local v2 = ViewportGamepadInput.computeZoomGestureDelta(zero, a1, zoomGestureSpeedPerSecond, thumbstickDeadzone, zoomAxisThreshold)

                    if v2 ~= 0 and u45.current then
                        u45.current(v2)
                    end
                end)

                return function()
                    -- Line: 103
                    -- upvalues: ContextActionService (upval), actionName (upval), u22 (val), zero (ref), u32 (upval)
                    -- upvalues: u36 (upval)
                    ContextActionService:UnbindCoreAction(actionName)
                    u22:Disconnect()

                    zero = Vector2.zero
                    u32.current = false
                    u36.current = false
                end
            end
        end,
        v1
    )
end
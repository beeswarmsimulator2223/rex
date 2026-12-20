-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.Hooks.useViewportGamepadInput
-- Decompile time: 8.36 ms

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local React = require(Parent.React)
local Constants = require(ModelViewport.Constants)
local RotationMode = require(ModelViewport.Enums.RotationMode)

require(ModelViewport.Types)

local ViewportGamepadInput = require(ModelViewport.ViewportGamepadInput)
local ViewportGamepadSubscriptions = require(ModelViewport.ViewportGamepadSubscriptions)

return function(a1)
    -- Line: 30
    -- upvalues: React (val), ViewportGamepadSubscriptions (val), Constants (val), RotationMode (val)
    -- upvalues: ViewportGamepadInput (val)
    -- types: a1: table
    local deadzone, pitchDegPerSecond, yawDegPerSecond, zoomStepsPerSecond
    local v1, u6 = React.useState(ViewportGamepadSubscriptions.isGamepadEnabled)

    React.useEffect(
        function() -- Line: 33; upvalues: ViewportGamepadSubscriptions (upval), u6 (val)
            local u3 = ViewportGamepadSubscriptions.connectGamepadEnabledChanged(u6)
            u6(ViewportGamepadSubscriptions.isGamepadEnabled())

            return function() -- Line: 36; upvalues: u3 (val)
                u3:Disconnect()
            end
        end,
        {}
    )

    local config = a1.config
    local enabled = a1.enabled

    if enabled then
        enabled = false

        if config ~= nil then
            enabled = v1
        end
    end

    local actionName = if not config then "" else config.actionName

    if not config then
        deadzone = Constants.GamepadDeadzone
    else
        deadzone = config.deadzone

        if not deadzone then
            deadzone = Constants.GamepadDeadzone
        end
    end

    if not config then
        yawDegPerSecond = Constants.GamepadYawDegPerSecond
    else
        yawDegPerSecond = config.yawDegPerSecond

        if not yawDegPerSecond then
            yawDegPerSecond = Constants.GamepadYawDegPerSecond
        end
    end

    if not config then
        pitchDegPerSecond = Constants.GamepadPitchDegPerSecond
    else
        pitchDegPerSecond = config.pitchDegPerSecond

        if not pitchDegPerSecond then
            pitchDegPerSecond = Constants.GamepadPitchDegPerSecond
        end
    end

    if not config then
        zoomStepsPerSecond = Constants.GamepadZoomStepsPerSecond
    else
        zoomStepsPerSecond = config.zoomStepsPerSecond

        if not zoomStepsPerSecond then
            zoomStepsPerSecond = Constants.GamepadZoomStepsPerSecond
        end
    end

    local rotation = a1.rotation
    local canZoom = a1.canZoom
    local u53 = React.useRef(a1)
    u53.current = a1
    local v2 = {
        enabled,
        actionName,
        deadzone,
        yawDegPerSecond,
        pitchDegPerSecond,
        zoomStepsPerSecond,
        rotation,
        canZoom,
    }

    React.useEffect(
        function()
            -- Line: 54
            -- upvalues: enabled (val), canZoom (val), rotation (val), RotationMode (upval)
            -- upvalues: ViewportGamepadInput (upval), deadzone (val), yawDegPerSecond (val), pitchDegPerSecond (val)
            -- upvalues: Constants (upval), zoomStepsPerSecond (val), ViewportGamepadSubscriptions (upval)
            -- upvalues: actionName (val), u53 (val)
            if not enabled then
                return
            end

            local zero = Vector2.zero
            local u2 = 0
            local u3 = 0
            local u4 = false
            local u10 = canZoom

            if u10 then
                u10 = rotation == RotationMode.Gimbal
            end

            local v1 = {Enum.KeyCode.Thumbstick2}

            if u10 then
                table.insert(v1, Enum.KeyCode.ButtonR2)
                table.insert(v1, Enum.KeyCode.ButtonL2)
            end

            local function getRates()
                -- Line: 73
                -- upvalues: ViewportGamepadInput (upval), zero (ref), deadzone (upval), rotation (upval)
                -- upvalues: RotationMode (upval), yawDegPerSecond (upval), pitchDegPerSecond (upval), canZoom (upval)
                -- upvalues: Constants (upval), zoomStepsPerSecond (upval), u10 (val), u2 (ref), u3 (ref)
                local v1 = ViewportGamepadInput.applyStickDeadzone(zero, deadzone)
                local v2 = 0
                local v3 = 0
                local v4 = 0

                if rotation ~= RotationMode.None then
                    v2 = -v1.X * yawDegPerSecond
                end

                if rotation == RotationMode.Gimbal then
                    v3 = -v1.Y * pitchDegPerSecond
                elseif canZoom then
                    local v5 = math.abs(v1.Y)

                    if Constants.GamepadZoomAxisThreshold <= v5 then
                        v4 = v1.Y * zoomStepsPerSecond
                    end
                end

                if u10 then
                    v4 = v4
                        + ((ViewportGamepadInput.applyTriggerDeadzone(u2, deadzone))
                            - ViewportGamepadInput.applyTriggerDeadzone(u3, deadzone))
                            * zoomStepsPerSecond
                end

                return v2, v3, v4
            end

            local function isAtRest() -- Line: 97; upvalues: getRates (val)
                local v1, v2, v3 = getRates()
                local v4 = false

                if v1 == 0 then
                    v4 = false

                    if v2 == 0 then
                        v4 = v3 == 0
                    end
                end

                return v4
            end

            ViewportGamepadSubscriptions.unbindCoreAction(actionName)

            local v2 = actionName
            ViewportGamepadSubscriptions.bindCoreAction(
                v2,
                function(a1, a2, a3)
                    -- Line: 107
                    -- upvalues: zero (ref), u2 (ref), u3 (ref), u4 (ref), getRates (val), u53 (upval)
                    -- types: a1: string, a3: userdata
                    local v1 = true

                    if a2 ~= Enum.UserInputState.End then
                        v1 = a2 == Enum.UserInputState.Cancel
                    end

                    local KeyCode = a3.KeyCode

                    if KeyCode == Enum.KeyCode.Thumbstick2 then
                        zero = if not v1 then
                            Vector2.new(a3.Position.X, a3.Position.Y)
                        else
                            Vector2.zero
                    elseif KeyCode == Enum.KeyCode.ButtonR2 then
                        u2 = if not v1 then a3.Position.Z else 0
                    elseif KeyCode == Enum.KeyCode.ButtonL2 then
                        u3 = if not v1 then a3.Position.Z else 0
                    end

                    if u4 then
                        local v2, v3, v4 = getRates()
                        local v5 = false

                        if v2 == 0 then
                            v5 = false

                            if v3 == 0 then
                                v5 = v4 == 0
                            end
                        end

                        if v5 then
                            u4 = false
                            u53.current.onEnded()
                        end
                    end

                    return Enum.ContextActionResult.Sink
                end,
                v1
            )

            local u47 = ViewportGamepadSubscriptions.connectRenderStepped(function(a1)
                -- Line: 129
                -- upvalues: getRates (val), u4 (ref), u53 (upval)
                -- types: a1: number
                local v1, v2, v3 = getRates()
                local v4 = v1 * a1
                local v5 = v2 * a1
                local v6 = v3 * a1

                if v4 ~= 0 or v5 ~= 0 then
                    u4 = true
                    u53.current.onRotate(v4, v5)
                end

                if v6 ~= 0 then
                    u4 = true
                    u53.current.onZoom(v6)
                end
            end)

            return function()
                -- Line: 145
                -- upvalues: ViewportGamepadSubscriptions (upval), actionName (upval), u47 (val), u4 (ref), u53 (upval)
                ViewportGamepadSubscriptions.unbindCoreAction(actionName)
                u47:Disconnect()

                if u4 then
                    u4 = false
                    u53.current.onEnded()
                end
            end
        end,
        v2
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.createCameraController
-- Decompile time: 19.47 ms

local TweenService = game:GetService("TweenService")
local CameraMath = require(script.Parent.CameraMath)
local Constants = require(script.Parent.Constants)
local RotationMode = require(script.Parent.Enums.RotationMode)

require(script.Parent.Types)

local function isSameState(a1, a2) -- Line: 61
    local v1 = false

    if a1.target == a2.target then
        v1 = false

        if a1.radius == a2.radius then
            v1 = false

            if a1.yawDeg == a2.yawDeg then
                v1 = false

                if a1.pitchDeg == a2.pitchDeg then
                    v1 = false

                    if a1.zoomScale == a2.zoomScale then
                        v1 = a1.pan == a2.pan
                    end
                end
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 70
    -- upvalues: Constants (val), RotationMode (val), CameraMath (val), TweenService (val)
    -- types: a1: table
    local framing = a1.framing
    local interaction = a1.interaction
    local onChanged = a1.onChanged
    local u4 = nil
    local u5 = nil
    local u6 = nil
    local u7 = nil

    local function withYaw(a1, a2) -- Line: 80; types: a2: number
        return {
            target = a1.target,
            radius = a1.radius,
            yawDeg = a2,
            pitchDeg = a1.pitchDeg,
            zoomScale = a1.zoomScale,
            pan = a1.pan,
        }
    end

    local function getRotationMode() -- Line: 95; upvalues: interaction (ref), RotationMode (upval)
        return interaction.rotation or RotationMode.Yaw
    end

    local function clampZoomScale(a1) -- Line: 99; upvalues: interaction (ref); types: a1: number
        local zoom = interaction.zoom

        if not zoom then
            return 1
        end

        return (math.clamp(a1, zoom.minScale, zoom.maxScale))
    end

    local function clampPan(a1, a2)
        -- Line: 107
        -- upvalues: interaction (ref), CameraMath (upval)
        -- types: a1: userdata, a2: number
        local pan = interaction.pan

        if not pan then
            return Vector2.zero
        end

        return CameraMath.clampPan(a1, a2, pan.maxOffsetScale)
    end

    local function clampState(a1) -- Line: 115; upvalues: CameraMath (upval), interaction (ref)
        local v1 = {
            target = a1.target,
            radius = a1.radius,
            yawDeg = CameraMath.clampYawDeg(a1.yawDeg, interaction.yawLimitsDeg),
            pitchDeg = CameraMath.clampPitchDeg(a1.pitchDeg, interaction.pitchLimitsDeg),
        }
        local zoomScale = a1.zoomScale
        local zoom = interaction.zoom
        v1.zoomScale = if zoom then
            math.clamp(zoomScale, zoom.minScale, zoom.maxScale)
        else
            1
        local pan = a1.pan
        local radius = a1.radius
        local pan_2 = interaction.pan
        v1.pan = if pan_2 then
            CameraMath.clampPan(pan, radius, pan_2.maxOffsetScale)
        else
            Vector2.zero

        return v1
    end

    local function resolveBounds()
        -- Line: 126
        -- upvalues: u5 (ref), framing (ref), Constants (upval), CameraMath (upval), u4 (ref)
        local v1 = u5 or {kind = "model"}
        local padding = framing.padding or Constants.DefaultPadding

        if v1.kind == "parts" then
            return (CameraMath.getPartsBounds(v1.parts)), v1.padding or padding
        end

        if v1.kind == "box" then
            return {cframe = v1.cframe, size = v1.size}, v1.padding or padding
        end

        if not u4 then
            return nil, padding
        end

        local BoundingBox, BoundingBox_2 = u4:GetBoundingBox()

        return {cframe = BoundingBox, size = BoundingBox_2}, padding
    end

    local function computeFocusedState(a1)
        -- Line: 143
        -- upvalues: resolveBounds (val), u5 (ref), u6 (ref), framing (ref), clampState (val), CameraMath (upval)
        -- types: a1: boolean
        local v1, v2 = resolveBounds()

        if not v1 then
            return nil
        end

        local v3 = u5 or {kind = "model"}

        return (clampState({
            zoomScale = 1,
            target = v1.cframe.Position,
            radius = CameraMath.getBoundsRadius(v1.size, v2),
            yawDeg = v3.yawDeg
                or (if not a1 then
                    framing.initialYawDeg or 0
                else
                    if not u6 then framing.initialYawDeg or 0 else u6.yawDeg),
            pitchDeg = v3.pitchDeg
                or (if not a1 then
                    framing.initialPitchDeg or 0
                else
                    if not u6 then framing.initialPitchDeg or 0 else u6.pitchDeg),
            pan = Vector2.zero,
        }))
    end

    local function startTransition(a1, a2)
        -- Line: 161
        -- upvalues: u6 (ref), u7 (ref), onChanged (val), interaction (ref), CameraMath (upval), Constants (upval)
        local v1 = u6

        if a1 ~= nil and v1 ~= nil and a2 ~= nil and not (a2.duration <= 0) then
            local v2
            local v3 = if not (interaction.yawLimitsDeg == nil) then
                a1.yawDeg - v1.yawDeg
            else
                CameraMath.wrapDeg(a1.yawDeg - v1.yawDeg)
            local v4 = {
                elapsed = 0,
                startAlpha = 0,
                startEased = 0,
                from = {
                    target = v1.target,
                    radius = v1.radius,
                    yawDeg = a1.yawDeg - v3,
                    pitchDeg = v1.pitchDeg,
                    zoomScale = v1.zoomScale,
                    pan = v1.pan,
                },
                to = a1,
                duration = a2.duration,
            }
            local easingStyle = a2.easingStyle or Constants.DefaultTransitionEasingStyle
            v4.easingStyle = easingStyle
            local easingDirection = a2.easingDirection or Constants.DefaultTransitionEasingDirection
            v4.easingDirection = easingDirection
            v4.wrapYaw = v2
            u7 = v4

            onChanged()

            return
        end

        u7 = nil
        u6 = a1

        onChanged()
    end

    local function cancelTransition() -- Line: 186; upvalues: u7 (ref)
        u7 = nil
    end

    local function getEased(a1, a2) -- Line: 190; upvalues: TweenService (upval); types: a1: table, a2: number
        return TweenService:GetValue(a2, a1.easingStyle, a1.easingDirection)
    end

    local function getProgress(a1, a2) -- Line: 194; upvalues: TweenService (upval); types: a1: table, a2: number
        local v1 = 1 - a1.startEased

        if v1 >= 0.1 then
            return ((TweenService:GetValue(a2, a1.easingStyle, a1.easingDirection))
                - a1.startEased)
                / v1
        end

        local v2 = 1 - (a2 - a1.startAlpha) / (1 - a1.startAlpha)

        return 1 - v2 * v2
    end

    local function getSteppedState(a1, a2)
        -- Line: 203
        -- upvalues: CameraMath (upval), TweenService (upval), clampState (val)
        -- types: a1: table, a2: number
        local v1
        local from = a1.from
        local to = a1.to
        local lerpState = CameraMath.lerpState
        local v2 = 1 - a1.startEased

        if not (v2 >= 0.1) then
            local v3 = 1 - (a2 - a1.startAlpha) / (1 - a1.startAlpha)
            v1 = 1 - v3 * v3
        else
            v1 = ((TweenService:GetValue(a2, a1.easingStyle, a1.easingDirection))
                - a1.startEased)
                / v2
        end

        local v4 = lerpState(from, to, v1, false)
        local v5 = {
            target = v4.target,
            radius = math.max(v4.radius, (math.min(from.radius, to.radius))),
        }
        local yawDeg = if not a1.wrapYaw then
            v4.yawDeg
        else
            CameraMath.wrapDeg(v4.yawDeg)
        v5.yawDeg = yawDeg
        v5.pitchDeg = v4.pitchDeg
        v5.zoomScale = v4.zoomScale
        v5.pan = v4.pan

        return (clampState(v5))
    end

    local function retarget(a1, a2)
        -- Line: 222
        -- upvalues: u6 (ref), interaction (ref), getSteppedState (val), TweenService (upval), CameraMath (upval)
        -- types: a1: table
        local v1 = u6
        local v2 = a1.elapsed / a1.duration
        local to = a1.to
        local v3 = interaction.yawLimitsDeg == nil
        a1.to = a2

        if v1 and not (v2 >= 1) then
            local v4

            if v3 == a1.wrapYaw then
                v4 = false

                if a2.target == to.target then
                    v4 = false

                    if a2.radius == to.radius then
                        v4 = false

                        if a2.yawDeg == to.yawDeg then
                            v4 = false

                            if a2.pitchDeg == to.pitchDeg then
                                v4 = false

                                if a2.zoomScale == to.zoomScale then
                                    v4 = a2.pan == to.pan
                                end
                            end
                        end
                    end
                end

                if v4 then
                    local v5 = getSteppedState(a1, v2)
                    v4 = false

                    if v5.target == v1.target then
                        v4 = false

                        if v5.radius == v1.radius then
                            v4 = false

                            if v5.yawDeg == v1.yawDeg then
                                v4 = false

                                if v5.pitchDeg == v1.pitchDeg then
                                    v4 = false

                                    if v5.zoomScale == v1.zoomScale then
                                        v4 = v5.pan == v1.pan
                                    end
                                end
                            end
                        end
                    end

                    if v4 then
                        return
                    end
                end
            end

            v4 = a2.yawDeg - v1.yawDeg

            if v3 then
                local v6
                local from = a1.from
                local yawDeg = from.yawDeg
                local v7 = to.yawDeg - from.yawDeg
                local v8 = 1 - a1.startEased

                if not (v8 >= 0.1) then
                    local v9 = 1 - (v2 - a1.startAlpha) / (1 - a1.startAlpha)
                    v6 = 1 - v9 * v9
                else
                    v6 = ((TweenService:GetValue(v2, a1.easingStyle, a1.easingDirection))
                        - a1.startEased)
                        / v8
                end

                local v10 = to.yawDeg - (yawDeg + v7 * v6)
                v4 = v10 + CameraMath.wrapDeg(CameraMath.wrapDeg(v4) - v10)
            end

            a1.from = {
                target = v1.target,
                radius = v1.radius,
                yawDeg = a2.yawDeg - v4,
                pitchDeg = v1.pitchDeg,
                zoomScale = v1.zoomScale,
                pan = v1.pan,
            }
            a1.wrapYaw = v3
            a1.startAlpha = v2
            a1.startEased = TweenService:GetValue(v2, a1.easingStyle, a1.easingDirection)
        end
    end

    local function refit()
        -- Line: 257
        -- upvalues: u6 (ref), resolveBounds (val), u7 (ref), retarget (val), clampState (val), CameraMath (upval)
        -- upvalues: onChanged (val), computeFocusedState (val)
        local v1 = u6
        local v2, v3 = resolveBounds()
        local v4 = u7

        if v4 and v2 then
            local to = v4.to
            retarget(
                v4,
                (clampState({
                    target = v2.cframe.Position,
                    radius = CameraMath.getBoundsRadius(v2.size, v3),
                    yawDeg = to.yawDeg,
                    pitchDeg = to.pitchDeg,
                    zoomScale = to.zoomScale,
                    pan = to.pan,
                }))
            )

            onChanged()

            return
        end

        u7 = nil
        u6 = if not v2 then
            nil
        else
            if not v1 then
                computeFocusedState(false)
            else
                clampState({
                    target = v2.cframe.Position,
                    radius = CameraMath.getBoundsRadius(v2.size, v3),
                    yawDeg = v1.yawDeg,
                    pitchDeg = v1.pitchDeg,
                    zoomScale = v1.zoomScale,
                    pan = v1.pan,
                })

        onChanged()
    end

    return {
        setOptions = function(a1, a2)
            -- Line: 298
            -- upvalues: Constants (upval), framing (ref), interaction (ref), resolveBounds (val), clampState (val)
            -- upvalues: CameraMath (upval), u7 (ref), retarget (val), u6 (ref), onChanged (val)
            local v1
            local padding = a1.padding or Constants.DefaultPadding
            local padding_2 = framing.padding or Constants.DefaultPadding
            local v2 = padding ~= padding_2
            framing = a1
            interaction = a2
            local u27 = nil
            local DefaultPadding = Constants.DefaultPadding

            if v2 then
                local v3
                v3, v1 = resolveBounds()
                u27 = v3
                DefaultPadding = v1
            end

            local function withOptions(a1)
                -- Line: 309
                -- upvalues: clampState (upval), u27 (ref), CameraMath (upval), DefaultPadding (ref)
                local v1 = clampState
                local v2 = {target = a1.target}
                local radius = if not u27 then
                    a1.radius
                else
                    CameraMath.getBoundsRadius(u27.size, DefaultPadding)
                v2.radius = radius
                v2.yawDeg = a1.yawDeg
                v2.pitchDeg = a1.pitchDeg
                v2.zoomScale = a1.zoomScale
                v2.pan = a1.pan

                return (v1(v2))
            end

            v1 = u7

            if v1 then
                retarget(v1, (withOptions(v1.to)))
            elseif u6 then
                u6 = withOptions(u6)
            end

            onChanged()
        end,
        setModel = function(a1, a2) -- Line: 331; upvalues: u4 (ref), refit (val); types: a1: userdata?, a2: boolean
            u4 = a1

            if a2 then
                refit()
            end
        end,
        focusOn = function(a1, a2) -- Line: 338; upvalues: u5 (ref), startTransition (val), computeFocusedState (val)
            u5 = a1
            startTransition(computeFocusedState(true), a2)
        end,
        refit = refit,
        reset = function(a1) -- Line: 345; upvalues: startTransition (val), computeFocusedState (val)
            startTransition(computeFocusedState(false), a1)
        end,
        rotate = function(a1, a2)
            -- Line: 349
            -- upvalues: u6 (ref), interaction (ref), RotationMode (upval), u7 (ref), clampState (val), onChanged (val)
            -- types: a1: number, a2: number
            local v1 = u6
            local rotation = interaction.rotation or RotationMode.Yaw

            if v1 and rotation ~= RotationMode.None then
                u7 = nil
                local v2 = {
                    target = v1.target,
                    radius = v1.radius,
                    yawDeg = v1.yawDeg + a1,
                }
                local pitchDeg = if rotation ~= RotationMode.Gimbal then
                    v1.pitchDeg
                else
                    v1.pitchDeg + a2
                v2.pitchDeg = pitchDeg
                v2.zoomScale = v1.zoomScale
                v2.pan = v1.pan
                u6 = clampState(v2)

                onChanged()
            end
        end,
        zoomBySteps = function(a1)
            -- Line: 367
            -- upvalues: u6 (ref), interaction (ref), u7 (ref), clampState (val), CameraMath (upval), onChanged (val)
            -- types: a1: number
            local v1 = u6

            if v1 and interaction.zoom then
                u7 = nil
                u6 = clampState({
                    target = v1.target,
                    radius = v1.radius,
                    yawDeg = v1.yawDeg,
                    pitchDeg = v1.pitchDeg,
                    zoomScale = CameraMath.applyZoomSteps(v1.zoomScale, a1),
                    pan = v1.pan,
                })

                onChanged()
            end
        end,
        panByPixels = function(a1, a2)
            -- Line: 384
            -- upvalues: u6 (ref), interaction (ref), u7 (ref), CameraMath (upval), framing (ref), Constants (upval)
            -- upvalues: clampState (val), onChanged (val)
            -- types: a1: userdata, a2: userdata
            local v1 = u6

            if v1 and interaction.pan and not (a2.X <= 0) and not (a2.Y <= 0) then
                u7 = nil
                local v2 = CameraMath.getStudsPerPixel(v1, framing.fieldOfViewDeg or Constants.DefaultFieldOfViewDeg, a2.X / a2.Y, a2.Y)
                u6 = clampState({
                    target = v1.target,
                    radius = v1.radius,
                    yawDeg = v1.yawDeg,
                    pitchDeg = v1.pitchDeg,
                    zoomScale = v1.zoomScale,
                    pan = v1.pan + Vector2.new(-a1.X, a1.Y) * v2,
                })

                onChanged()
            end
        end,
        step = function(a1)
            -- Line: 409
            -- upvalues: u7 (ref), u6 (ref), getSteppedState (val), onChanged (val)
            -- types: a1: number
            local v1 = u7

            if not v1 then
                return
            end

            v1.elapsed = v1.elapsed + a1
            local v2 = math.min(v1.elapsed / v1.duration, 1)
            u6 = getSteppedState(v1, v2)

            if v2 >= 1 then
                u6 = v1.to
                u7 = nil
            end

            onChanged()
        end,
        isTransitioning = function() -- Line: 424; upvalues: u7 (ref)
            return u7 ~= nil
        end,
        getState = function() -- Line: 428; upvalues: u6 (ref)
            return u6
        end,
        getFieldOfViewDeg = function() -- Line: 91; upvalues: framing (ref), Constants (upval)
            return framing.fieldOfViewDeg or Constants.DefaultFieldOfViewDeg
        end,
        getCameraCFrame = function(a1)
            -- Line: 434
            -- upvalues: u6 (ref), CameraMath (upval), framing (ref), Constants (upval)
            -- types: a1: number
            if not u6 then
                return nil
            end

            return CameraMath.getCameraCFrame(u6, framing.fieldOfViewDeg or Constants.DefaultFieldOfViewDeg, a1)
        end,
    }
end
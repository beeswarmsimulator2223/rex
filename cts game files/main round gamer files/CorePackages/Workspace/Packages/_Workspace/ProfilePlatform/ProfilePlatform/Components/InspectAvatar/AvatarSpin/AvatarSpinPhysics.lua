-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.AvatarSpinPhysics
-- Decompile time: 10.00 ms

local TweenService = game:GetService("TweenService")
local u5 = {SNAP_TOLERANCE_DEGREES = 0.5}
u5.__index = u5

function u5.normalizeAngle(a1) -- Line: 67; types: a1: number
    return a1 % 360
end

function u5.shortestDelta(a1, a2) -- Line: 71; types: a1: number, a2: number
    return (a2 - a1 + 180) % 360 - 180
end

function u5.new(a1) -- Line: 75; upvalues: u5 (val); types: a1: table?
    local v1 = {
        velocity = 0,
        isDragging = false,
        mode = "idle",
        _target = 0,
        _lastX = 0,
        angle = if not a1 then 0 else if not a1.angle then 0 else a1.angle,
    }
    v1.snap = if not a1 then true else if a1.snap == nil then true else a1.snap
    v1.degreesPerPixel = if not a1 then
        0.5
    else
        if not a1.degreesPerPixel then 0.5 else a1.degreesPerPixel
    v1._samples = {}

    return (setmetatable(v1, u5))
end

function u5.dragStart(a1, a2, a3) -- Line: 91; types: a2: number, a3: number
    a1.isDragging = true
    a1.mode = "idle"
    a1._tween = nil
    a1.velocity = 0
    a1._lastX = a2
    a1._samples = {{time = a3, angle = a1.angle}}
end

function u5.dragMove(a1, a2, a3) -- Line: 100; types: a2: number, a3: number
    if not a1.isDragging then
        return
    end

    a1.angle = a1.angle + (a2 - a1._lastX) * a1.degreesPerPixel
    a1._lastX = a2

    table.insert(
        a1._samples,
        {time = a3, angle = a1.angle}
    )

    while true do
        if not (#a1._samples > 2) or not (0.1 < a3 - a1._samples[1].time) then
            break
        end

        table.remove(a1._samples, 1)
    end
end

function u5.dragEnd(a1, a2) -- Line: 112; types: a2: number
    if not a1.isDragging then
        return
    end

    a1.isDragging = false
    local v1 = 1

    for i = #a1._samples, 2, -1 do
        if 0.05 < a1._samples[i].time - a1._samples[i - 1].time then
            v1 = i
            break
        end
    end

    local v2 = a1._samples[v1]
    local v3 = a1._samples[#a1._samples]
    local v4 = 0

    if v2 and v3 and 0.008 < v3.time - v2.time and a2 - v3.time < 0.08 then
        v4 = (v3.angle - v2.angle) / (v3.time - v2.time)
    end

    a1:release((math.clamp(v4, -1440, 1440)))
end

function u5:release(a2) -- Line: 138; types: a2: number
    self.velocity = a2

    if self.snap then
        local v1 = self.angle + a2 / 4
        local v2 = math.round(v1 / 90) * 90

        if (math.abs(v1 - v2)) <= 30 then
            self.mode = "spring"
            self._target = v2

            return
        end
    end

    self.mode = if not (1 < (math.abs(a2))) then "idle" else "inertia"
end

function u5.tweenBy(a1, a2, a3) -- Line: 152; types: a2: number, a3: number
    a1.isDragging = false
    a1.velocity = 0
    a1.mode = "tween"
    a1._tween = {
        elapsed = 0,
        from = a1.angle,
        to = a1.angle + a2,
        duration = math.max(a3, 0.001),
    }
end

function u5.update(a1, a2) -- Line: 164; upvalues: TweenService (val); types: a2: number
    if not a1.isDragging and a1.mode ~= "idle" then
        local v1
        local v2 = math.min(a2, 0.1)
        local angle = a1.angle

        if a1.mode == "inertia" then
            v1 = math.exp(v2 * -4)
            a1.angle = a1.angle + a1.velocity * (1 - v1) / 4
            a1.velocity = a1.velocity * v1

            if (math.abs(a1.velocity)) < 6 then
                a1.velocity = 0
                a1.mode = "idle"
            end
        else
            local v3

            if a1.mode == "spring" then
                v1 = v2

                while v1 > 1e-06 do
                    v3 = math.min(v1, 0.004166666666666667)
                    a1.velocity = a1.velocity
                        + (-90 * (a1.angle - a1._target) - 18.973665961010276 * a1.velocity)
                            * v3
                    a1.angle = a1.angle + a1.velocity * v3
                    v1 = v1 - v3
                end

                if (math.abs(a1.angle - a1._target)) < 0.05
                    and (math.abs(a1.velocity)) < 0.5 then
                    a1.angle = a1._target
                    a1.velocity = 0
                    a1.mode = "idle"
                end
            elseif a1.mode == "tween" then
                local _tween = a1._tween
                _tween.elapsed = _tween.elapsed + v2
                v3 = math.clamp(_tween.elapsed / _tween.duration, 0, 1)
                local angle_3 = a1.angle
                a1.angle = _tween.from
                    + (_tween.to - _tween.from)
                        * TweenService:GetValue(v3, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
                a1.velocity = if not (v2 > 0) then 0 else (a1.angle - angle_3) / v2

                if v3 >= 1 then
                    a1.angle = _tween.to
                    a1.velocity = 0
                    a1.mode = "idle"
                    a1._tween = nil
                end
            end
        end

        return a1.angle ~= angle
    end

    return false
end

function u5.isSettled(a1) -- Line: 215
    return not a1.isDragging and a1.mode == "idle"
end

return u5
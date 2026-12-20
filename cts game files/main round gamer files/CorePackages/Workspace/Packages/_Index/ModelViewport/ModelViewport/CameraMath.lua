-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.CameraMath
-- Decompile time: 7.47 ms

local Constants = require(script.Parent.Constants)
require(script.Parent.Types)

local u10 = {}

function u10.getPartsBounds(a1) -- Line: 19; types: a1: table
    local CFrame_2, v1, v2, v3, v4
    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        CFrame_2 = j.CFrame
        v4 = j.Size / 2
        v1 = ((CFrame_2.XVector * v4.X):Abs()) + (CFrame_2.YVector * v4.Y):Abs()
            + (CFrame_2.ZVector * v4.Z):Abs()
        v2 = CFrame_2.Position - v1
        v3 = CFrame_2.Position + v1
        v5 = if not v5 then v2 else v5:Min(v2)
        v6 = if not v6 then v3 else v6:Max(v3)
    end

    if v5 and v6 then
        return {cframe = CFrame.new((v5 + v6) / 2), size = v6 - v5}
    end

    return nil
end

function u10.getBoundsRadius(a1, a2) -- Line: 43; types: a1: vector, a2: number
    return (a1 / 2).Magnitude * a2
end

function u10.getFitDistance(a1, a2, a3) -- Line: 49; types: a1: number, a2: number, a3: number
    local v1 = math.rad(a2) / 2
    return a1 / math.sin((math.min(v1, (math.atan((math.tan(v1)) * a3)))))
end

function u10.wrapDeg(a1) -- Line: 56; types: a1: number
    local v1 = a1 % 360

    if v1 > 180 then
        v1 = v1 - 360
    end

    return v1
end

function u10.clampYawDeg(a1, a2) -- Line: 64; upvalues: u10 (val); types: a1: number
    if a2 then
        return (math.clamp(a1, a2.min, a2.max))
    end

    return u10.wrapDeg(a1)
end

function u10.clampPitchDeg(a1, a2) -- Line: 71; upvalues: Constants (val); types: a1: number
    local PitchHardLimitDeg = Constants.PitchHardLimitDeg
    return (math.clamp(if not a2 then a1 else math.clamp(a1, a2.min, a2.max), -PitchHardLimitDeg, PitchHardLimitDeg))
end

function u10.clampPan(a1, a2, a3) -- Line: 77; types: a1: userdata, a2: number, a3: number
    local v1 = a2 * a3

    if a1.Magnitude <= v1 then
        return a1
    end

    if v1 <= 0 then
        return Vector2.zero
    end

    return a1.Unit * v1
end

function u10.applyZoomSteps(a1, a2) -- Line: 89; upvalues: Constants (val); types: a1: number, a2: number
    return a1 * Constants.ZoomBasePerStep ^ (-a2)
end

function u10.getStudsPerPixel(a1, a2, a3, a4)
    -- Line: 94
    -- upvalues: u10 (val)
    -- types: a2: number, a3: number, a4: number
    return 2 * ((u10.getFitDistance(a1.radius, a2, a3)) * a1.zoomScale)
        * math.tan((math.rad(a2)) / 2)
        / a4
end

function u10.getCameraCFrame(a1, a2, a3) -- Line: 106; upvalues: u10 (val); types: a2: number, a3: number
    local v1 = (u10.getFitDistance(a1.radius, a2, a3)) * a1.zoomScale
    return (CFrame.new(a1.target))
        * CFrame.Angles(0, math.rad(a1.yawDeg) + 3.141592653589793, 0)
        * CFrame.Angles(math.rad(-a1.pitchDeg), 0, 0)
        * CFrame.new(a1.pan.X, a1.pan.Y, v1)
end

function u10.lerpState(a1, a2, a3, a4) -- Line: 114; upvalues: u10 (val); types: a3: number, a4: boolean
    local v1 = a2.yawDeg - a1.yawDeg

    if a4 then
        v1 = u10.wrapDeg(v1)
    end

    local v2 = a1.yawDeg + v1 * a3

    return {
        target = a1.target:Lerp(a2.target, a3),
        radius = a1.radius + (a2.radius - a1.radius) * a3,
        yawDeg = if not a4 then v2 else u10.wrapDeg(v2),
        pitchDeg = a1.pitchDeg + (a2.pitchDeg - a1.pitchDeg) * a3,
        zoomScale = a1.zoomScale + (a2.zoomScale - a1.zoomScale) * a3,
        pan = a1.pan:Lerp(a2.pan, a3),
    }
end

function u10.fitCameraToBounds(a1, a2, a3)
    -- Line: 131
    -- upvalues: Constants (val), u10 (val)
    -- types: a1: Vector2, a2: vector, a3: table?
    local fieldOfViewDeg = a3 and a3.fieldOfViewDeg or Constants.DefaultFieldOfViewDeg
    local aspectRatio = a3 and a3.aspectRatio or 1
    local padding = a3 and a3.padding or Constants.DefaultPadding
    local v1 = {zoomScale = 1, target = a1.Position, radius = u10.getBoundsRadius(a2, padding)}
    v1.yawDeg = a3 and a3.yawDeg or 0
    v1.pitchDeg = a3 and a3.pitchDeg or 0
    v1.pan = Vector2.zero
    local v2 = u10.getFitDistance(v1.radius, fieldOfViewDeg, aspectRatio)

    return (u10.getCameraCFrame(v1, fieldOfViewDeg, aspectRatio)), v2
end

return u10
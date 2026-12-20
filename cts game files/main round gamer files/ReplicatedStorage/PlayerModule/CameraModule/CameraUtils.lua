-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.CameraUtils
-- Decompile time: 18.52 ms

local u0 = {}

local function round(a1) -- Line: 3; types: a1: number
    return (math.floor(a1 + 0.5))
end

local u2 = {}
u2.__index = u2

function u2.new(a1, a2) -- Line: 10; upvalues: u2 (val)
    return (setmetatable(
        {vel = 0, freq = a1, goal = a2, pos = a2},
        u2
    ))
end

function u2.step(a1, a2) -- Line: 19; types: a1: table, a2: number
    local v1 = a1.freq * 2 * 3.141592653589793
    local goal = a1.goal
    local pos = a1.pos
    local vel = a1.vel
    local v2 = pos - goal
    local v3 = math.exp(-v1 * a2)
    local v4 = (v2 * (v1 * a2 + 1) + vel * a2) * v3 + goal
    local v5 = (vel * (1 - v1 * a2) - v2 * (v1 * v1 * a2)) * v3
    a1.pos = v4
    a1.vel = v5

    return v4
end

u0.Spring = u2

function u0.map(a1, a2, a3, a4, a5) -- Line: 40; types: a1: number, a2: number, a3: number, a4: number, a5: number
    return (a1 - a2) * (a5 - a4) / (a3 - a2) + a4
end

function u0.mapClamp(a1, a2, a3, a4, a5)
    -- Line: 44
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    return (math.clamp((a1 - a2) * (a5 - a4) / (a3 - a2) + a4, math.min(a4, a5), (math.max(a4, a5))))
end

function u0.getLooseBoundingSphere(a1) -- Line: 52; types: a1: table
    local Magnitude, Magnitude_2, Magnitude_3
    local v1 = table.create(#a1)

    for k, v in pairs(a1) do
        v1[k] = v.Position
    end

    local v2 = v1[1]
    local v3 = v2
    local v4 = 0

    for i, i2 in ipairs(v1) do
        Magnitude_3 = (i2 - v2).Magnitude

        if v4 < Magnitude_3 then
            v3 = i2
            v4 = Magnitude_3
        end
    end

    v4 = v3
    v2 = 0

    for i3, j in ipairs(v1) do
        Magnitude_2 = (j - v3).Magnitude

        if v2 < Magnitude_2 then
            v4 = j
            v2 = Magnitude_2
        end
    end

    v2 = (v3 + v4) * 0.5
    local v5 = (v3 - v4).Magnitude * 0.5

    for i4, k2 in ipairs(v1) do
        Magnitude = (k2 - v2).Magnitude

        if v5 < Magnitude then
            v2 = v2 + (Magnitude - v5) * 0.5 * (k2 - v2).Unit
            v5 = (Magnitude + v5) * 0.5
        end
    end

    return v2, v5
end

function u0.sanitizeAngle(a1) -- Line: 101; types: a1: number
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

function u0.Round(a1, a2) -- Line: 105; types: a1: number, a2: number
    local v1 = 10 ^ a2
    return math.floor(a1 * v1 + 0.5) / v1
end

function u0.IsFinite(a1) -- Line: 110; types: a1: number
    local v1 = false

    if a1 == a1 then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 ~= (-1 / 0)
        end
    end

    return v1
end

function u0.IsFiniteVector3(a1) -- Line: 114; upvalues: u0 (val); types: a1: vector
    return u0.IsFinite(a1.X)
        and u0.IsFinite(a1.Y) and u0.IsFinite(a1.Z)
end

function u0.GetAngleBetweenXZVectors(a1, a2) -- Line: 118; types: a1: vector, a2: vector
    return (math.atan2(a2.X * a1.Z - a2.Z * a1.X, a2.X * a1.X + a2.Z * a1.Z))
end

function u0.RotateVectorByAngleAndRound(a1, a2, a3) -- Line: 122; types: a1: vector, a2: number, a3: number
    if not (0 < a1.Magnitude) then
        return 0
    end

    local unit = a1.unit
    local v1 = math.atan2(unit.z, unit.x)

    return math.floor(((math.atan2(unit.z, unit.x)) + a2) / a3 + 0.5) * a3
        - v1
end

local function SCurveTranform(a1) -- Line: 134; types: a1: number
    local v1 = math.clamp(a1, -1, 1)

    if v1 >= 0 then
        return v1 * 0.35 / (0.35 - v1 + 1)
    end

    return -(-v1 * 0.8 / (v1 + 0.8 + 1))
end

local function toSCurveSpace(a1) -- Line: 143; types: a1: number
    return (math.abs(a1) * 2 - 1) * 1.1 - 0.1
end

local function fromSCurveSpace(a1) -- Line: 147; types: a1: number
    return a1 / 2 + 0.5
end

function u0.GamepadLinearToCurve(a1) -- Line: 151; types: a1: userdata
    local function onAxis(a1) -- Line: 152
        local v1 = 1

        if a1 < 0 then
            v1 = -1
        end

        local v2 = math.clamp(((math.abs((math.abs(a1)))) * 2 - 1) * 1.1 - 0.1, -1, 1)

        return (math.clamp(((if not (v2 >= 0) then -(-v2 * 0.8 / (v2 + 0.8 + 1)) else v2 * 0.35 / (0.35 - v2 + 1)) / 2 + 0.5) * v1, -1, 1))
    end

    local new = Vector2.new
    local x = a1.x
    local v1 = 1

    if x < 0 then
        v1 = -1
    end

    local v2 = math.clamp(((math.abs((math.abs(x)))) * 2 - 1) * 1.1 - 0.1, -1, 1)
    local v3 = math.clamp(((if not (v2 >= 0) then -(-v2 * 0.8 / (v2 + 0.8 + 1)) else v2 * 0.35 / (0.35 - v2 + 1)) / 2 + 0.5) * v1, -1, 1)
    local y = a1.y
    local v4 = 1

    if y < 0 then
        v4 = -1
    end

    local v5 = math.clamp(((math.abs((math.abs(y)))) * 2 - 1) * 1.1 - 0.1, -1, 1)

    return new(v3, (math.clamp(((if not (v5 >= 0) then -(-v5 * 0.8 / (v5 + 0.8 + 1)) else v5 * 0.35 / (0.35 - v5 + 1)) / 2 + 0.5) * v4, -1, 1)))
end

function u0.ConvertCameraModeEnumToStandard(a1) -- Line: 164
    if a1 == Enum.TouchCameraMovementMode.Default then
        return Enum.ComputerCameraMovementMode.Follow
    end

    if a1 == Enum.ComputerCameraMovementMode.Default then
        return Enum.ComputerCameraMovementMode.Classic
    end

    if a1 ~= Enum.TouchCameraMovementMode.Classic
        and a1 ~= Enum.DevTouchCameraMovementMode.Classic
        and a1 ~= Enum.DevComputerCameraMovementMode.Classic
        and a1 ~= Enum.ComputerCameraMovementMode.Classic then
        if a1 ~= Enum.TouchCameraMovementMode.Follow
            and a1 ~= Enum.DevTouchCameraMovementMode.Follow
            and a1 ~= Enum.DevComputerCameraMovementMode.Follow
            and a1 ~= Enum.ComputerCameraMovementMode.Follow then
            if a1 ~= Enum.TouchCameraMovementMode.Orbital
                and a1 ~= Enum.DevTouchCameraMovementMode.Orbital
                and a1 ~= Enum.DevComputerCameraMovementMode.Orbital
                and a1 ~= Enum.ComputerCameraMovementMode.Orbital then
                if a1 ~= Enum.ComputerCameraMovementMode.CameraToggle
                    and a1 ~= Enum.DevComputerCameraMovementMode.CameraToggle then
                    if a1 ~= Enum.DevTouchCameraMovementMode.UserChoice
                        and a1 ~= Enum.DevComputerCameraMovementMode.UserChoice then
                        return Enum.ComputerCameraMovementMode.Classic
                    end

                    return Enum.DevComputerCameraMovementMode.UserChoice
                end

                return Enum.ComputerCameraMovementMode.CameraToggle
            end

            return Enum.ComputerCameraMovementMode.Orbital
        end

        return Enum.ComputerCameraMovementMode.Follow
    end

    return Enum.ComputerCameraMovementMode.Classic
end

return u0
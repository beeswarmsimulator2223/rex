-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RCSRadarModule
-- Decompile time: 3.76 ms

local u0 = {
    DEFAULT_PARAMS = {
        front = 20,
        side = 30,
        rear = 30,
        top = 30,
        p = 1,
    },
    REF_SIGMA = 10,
    ALPHA = 1,
    MIN_SCALE = 0.0001,
}

local function blend(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 15
    -- types: a1: userdata, a2: vector, a3: number, a4: number, a5: number, a6: number, a7: number
    local Unit = (a2 - a1.Position).Unit
    local v1 = math.max(0, (a1.LookVector:Dot(Unit))) ^ a3
    local v2 = math.max(0, -(a1.LookVector:Dot(Unit))) ^ a3
    local v3 = math.abs((a1.RightVector:Dot(Unit))) ^ a3
    local v4 = math.abs((a1.UpVector:Dot(Unit))) ^ a3
    local v5 = v1 + v2 + v3 + v4 + 1e-09

    return (v1 * a4 + v3 * a5 + v2 * a6 + v4 * a7) / v5
end

function u0.rcs(a1, a2, a3)
    -- Line: 25
    -- upvalues: u0 (val), blend (val)
    -- types: a1: userdata, a2: vector, a3: table?
    local DEFAULT_PARAMS = a3 or u0.DEFAULT_PARAMS
    return (blend(a1, a2, DEFAULT_PARAMS.p or u0.DEFAULT_PARAMS.p, DEFAULT_PARAMS.front or u0.DEFAULT_PARAMS.front, DEFAULT_PARAMS.side or u0.DEFAULT_PARAMS.side, DEFAULT_PARAMS.rear or u0.DEFAULT_PARAMS.rear, DEFAULT_PARAMS.top or u0.DEFAULT_PARAMS.top))
end

function u0.rangeScale(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number?, a3: number?, a4: number?
    return (math.clamp((a1 / (a2 or u0.REF_SIGMA)) ^ (a3 or u0.ALPHA), a4 or u0.MIN_SCALE, 1))
end

function u0.getParamsFromPart(a1) -- Line: 45; upvalues: u0 (val); types: a1: userdata?
    if not a1 then
        return u0.DEFAULT_PARAMS
    end

    local v1 = {}
    local Attribute = a1:GetAttribute("RCSFront") or u0.DEFAULT_PARAMS.front
    v1.front = Attribute
    local Attribute_2 = a1:GetAttribute("RCSSide") or u0.DEFAULT_PARAMS.side
    v1.side = Attribute_2
    local Attribute_3 = a1:GetAttribute("RCSRear") or u0.DEFAULT_PARAMS.rear
    v1.rear = Attribute_3
    local Attribute_4 = a1:GetAttribute("RCSTop") or u0.DEFAULT_PARAMS.top
    v1.top = Attribute_4
    v1.p = u0.DEFAULT_PARAMS.p

    return v1
end

return u0
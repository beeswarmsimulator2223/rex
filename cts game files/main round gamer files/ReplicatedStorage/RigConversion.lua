-- Script path: game:GetService("ReplicatedStorage").RigConversion
-- Decompile time: 16.28 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u5 = {GRAVITY_MS2 = 9.8, WATER_KG_PER_M3 = 1000}
u5.Scales = {Yesssss = 2, CleanRigging = 35 / u5.GRAVITY_MS2}
u5.SCALE_GEOMETRY = true
u5.DENSITY_MIN = 0.0001
u5.DENSITY_MAX = 100
u5.RIG_SCALE_ATTRIBUTE = "RigStudsPerMeter"
u5.AUTHORED_DENSITY_ATTRIBUTE = "authored_density"

local function ratio(a1, a2) -- Line: 17
    return a2 / a1
end

function u5.WorldStudsPerMeter() -- Line: 21; upvalues: ReplicatedStorage (val), u5 (val)
    local Constants = ReplicatedStorage:FindFirstChild("Constants")
        or ReplicatedStorage:FindFirstChild("Contstants")

    if Constants and Constants:IsA("ModuleScript") then
        local success, err = pcall(require, Constants)

        if success and type(err) == "table" then
            local v1 = tonumber(err.Scale) or tonumber(err.StudsPerMeter)

            if v1 and v1 > 0 then
                return v1
            end
        end
    end

    return u5.Scales.CleanRigging
end

function u5.Length(a1, a2) -- Line: 36
    return a2 / a1
end

function u5.Speed(a1, a2) -- Line: 40
    return a2 / a1
end

function u5.Acceleration(a1, a2) -- Line: 44
    return a2 / a1
end

function u5.Mass(a1, a2) -- Line: 48
    return 1
end

function u5.Weight(a1, a2) -- Line: 52
    return a2 / a1
end

function u5.RobloxMass(a1, a2) -- Line: 56
    local v1 = a2 / a1
    return v1 * v1 * v1
end

function u5.RobloxForce(a1, a2) -- Line: 61
    local v1 = a2 / a1
    return v1 * v1 * v1 * v1
end

function u5.Density(a1, a2) -- Line: 66; upvalues: u5 (val)
    if u5.SCALE_GEOMETRY then
        return 1
    end

    return u5.RobloxMass(a1, a2)
end

function u5.MeshLength(a1, a2) -- Line: 73; upvalues: u5 (val)
    if u5.SCALE_GEOMETRY then
        return a2 / a1
    end

    return 1
end

function u5.MeshArea(a1, a2) -- Line: 80; upvalues: u5 (val)
    local v1 = u5.MeshLength(a1, a2)
    return v1 * v1
end

function u5.Inertia(a1, a2) -- Line: 85; upvalues: u5 (val)
    local v1 = u5.MeshLength(a1, a2)
    return u5.RobloxMass(a1, a2) * v1 * v1
end

function u5.RobloxTorque(a1, a2) -- Line: 90; upvalues: u5 (val)
    return u5.Inertia(a1, a2)
end

function u5.Coefficient(a1, a2) -- Line: 94
    local v1 = a2 / a1
    return v1 * v1
end

function u5.MomentCoefficient(a1, a2) -- Line: 99; upvalues: u5 (val)
    local v1 = a2 / a1
    return (u5.RobloxTorque(a1, a2))
        / (v1 * v1 * u5.MeshArea(a1, a2) * u5.MeshLength(a1, a2))
end

function u5.Arm(a1, a2) -- Line: 104; upvalues: u5 (val)
    return (u5.RobloxTorque(a1, a2)) / u5.RobloxForce(a1, a2)
end

function u5.SpringRate(a1, a2) -- Line: 108; upvalues: u5 (val)
    return (u5.RobloxForce(a1, a2)) / u5.MeshLength(a1, a2)
end

function u5.SpringDamping(a1, a2) -- Line: 112; upvalues: u5 (val)
    return (math.sqrt((u5.SpringRate(a1, a2)) * (u5.RobloxMass(a1, a2))))
end

function u5.Factors(a1, a2) -- Line: 116; upvalues: u5 (val)
    return {
        Length = u5.Length(a1, a2),
        Speed = u5.Speed(a1, a2),
        Acceleration = u5.Acceleration(a1, a2),
        Mass = u5.Mass(a1, a2),
        Weight = u5.Weight(a1, a2),
        Density = u5.Density(a1, a2),
        RobloxMass = u5.RobloxMass(a1, a2),
        RobloxForce = u5.RobloxForce(a1, a2),
        RobloxTorque = u5.RobloxTorque(a1, a2),
        Arm = u5.Arm(a1, a2),
        Inertia = u5.Inertia(a1, a2),
        MeshLength = u5.MeshLength(a1, a2),
        MeshArea = u5.MeshArea(a1, a2),
        Coefficient = u5.Coefficient(a1, a2),
        MomentCoefficient = u5.MomentCoefficient(a1, a2),
        SpringRate = u5.SpringRate(a1, a2),
        SpringDamping = u5.SpringDamping(a1, a2),
    }
end

function u5.Gravity(a1) -- Line: 138; upvalues: u5 (val)
    local GRAVITY_MS2 = u5.GRAVITY_MS2
    return GRAVITY_MS2 * (a1 or u5.WorldStudsPerMeter())
end

function u5.KgPerRobloxMass(a1) -- Line: 142; upvalues: u5 (val)
    local v1 = a1 or u5.WorldStudsPerMeter()
    return u5.WATER_KG_PER_M3 / (v1 * v1 * v1)
end

function u5.ConvertDensity(a1, a2, a3) -- Line: 147; upvalues: u5 (val)
    return a1 * u5.Density(a2, a3)
end

function u5.RigStudsPerMeter(a1) -- Line: 151; upvalues: u5 (val)
    local v1 = tonumber((a1:GetAttribute(u5.RIG_SCALE_ATTRIBUTE)))

    if v1 and v1 > 0 then
        return v1
    end

    return u5.Scales.CleanRigging
end

local function writeDensity(a1, a2) -- Line: 159
    local CurrentPhysicalProperties = a1.CurrentPhysicalProperties
    a1.CustomPhysicalProperties = PhysicalProperties.new(a2, CurrentPhysicalProperties.Friction, CurrentPhysicalProperties.Elasticity, CurrentPhysicalProperties.FrictionWeight, CurrentPhysicalProperties.ElasticityWeight)
end

function u5.ConvertModel(a1, a2) -- Line: 165; upvalues: u5 (val)
    local AUTHORED_DENSITY_ATTRIBUTE, AUTHORED_DENSITY_ATTRIBUTE_2, CurrentPhysicalProperties, Density, v1, v2, v3
    local v4 = u5.RigStudsPerMeter(a1)
    local v5 = a2 or u5.WorldStudsPerMeter()

    a1:SetAttribute(u5.RIG_SCALE_ATTRIBUTE, v4)

    if u5.SCALE_GEOMETRY and a1:IsA("Model") then
        a1:ScaleTo((u5.MeshLength(v4, v5)))
    end

    local v6 = 0
    local v7 = 0

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            AUTHORED_DENSITY_ATTRIBUTE = u5.AUTHORED_DENSITY_ATTRIBUTE
            Density = tonumber((v:GetAttribute(AUTHORED_DENSITY_ATTRIBUTE)))

            if Density == nil then
                Density = v.CurrentPhysicalProperties.Density
                AUTHORED_DENSITY_ATTRIBUTE_2 = u5.AUTHORED_DENSITY_ATTRIBUTE

                v:SetAttribute(AUTHORED_DENSITY_ATTRIBUTE_2, Density)
            end

            v2 = u5.ConvertDensity(Density, v4, v5)
            v1 = math.clamp(v2, u5.DENSITY_MIN, u5.DENSITY_MAX)
            v3 = math.abs(v1 - v2)

            if math.max(v2, u5.DENSITY_MIN) * 1e-06 < v3 and not v.Massless then
                v7 = v7 + 1
            end

            CurrentPhysicalProperties = v.CurrentPhysicalProperties
            v.CustomPhysicalProperties = PhysicalProperties.new(v1, CurrentPhysicalProperties.Friction, CurrentPhysicalProperties.Elasticity, CurrentPhysicalProperties.FrictionWeight, CurrentPhysicalProperties.ElasticityWeight)
            v6 = v6 + 1
        end
    end

    if v7 > 0 then
        warn(("[RigConversion] %s: %d massive part(s) left the %.4f-%.0f density range converting %.4f -> %.4f studs/m"):format(a1:GetFullName(), v7, u5.DENSITY_MIN, u5.DENSITY_MAX, v4, v5))
    end

    return v6, (u5.Density(v4, v5)), u5.MeshLength(v4, v5)
end

function u5.RestoreModel(a1) -- Line: 196; upvalues: u5 (val)
    local AUTHORED_DENSITY_ATTRIBUTE, AUTHORED_DENSITY_ATTRIBUTE_2, CurrentPhysicalProperties, v1, v2
    local v3 = 0

    if u5.SCALE_GEOMETRY and a1:IsA("Model") then
        a1:ScaleTo(1)
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            AUTHORED_DENSITY_ATTRIBUTE = u5.AUTHORED_DENSITY_ATTRIBUTE
            v1 = tonumber((v:GetAttribute(AUTHORED_DENSITY_ATTRIBUTE)))

            if v1 ~= nil then
                v2 = math.clamp(v1, u5.DENSITY_MIN, u5.DENSITY_MAX)
                CurrentPhysicalProperties = v.CurrentPhysicalProperties
                v.CustomPhysicalProperties = PhysicalProperties.new(v2, CurrentPhysicalProperties.Friction, CurrentPhysicalProperties.Elasticity, CurrentPhysicalProperties.FrictionWeight, CurrentPhysicalProperties.ElasticityWeight)
                AUTHORED_DENSITY_ATTRIBUTE_2 = u5.AUTHORED_DENSITY_ATTRIBUTE

                v:SetAttribute(AUTHORED_DENSITY_ATTRIBUTE_2, nil)

                v3 = v3 + 1
            end
        end
    end

    return v3
end

function u5.ApplyWorldGravity() -- Line: 214; upvalues: u5 (val)
    local v1 = u5.Gravity()

    if workspace.Gravity ~= v1 then
        workspace.Gravity = v1
    end

    return v1
end

return u5
-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.PlaneLock
-- Decompile time: 12.04 ms

local u0 = {}
u0.__index = u0
local u1 = {
    Vehicles = true,
    VehiclesSim = true,
    VehiclesGarage = true,
    Helicopters = true,
    Drones = true,
    Projectiles = true,
    DestructibleObjects = true,
    breakables = true,
    Crates = true,
    CapPoints = true,
    Spawns = true,
    SpawnNode = true,
    Interactive = true,
    modifiers = true,
    _temp = true,
    Eggs = true,
}
local u5 = setmetatable(
    {},
    {__mode = "k"}
)

local function describe(a1) -- Line: 38; upvalues: u5 (val)
    local Parent
    local v1 = u5[a1]

    if v1 and v1.parent == a1.Parent then
        return v1
    end

    v1 = {slab = false, character = false, parent = a1.Parent}
    local v2 = a1
    local v3 = a1

    while v2 do
        if v2:IsA("Model") and v2:FindFirstChildWhichIsA("Humanoid") then
            v1.character = true
        end

        Parent = v2.Parent

        if Parent == workspace then
            v1.root = v2.Name
            break
        end

        if Parent == nil then
            break
        end

        v2 = Parent
    end

    local Size = v3.Size
    local X = Size.X
    local Y = Size.Y
    local Z = Size.Z

    if X < Y then
        local v4 = Y
        Y = X
        X = v4
    end

    if Y < Z then
        Y = Z
    end

    if X < Y then
        Y = X
    end

    v1.slab = Y >= 8
    u5[v3] = v1

    return v1
end

local function isStructure(a1, a2) -- Line: 78; upvalues: describe (val), u1 (val)
    if a1 and a1:IsA("BasePart") then
        if a1:IsA("Terrain") then
            return false, "terrain"
        end

        if not a1.Anchored then
            return false, "not anchored"
        end

        if not a1.CanCollide then
            return false, "not collidable"
        end

        local v1 = describe(a1)

        if v1.character then
            return false, "character"
        end

        if not v1.root then
            return false, "no workspace root"
        end

        if u1[v1.root] then
            return false, "dynamic root " .. v1.root
        end

        if not v1.slab and not a2 then
            return false, "too small (needs 2 dims >= " .. 8 .. ")"
        end

        return true, nil
    end

    return false, "not a part"
end

local function improvedAimEnabled() -- Line: 108
    local v1
    local Attribute = workspace:GetAttribute("improved_turret_aim")

    if Attribute ~= nil then
        v1 = true

        if Attribute ~= true then
            v1 = Attribute == 1
        end

        return v1
    end

    local ImprovedTurretAim = shared.ImprovedTurretAim

    if ImprovedTurretAim == nil then
        return false
    end

    if typeof(ImprovedTurretAim) == "Instance" then
        ImprovedTurretAim = ImprovedTurretAim.Value
    end

    v1 = true

    if ImprovedTurretAim ~= true then
        v1 = ImprovedTurretAim == 1
    end

    return v1
end

function u0.isEnabled() -- Line: 123
    local Attribute = workspace:GetAttribute("improved_turret_aim")

    if Attribute ~= nil then
        if Attribute ~= true then
            return Attribute == 1
        end

        return true
    end

    local ImprovedTurretAim = shared.ImprovedTurretAim

    if ImprovedTurretAim == nil then
        return false
    end

    if typeof(ImprovedTurretAim) == "Instance" then
        ImprovedTurretAim = ImprovedTurretAim.Value
    end

    local v1 = true

    if ImprovedTurretAim ~= true then
        v1 = ImprovedTurretAim == 1
    end

    return v1
end

function u0.new(a1) -- Line: 127; upvalues: u0 (val)
    shared.planeLockActive = false
    shared.planeLockClamping = false

    return (setmetatable(
        {blend = 0, active = false, module = a1},
        u0
    ))
end

function u0.step(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 139; upvalues: isStructure (val)
    local v1, v2, v3
    a1.gunPos = a4
    local Attribute = workspace:GetAttribute("improved_turret_aim")

    if Attribute == nil then
        local ImprovedTurretAim = shared.ImprovedTurretAim

        if ImprovedTurretAim ~= nil then
            if typeof(ImprovedTurretAim) == "Instance" then
                ImprovedTurretAim = ImprovedTurretAim.Value
            end

            v3 = true

            if ImprovedTurretAim ~= true then
                v3 = ImprovedTurretAim == 1
            end
        else
            v3 = false
        end
    else
        v3 = true

        if Attribute ~= true then
            v3 = Attribute == 1
        end
    end

    if not v3 then
        a8 = true
    end

    v3 = false
    local v4 = 0
    local v5 = nil

    if not a8 and a5 and a6 and a7 and a4 then
        local Magnitude = (a6 - a4).Magnitude
        v1, v2 = isStructure(a5, a1.active)

        if not v1 then
            v5 = v2
        elseif not (Magnitude > 280) then
            local v6 = math.abs(a7.Y)

            if not (v6 > 0.35) then
                v3 = true
                v6 = a6 - a4

                if 0.001 < v6.Magnitude then
                    v4 = (math.asin((math.clamp(v6.Unit.Y, -1, 1))))
                        - math.asin((math.clamp(a3.Y, -1, 1)))
                end
            else
                v5 = ("face too flat (|n.Y|=%.2f > %.2f)"):format(math.abs(a7.Y), 0.35)
            end
        else
            v5 = ("too far (%.0f > %d)"):format(Magnitude, 280)
        end
    end

    local active = v3 and (a1.active or v4 > 0.04363323129985824)
    v1 = tick()

    if active then
        a1.lastQualified = v1
    elseif a1.active
        and a1.lastQualified
        and v1 - a1.lastQualified < 0.12
        and a1.ceiling then
        active = true
    end

    if v3 and not active then
        v5 = ("lift %.1f deg below acquire threshold %.1f"):format(math.deg(v4), 2.5)
    end

    if active then
        if not a1.active and a5 and workspace:GetAttribute("planelock_debug") then
            warn(("[planelock] LOCK %s -- cap %.1f deg (lift %.1f)"):format(a5.Name, math.deg((math.asin((math.clamp(a3.Y, -1, 1))))), (math.deg(v4))))
        end

        a1.ceiling = math.asin((math.clamp(a3.Y, -1, 1)))
    elseif a1.blend <= 0.001 then
        a1.ceiling = nil
    end

    v2 = active and a1.ceiling ~= nil
    a1.active = v2

    if not a5 or not v5 then
        if not v5 then
            a1.lastReject = nil
        end
    elseif workspace:GetAttribute("planelock_debug") then
        v1 = (tostring(a5)) .. v5

        if v1 ~= a1.lastReject then
            a1.lastReject = v1
            warn(("[planelock] REJECT %s (%s) -- %s"):format(a5.Name, a5.ClassName, v5))
        end
    elseif not v5 then
        a1.lastReject = nil
    end

    local v7 = if not a1.active then 0 else 1

    if not (a1.blend < v7) then
        a1.blend = a1.blend
            + (v7 - a1.blend) * (1 - math.exp(-(math.max(a2, 0)) / 0.09))

        if a1.blend < 0.001 then
            a1.blend = 0
        end
    else
        a1.blend = v7
    end

    v7 = false

    if 0 < a1.blend and a1.ceiling and a6 and a4 then
        v5 = a6 - a4
        v4 = math.sqrt(v5.X * v5.X + v5.Z * v5.Z)
        v2 = false

        if v4 > 0.05 then
            v2 = a1.ceiling < (math.atan2(v5.Y, v4))
        end

        v7 = v2
    end

    shared.planeLockClamping = v7
    local _shared = shared
    _shared.planeLockActive = 0 < a1.blend

    return 0 < a1.blend
end

function u0.apply(a1, a2) -- Line: 224
    local blend = a1.blend

    if not (blend <= 0) and a1.ceiling and a2 and a1.gunPos then
        local gunPos = a1.gunPos
        local v1 = a2 - gunPos
        local X = v1.X
        local Z = v1.Z
        local v2 = math.sqrt(X * X + Z * Z)

        if v2 < 0.05 then
            return a2
        end

        local v3 = math.atan2(v1.Y, v2)

        if v3 <= a1.ceiling then
            return a2
        end

        return (Vector3.new(gunPos.X + X, gunPos.Y + v2 * math.tan((math.clamp(v3 + (a1.ceiling - v3) * blend, -1.4835298641951802, 1.4835298641951802))), gunPos.Z + Z))
    end

    return a2
end

return u0
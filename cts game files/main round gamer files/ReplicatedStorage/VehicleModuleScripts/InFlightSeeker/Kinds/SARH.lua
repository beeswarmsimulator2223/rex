-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InFlightSeeker.Kinds.SARH
-- Decompile time: 12.83 ms

local RCSRadarModule = require(game.ReplicatedStorage.VehicleModuleScripts.TurretControls.Radar.RCSRadarModule)
local v1 = {
    name = "SARH",
    skipLOS = true,
    honoursFlares = false,
    smokeBlocks = false,
    noReacquire = true,
    illuminationLock = true,
}
local u15 = {}
local v2 = {offset = Vector3.new(0, 0, 0), weight = 5}
local v3 = {offset = Vector3.new(1, 0, 0), weight = 0.5}
local v4 = {offset = Vector3.new(-1, 0, 0), weight = 0.5}
local v5 = {offset = Vector3.new(0, 1, 0), weight = 0.5}
local v6 = {offset = Vector3.new(0, -1, 0), weight = 0.5}
local v7 = {offset = Vector3.new(0, 0, 1), weight = 0.5}
local v8 = {offset = Vector3.new(0, 0, -1), weight = 0.5}
local v9 = {offset = Vector3.new(1, 1, 1), weight = 0.25}
local v10 = {offset = Vector3.new(1, 1, -1), weight = 0.25}
local v11 = {offset = Vector3.new(-1, 1, 1), weight = 0.25}
local v12 = {offset = Vector3.new(-1, 1, -1), weight = 0.25}
local v13 = {offset = Vector3.new(1, -1, 1), weight = 0.25}
local v14 = {offset = Vector3.new(1, -1, -1), weight = 0.25}
local v15 = {offset = Vector3.new(-1, -1, 1), weight = 0.25}
local v16 = {offset = Vector3.new(-1, -1, -1), weight = 0.25}
u15[1] = v2
u15[2] = v3
u15[3] = v4
u15[4] = v5
u15[5] = v6
u15[6] = v7
u15[7] = v8
u15[8] = v9
u15[9] = v10
u15[10] = v11
u15[11] = v12
u15[12] = v13
u15[13] = v14
u15[14] = v15
u15[15] = v16

local function getPoints(a1) -- Line: 34; upvalues: u15 (val)
    if a1 and a1.Parent then
        local v1
        local success, err = pcall(function() -- Line: 36; upvalues: a1 (val)
            return a1.Size
        end)

        if not success then
            return {}
        end

        local CFrame = a1.CFrame
        local v2 = err * 0.5
        local v3 = table.create(#u15)

        for i, v in ipairs(u15) do
            v1 = {
                position = CFrame:PointToWorldSpace(v.offset * v2),
                weight = v.weight,
            }
            v3[i] = v1
        end

        return v3
    end

    return {}
end

local function calculateRCSStrength(a1, a2) -- Line: 51; upvalues: RCSRadarModule (val)
    return RCSRadarModule.rcs(a1.CFrame, a2, (RCSRadarModule.getParamsFromPart(a1)))
end

local function calculateSARHLockStrength(a1, a2, a3, a4) -- Line: 56
    local v1 = math.max(a2, a4) ^ 1.5
    local v2 = a1 ^ 1.5

    return a3 * 630 * v2 / v1
end

local function calcLock(a1, a2, a3, a4, a5, a6, a7) -- Line: 63; upvalues: RCSRadarModule (val), getPoints (val)
    local Magnitude, position, v1, v2, v3, v4

    if not a1[1] then
        a1 = {a1}
    end

    local v5 = Vector3.new(0, 0, 0)
    local v6 = 0
    local v7 = 0
    local v8 = 0
    local v9 = 0
    local v10, v11, v12, v13, v14, v15 = a6, a5, a2, a3, a4, a7

    for i, v in ipairs(a1) do
        if v and v.Parent then
            v2 = RCSRadarModule.getParamsFromPart(v)
            v1 = RCSRadarModule.rcs(v.CFrame, v12, v2)
            v3 = 0

            for i2, i3 in ipairs((getPoints(v))) do
                position = i3.position

                if v15(position, v12, v13, v14) then
                    v4 = i3.weight * v1
                    v5 = v5 + position * v4
                    v6 = v6 + v4
                    v3 = v3 + 1
                end
            end

            if v3 > 0 then
                Magnitude = (v.Position - v12).Magnitude
                v7 = v7 + v1
                v8 = v8 + Magnitude
                v9 = v9 + 1
            end
        end
    end

    if v9 > 0 and v6 > 0 then
        v8 = v8 / v9
        local v16 = v5 / v6
        v2 = math.max(v8, v10.MIN_DISTANCE) ^ 1.5
        v1 = v7 ^ 1.5

        return v11 * 630 * v1 / v2, v16
    end

    return 0, nil
end

local function resolveVehicle(a1) -- Line: 105
    if a1 and a1:IsA("Attachment") then
        a1 = a1.Parent
    end

    if a1 and a1:IsA("Model") then
        a1 = a1.PrimaryPart or a1
    end

    local Parent_2 = a1

    while Parent_2 do
        if not Parent_2.Parent then
            break
        end

        if Parent_2.Parent ~= workspace.Vehicles and Parent_2.Parent ~= workspace.Drones then
            Parent_2 = Parent_2.Parent
            continue
        end

        return Parent_2, Parent_2.Parent
    end

    return nil, nil
end

function v1.collectTargets(a1, a2, a3, a4, a5, a6) -- Line: 118; upvalues: resolveVehicle (val), calcLock (val)
    local v1
    local v2 = getmetatable(a1)
    local CONFIG = v2.CONFIG
    local inFOV = v2.inFOV
    local shell = a1.shell

    if shell and not shell:GetAttribute("GoneDumb") and shell:GetAttribute("aouAuthoritative") then
        local aov = shell:FindFirstChild("aov")

        if aov and aov.Value == nil then
            shell:SetAttribute("GoneDumb", true)
        end
    end

    if shell and shell:GetAttribute("GoneDumb") then
        a1.lockedobj = nil
        a1.bestpos = nil

        return
    end

    if not a1.sarhDesignatedVehicle then
        local v3
        local lockedobj = a1.lockedobj or a1.lasttarget

        if not lockedobj then
            return
        end

        v3, v1 = resolveVehicle(lockedobj)

        if v3 then
            a1.sarhDesignatedVehicle = v3
            a1.sarhDesignatedContainer = v1
        elseif not lockedobj:IsA("BasePart") then
            return
        else
            a1.sarhDesignatedVehicle = lockedobj
            a1.sarhDesignatedContainer = nil
        end
    end

    local sarhDesignatedVehicle = a1.sarhDesignatedVehicle

    if sarhDesignatedVehicle and sarhDesignatedVehicle.Parent then
        local v4, v5

        if a1.sarhDesignatedContainer == workspace.Drones then
            v1 = v2.getHitboxes(sarhDesignatedVehicle)
            local PrimaryPart = sarhDesignatedVehicle.PrimaryPart or v1[1]

            if PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.Parent then
                v4, v5 = calcLock(v1, a2, a3, a4, a5, CONFIG, inFOV)

                if CONFIG.LOCK_THRESHOLD <= v4 and v5 then
                    table.insert(
                        a6,
                        {
                            type = "drone",
                            target = PrimaryPart,
                            strength = v4,
                            position = v5,
                            distance = (v5 - a2).Magnitude,
                        }
                    )
                    return
                end
            end

            return
        end

        if a1.sarhDesignatedContainer ~= workspace.Vehicles then
            if sarhDesignatedVehicle:IsA("BasePart") then
                local v6
                v1, v6 = calcLock(
                    {sarhDesignatedVehicle},
                    a2,
                    a3,
                    a4,
                    a5,
                    CONFIG,
                    inFOV
                )

                if CONFIG.LOCK_THRESHOLD <= v1 and v6 then
                    table.insert(
                        a6,
                        {
                            type = "part",
                            target = sarhDesignatedVehicle,
                            strength = v1,
                            position = v6,
                            distance = (v6 - a2).Magnitude,
                        }
                    )
                end
            end

            return
        end

        v1 = v2.getArmourParts(sarhDesignatedVehicle)
        local PrimaryPart_2 = sarhDesignatedVehicle.PrimaryPart

        if PrimaryPart_2 and PrimaryPart_2:IsA("BasePart") and PrimaryPart_2.Parent then
            v4, v5 = calcLock(v1, a2, a3, a4, a5, CONFIG, inFOV)

            if CONFIG.LOCK_THRESHOLD <= v4 and v5 then
                table.insert(
                    a6,
                    {
                        type = "vehicle",
                        target = PrimaryPart_2,
                        strength = v4,
                        position = v5,
                        distance = (v5 - a2).Magnitude,
                    }
                )
            end
        end
    end
end

return v1
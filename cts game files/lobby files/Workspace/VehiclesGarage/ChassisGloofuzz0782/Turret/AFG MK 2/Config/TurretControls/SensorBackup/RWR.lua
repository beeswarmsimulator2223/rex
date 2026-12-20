-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.SensorBackup.RWR
-- Decompile time: 17.16 ms

local v1 = {}
local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local acos = math.acos
local deg = math.deg
local clamp = math.clamp
local u21 = RaycastParams.new()
u21.IgnoreWater = true

local function hasLineOfSight(a1, a2, a3, a4) -- Line: 19; upvalues: u21 (val)
    local v1 = a2 - a1
    local Magnitude = v1.Magnitude
    u21.ExcludeInstances = {a3, a4}
    local v2 = workspace:Raycast(a1, v1, u21)
    local Instance = v2 and v2.Instance
    local Position = v2 and v2.Position or a1 + v1

    return not (Instance and (Position - a1).Magnitude < Magnitude)
end

local function inPyramidSector(a1, a2) -- Line: 29; upvalues: deg (val)
    local Attribute = a1:GetAttribute("HzSect")
    local Attribute_2 = a1:GetAttribute("VtSect")
    local Attribute_3 = a1:GetAttribute("Range")

    if Attribute and Attribute_2 and Attribute_3 then
        local CFrame = a1.CFrame
        local v1 = a2 - CFrame.Position
        local Magnitude = v1.Magnitude

        if Attribute_3 * 3.57 <= Magnitude then
            return false
        end

        local v2 = CFrame:VectorToObjectSpace(v1)

        if 0 <= v2.Z then
            return false
        end

        v1 = deg((math.atan2(v2.X, -v2.Z)))
        local v3 = deg((math.atan2(v2.Y, -v2.Z)))
        local v4 = false

        if math.abs(v1) <= Attribute then
            v4 = math.abs(v3) <= Attribute_2
        end

        return v4
    end

    return false
end

local function flatten(a1, a2) -- Line: 47
    local v1 = math.sqrt(a1 * a1 + a2 * a2)

    if v1 == 0 then
        return 0, 1
    end

    return a1 / v1, a2 / v1
end

local function radarPaintsSensor(a1, a2, a3) -- Line: 53; upvalues: clamp (val), acos (val), deg (val)
    local v1 = a1.Name == "APS Radar"
    local Attribute = a1:GetAttribute("GateWidth") or (if not v1 then 3 else 45)
    local Attribute_2 = a1:GetAttribute("Range") or (if not v1 then 2 else 1)
    local CFrame = a1.CFrame
    local Position = CFrame.Position
    local v2 = a3.X - Position.X
    local v3 = a3.Z - Position.Z
    local v4 = v2 * v2 + v3 * v3
    local v5 = Attribute_2 * 3570

    if v4 ~= 0 and not (v5 * v5 <= v4) then
        local v6, v7, v8, v9
        v5 = math.sqrt(v2 * v2 + v3 * v3)

        if v5 ~= 0 then
            v6 = v2 / v5
            v7 = v3 / v5
        else
            v6 = 0
            v7 = 1
        end

        local LookVector = CFrame.LookVector
        local X = LookVector.X
        local Z = LookVector.Z
        v2 = math.sqrt(X * X + Z * Z)

        if v2 ~= 0 then
            v8 = X / v2
            v9 = Z / v2
        else
            v8 = 0
            v9 = 1
        end

        v3 = clamp(v6 * v8 + v7 * v9, -1, 1)

        if deg((acos(v3))) <= Attribute then
            return true
        end

        if a2 then
            local v10, v11
            local LookVector_2 = a2.LookVector
            local X_2 = LookVector_2.X
            local Z_2 = LookVector_2.Z
            local v12 = math.sqrt(X_2 * X_2 + Z_2 * Z_2)

            if v12 ~= 0 then
                v10 = X_2 / v12
                v11 = Z_2 / v12
            else
                v10 = 0
                v11 = 1
            end

            if (v10 * v7 - v11 * v6) * (v8 * v7 - v9 * v6) < 0 then
                if not (v3 > 0) and not (0 < (clamp(v6 * v10 + v7 * v11, -1, 1))) then
                    return false
                end

                return true
            end
        end

        return false
    end

    return false
end

local function buildEmitterList(a1) -- Line: 87
    local v1
    local v2 = {}

    for i, j in workspace.Vehicles:GetChildren() do
        if j ~= a1 and j:IsA("Model") and not j:GetAttribute("Dead") then
            for k, n in j:GetDescendants() do
                v1 = true

                if n.Name ~= "Radar" then
                    v1 = false
                end

                if v1 and n:IsA("BasePart") and 0 < (n:GetAttribute("Health") or 0) then
                    v2[#v2 + 1] = {part = n, vehicle = j}
                end
            end
        end
    end

    return v2
end

local function resolveSound(a1, a2) -- Line: 102; upvalues: LocalPlayer (val), ReplicatedStorage (val)
    local v1 = LocalPlayer.PlayerGui.Warnings:FindFirstChild(a2)

    if v1 then
        return v1
    end

    local v2 = (a1:FindFirstChild(a2, true) or ReplicatedStorage:WaitForChild(a2)):Clone()

    if a2 == "RWR_SOUND" and shared.rwr_vol then
        v2.Volume = shared.rwr_vol
    end

    v2.Parent = LocalPlayer.PlayerGui.Warnings

    return v2
end

function v1.init(a1, a2)
    -- Line: 118
    -- upvalues: resolveSound (val), LocalPlayer (val), ReplicatedStorage (val), RunService (val)
    -- upvalues: buildEmitterList (val), inPyramidSector (val), radarPaintsSensor (val), hasLineOfSight (val)
    local u38
    local u2 = 0
    local u3 = 0
    local u4 = {}
    local u5 = {}
    local u6 = {}
    local u7 = {}
    local u8 = {}
    local u12 = resolveSound(a1, "RWR_SOUND")
    local RWR_TONE = LocalPlayer.PlayerGui.Warnings:FindFirstChild("RWR_TONE")

    if not RWR_TONE then
        local v1 = (a1:FindFirstChild("RWR_TONE", true) or ReplicatedStorage:WaitForChild("RWR_TONE")):Clone()
        v1.Parent = LocalPlayer.PlayerGui.Warnings
        u38 = v1
    else
        u38 = RWR_TONE
    end

    u12.SoundGroup = game.SoundService.Unaffected
    u38.SoundGroup = game.SoundService.Unaffected

    local function setTone(a1) -- Line: 128; upvalues: u38 (val)
        if a1 and not u38.IsPlaying then
            u38:Play()
            return
        end

        if not a1 and u38.IsPlaying then
            u38:Stop()
        end
    end

    local function silence() -- Line: 136; upvalues: u5 (val), u6 (val), u7 (val), u38 (val)
        table.clear(u5)
        table.clear(u6)
        table.clear(u7)

        if u38.IsPlaying then
            u38:Stop()
        end
    end

    local v2 = RunService.Heartbeat:Connect(function()
        -- Line: 143
        -- upvalues: a1 (val), u5 (val), u6 (val), u7 (val), u38 (val), a2 (val), u2 (ref), u3 (ref), u8 (ref)
        -- upvalues: buildEmitterList (upval), u4 (val), inPyramidSector (upval), radarPaintsSensor (upval)
        -- upvalues: hasLineOfSight (upval), u12 (val)
        if a1 and not a1:GetAttribute("Dead") then
            if a2 and a2.Parent then
                local v1 = a2:GetAttribute("Health") or 0

                if not (v1 <= 0) then
                    local Parent, part, v2, v3
                    v1 = tick()

                    if v1 - u2 < 0.01 then
                        return
                    end

                    u2 = v1
                    local v4 = v1 - u3

                    if v4 >= 0.5 then
                        u3 = v1
                        u8 = buildEmitterList(a1)
                        v4 = {}

                        for i, j in u8 do
                            v4[j.part] = true
                        end

                        for k in u4 do
                            if not v4[k] then
                                u4[k] = nil
                            end
                        end

                        for n in u5 do
                            if not v4[n] then
                                u5[n] = nil
                            end
                        end

                        for m in u6 do
                            if not v4[m] then
                                u6[m] = nil
                            end
                        end

                        for i5 in u7 do
                            if not v4[i5] then
                                u7[i5] = nil
                            end
                        end
                    end

                    local Position = a2.Position
                    local v5 = false
                    local v6 = false
                    local v7 = nil
                    local v8 = nil

                    for i6, i7 in u8, v7, v8 do
                        part = i7.part
                        Parent = part.Parent
                            and inPyramidSector(a2, part.Position)
                                and radarPaintsSensor(part, u4[part], Position)
                                    and hasLineOfSight(Position, part.Position, a1, i7.vehicle)

                        if Parent then
                            u5[part] = u5[part] or v1
                            u6[part] = v1
                        elseif u6[part] and 0.05 < v1 - u6[part] then
                            u5[part] = nil
                            u6[part] = nil
                        end

                        v2 = u5[part]
                        v3 = v2 and 0.5 <= v1 - v2

                        if v3 then
                            v5 = true
                        end

                        if Parent and not v3 and 0.1 <= v1 - (u7[part] or 0) then
                            u7[part] = v1
                            v6 = true
                        end

                        u4[part] = part.CFrame
                    end

                    if not v5 then
                        if not v5 and u38.IsPlaying then
                            u38:Stop()
                        end
                    elseif not u38.IsPlaying then
                        u38:Play()
                    elseif not v5 and u38.IsPlaying then
                        u38:Stop()
                    end

                    if v6 then
                        u12:Play()
                    end

                    return
                end
            end

            table.clear(u5)
            table.clear(u6)
            table.clear(u7)

            if u38.IsPlaying then
                u38:Stop()
            end

            return
        end

        table.clear(u5)
        table.clear(u6)
        table.clear(u7)

        if u38.IsPlaying then
            u38:Stop()
        end
    end)

    table.insert(shared.turretConns, v2)

    a1.Destroying:Once(function() -- Line: 204; upvalues: u38 (val), u12 (val)
        if u38 then
            u38:Stop()
        end

        if u12 then
            u12:Stop()
        end
    end)
end

return v1
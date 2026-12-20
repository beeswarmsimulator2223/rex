-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarEW
-- Decompile time: 15.89 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")
local RadarCore = require(script.Parent.RadarCore)
local u12 = Random.new()
local u14 = RaycastParams.new()
u14.IgnoreWater = true
local u16 = {frame = -1, total = 0, list = {}}

local function tdcmJammerDisabled(a1) -- Line: 11
    if workspace:GetAttribute("TDCM_Jammer") ~= false then
        return false
    end

    local Parent = a1

    while Parent do
        if Parent == workspace then
            break
        end

        if Parent:IsA("Model") and Parent.Name:match("^ChassisBOT%d+$") then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

local function hasLOS(a1, a2, a3) -- Line: 24; upvalues: u14 (val)
    u14.ExcludeInstances = {workspace.VehiclesSim, a3, workspace.Vehicles, workspace.Drones}
    local v1 = a2 - a1
    local v2 = workspace:Raycast(a1, v1, u14)

    return not v2 or v1.Magnitude <= (v2.Position - a1).Magnitude
end

local function isInCone(a1, a2, a3, a4) -- Line: 31
    local v1 = (a3 - a1).Unit:Dot(a2)

    if v1 <= 0 then
        return false, 180
    end

    local v2 = math.deg((math.acos((math.clamp(v1, -1, 1)))))

    return v2 <= a4, v2
end

local function refreshJammerCache(a1, a2, a3)
    -- Line: 39
    -- upvalues: u16 (val), CollectionService (val), RadarCore (val), tdcmJammerDisabled (val), hasLOS (val)
    local Attribute, LookVector, Magnitude, Position_2, VehiclesSim, _workspace, v1, v2, v3, v4, v5, v6, v7, v8, v9,
        v10, v11
    local ServerTimeNow = workspace:GetServerTimeNow()

    if u16.frame == ServerTimeNow then
        return u16
    end

    u16.frame = ServerTimeNow
    table.clear(u16.list)

    u16.total = 0
    local v12 = a3:GetAttribute("HzAngle") or 360
    local v13 = a3:GetAttribute("VtAngle") or 90
    local v14 = v12 / 2
    v12 = v13 / 2
    local _next = next
    local Tagged, Tagged_2 = CollectionService:GetTagged(RadarCore.JAMMER_TAG)
    local v15, v16, v17 = a2, a3, a1

    for k, v in _next, Tagged, Tagged_2 do
        if not v:IsDescendantOf(v15) then
            _workspace = workspace

            if v:IsDescendantOf(_workspace) then
                VehiclesSim = workspace.VehiclesSim

                if not v:IsDescendantOf(VehiclesSim) and not tdcmJammerDisabled(v) then
                    v13 = v:GetAttribute("Power")
                    Attribute = v:GetAttribute("FOV")

                    if v13 and Attribute then
                        v1 = v16.CFrame:VectorToObjectSpace(v.Position - v17)

                        if not (0 <= v1.Z) then
                            v2 = math.deg((math.atan2(math.abs(v1.X), -v1.Z)))
                            v3 = math.deg((math.atan2(math.abs(v1.Y), -v1.Z)))

                            if not (v14 < v2) and not (v12 < v3) then
                                Position_2 = v.Position
                                LookVector = v.CFrame.LookVector
                                v8 = Attribute / 2
                                v2 = (v17 - Position_2).Unit:Dot(LookVector)

                                if not (v2 <= 0) then
                                    v3 = math.deg((math.acos((math.clamp(v2, -1, 1)))))
                                    v4 = v3 <= v8
                                    v5 = v3
                                else
                                    v4 = false
                                    v5 = 180
                                end

                                if v4 and hasLOS(v17, v.Position, v15) then
                                    Magnitude = (v17 - v.Position).Magnitude
                                    v1 = Magnitude / RadarCore.STUDS_PER_M
                                    v6 = math.min(v1 / 1000, 1)
                                    v7 = (1 - v5 / (Attribute / 2)) ^ 2
                                    v8 = (v:GetAttribute("Burnthrough") or 3000) / RadarCore.STUDS_PER_M
                                    v9 = 1

                                    if v1 < v8 and v8 > 0 then
                                        v9 = (v1 / v8) ^ 2
                                    end

                                    v10 = v13 * v9
                                    v11 = v10 * v6 * v7
                                    v7 = v.Position - v17
                                    v6 = math.deg((math.atan2(v7.X, -v7.Z)))
                                    u16.list[#u16.list + 1] = {
                                        part = v,
                                        power = v13,
                                        effectivePower = v10,
                                        fov = Attribute,
                                        angleDeg = v5,
                                        distStuds = Magnitude,
                                        distM = v1,
                                        burnthroughM = v8,
                                        burnFac = v9,
                                        jammerAz = v6,
                                        contribution = v11,
                                    }
                                    u16.total = u16.total + v11
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return u16
end

function u0.calculateJammer(a1, a2, a3) -- Line: 108; upvalues: refreshJammerCache (val)
    return (math.min((refreshJammerCache(a1, a2, a3)).total, 1))
end

function u0.updateCurtain(a1, a2) -- Line: 113; upvalues: u12 (val)
    if not a1 then
        return
    end

    if a2 <= 0 then
        a1.BackgroundTransparency = 1
        return
    end

    local v1 = u12:NextNumber() * 0.08
    local v2 = v1 * (if not (0.5 < (u12:NextNumber())) then -1 else 1)
    a1.BackgroundTransparency = math.clamp(1 - a2 + v2, 0, 1)
end

local u24 = 0
local u25 = 0

function u0.updateJammerSound(a1, a2) -- Line: 126; upvalues: u25 (ref), u24 (ref)
    local Static = script:FindFirstChild("Static")

    if not Static then
        return
    end

    Static.SoundGroup = game.SoundService.Unaffected

    if a1 and not a1:GetAttribute("Dead") then
        local Attribute = Static:GetAttribute("BaseVolume")

        if not Attribute then
            Static:SetAttribute("BaseVolume", Static.Volume)
        end

        u24 = a2

        if u24 > 0 and not Static.Playing then
            Static.Playing = true
        end

        u25 = u25 + (u24 - u25) * 0.05

        if not (u25 < 0.01) then
            Static.Volume = math.clamp(u25 * Attribute, 0, Attribute)
            Static.PlaybackSpeed = math.clamp(u25 * 0.8 + 0.8, 0.8, 1.6)

            return
        end

        Static.Playing = false
        Static.Volume = 0
        u25 = 0

        return
    end

    Static.Playing = false
    Static.Volume = 0
    u25 = 0
    u24 = 0
end

function u0.isChaffOccluded(a1, a2, a3) -- Line: 164
    local v1
    local v2 = a2 - a1
    local Magnitude = v2.Magnitude

    if Magnitude < 1 then
        return false
    end

    local v3 = v2 / Magnitude
    v2 = a3.vehicle:GetAttribute("ChaffRadius") or 50

    for k, v in next, a3.byType.chaff do
        if v and v.Parent then
            v1 = (v.Position - a1):Dot(v3)

            if not (v1 <= 0)
                and not (Magnitude <= v1)
                and (v.Position - (a1 + v3 * v1)).Magnitude <= v2 then
                return true
            end
        end
    end

    return false
end

function u0.getBestChaffForLock(a1, a2, a3, a4) -- Line: 181
    local Magnitude_2, v1, v2

    if not a2 then
        return nil
    end

    local v3 = a2.Position - a1
    local Magnitude = v3.Magnitude

    if Magnitude < 1 then
        return nil
    end

    local v4 = v3 / Magnitude
    local v5 = nil
    local v6 = (-1 / 0)

    for k, v in next, a4.byType.chaff do
        if v and v.Parent then
            v3 = v.Position - a1
            v1 = v3:Dot(v4)
            Magnitude_2 = (v.Position - (a1 + v4 * v1)).Magnitude

            if not (v1 <= 0) and not (a3 < Magnitude_2) then
                v1 = (a3 - Magnitude_2) / a3
                v2 = 1 - math.clamp(v3.Magnitude / math.max(Magnitude, 1), 0, 1)
                v3 = v1 * 0.5 + v2 * 0.5

                if v6 < v3 then
                    v6 = v3
                    v5 = v
                end
            end
        end
    end

    return v5
end

function u0.isOnJammerBearing(a1, a2, a3, a4, a5) -- Line: 205; upvalues: refreshJammerCache (val), RadarCore (val)
    local v1 = refreshJammerCache(a1, a3, a4)

    if #v1.list == 0 then
        return false
    end

    local v2 = a2 - a1
    local v3 = math.deg((math.atan2(v2.X, -v2.Z)))

    for k, v in next, v1.list do
        if not (v.distStuds / RadarCore.STUDS_PER_M < v.burnthroughM)
            and (math.abs((v3 - v.jammerAz + 180) % 360 - 180)) <= (a5 or 8) * v.power then
            return true
        end
    end

    return false
end

function u0.checkJamLockBreak(a1, a2, a3, a4, a5) -- Line: 221; upvalues: u0 (val), u12 (val)
    if a1 <= 0 or not a2 then
        return false
    end

    local v1 = 1
        - (math.exp(-(a1 * (if not u0.isOnJammerBearing(a4.Position, a2.Position, a3, a4) then 0.3 else 0.5)) * (a5 or 0.033)))

    return u12:NextNumber() < v1
end

function u0.shouldOccludeTarget(a1, a2, a3, a4, a5) -- Line: 231; upvalues: u0 (val)
    if a1 < 0.6 then
        return false
    end

    return u0.isOnJammerBearing(a2, a3, a4, a5)
end

return u0
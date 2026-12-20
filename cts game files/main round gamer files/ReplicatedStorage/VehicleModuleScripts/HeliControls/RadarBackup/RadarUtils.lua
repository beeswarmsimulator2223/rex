-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.RadarBackup.RadarUtils
-- Decompile time: 79.79 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
u0.STUDS_PER_M = 3.57
u0.MIN_RANGE = 500
u0.JAMMER_MULT = 15

function u0.h(a1) -- Line: 10; types: a1: vector
    return 0 < a1.Magnitude and Vector3.new(a1.X, 0, a1.Z).Unit
        or Vector3.new(0, 0, 1)
end

function u0.angdiff(a1, a2) -- Line: 14; types: a1: number, a2: number
    local v1 = (a1 - a2) % 360
    return (math.abs(v1 > 180 and v1 - 360 or v1))
end

function u0.getYawVectors(a1) -- Line: 19; types: a1: userdata
    local v1
    _, v1 = a1.CFrame:ToOrientation()
    local v2 = CFrame.Angles(0, v1, 0)

    return v2.RightVector, v2.LookVector
end

function u0.getYawDeg(a1) -- Line: 25; types: a1: Vector2
    local v1
    _, v1 = a1:ToOrientation()

    return (math.deg(v1) + 360) % 360
end

function u0.az(a1) -- Line: 30; types: a1: vector
    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if v1.Magnitude == 0 then
        return 0
    end

    return (math.deg((math.atan2(v1.X, v1.Z))) + 360) % 360
end

function u0.getCandidateParts(a1, a2) -- Line: 37; types: a2: userdata
    local HullNode = a1:FindFirstChild("HullNode") or a1:IsA("Model") and a1.PrimaryPart or a2
    local TopPoint = a1:FindFirstChild("TopPoint", true)
    local v1 = TopPoint
        and (TopPoint:IsA("BasePart") and TopPoint or TopPoint:FindFirstAncestorWhichIsA("BasePart"))
    local v2 = {}

    if HullNode then
        table.insert(v2, HullNode)
    end

    if v1 and v1 ~= HullNode then
        table.insert(v2, v1)
    end

    return v2
end

function u0.getParentModel(a1) -- Line: 47; types: a1: userdata
    if not a1:IsDescendantOf(workspace.Vehicles) then
        if a1:IsDescendantOf(workspace.Drones) then
            return a1:FindFirstAncestorOfClass("Model") or a1
        end

        if a1:IsDescendantOf(workspace.Projectiles) then
            return a1
        end

        return nil
    end

    local Attribute = a1:GetAttribute("Owner")

    if Attribute then
        return workspace.Vehicles:FindFirstChild("Chassis" .. Attribute)
    end

    local v1 = a1:FindFirstAncestorOfClass("Model")

    while v1 do
        if v1.Parent == workspace.Vehicles then
            return v1
        end

        v1 = v1.Parent and v1.Parent:FindFirstAncestorOfClass("Model")
    end

    return nil
end

function u0.getTemplates(a1, a2) -- Line: 64; types: a2: boolean
    if not a1 then
        return {}
    end

    return a2
        and {
            Enemy = a1:FindFirstChild("Enemy"),
            Friendly = a1:FindFirstChild("Friendly"),
            Airborne = a1:FindFirstChild("Airborne"),
            Missile = a1:FindFirstChild("Missile"),
        }
        or {
            Enemy = a1:FindFirstChild("Basic"),
            Friendly = a1:FindFirstChild("BasicFriendly"),
            Airborne = a1:FindFirstChild("Basic"),
            Missile = a1:FindFirstChild("BasicMissile"),
        }
end

function u0:getTemplate(a2, a3, a4, a5, a6)
    -- Line: 79
    -- upvalues: u0 (val)
    -- types: a2: string, a4: userdata, a5: vector, a6: userdata
    if a2 == "missile" then
        return self.Missile or self.Enemy
    end

    if a2 == "chaff" then
        return self.Enemy
    end

    local v1 = a4 and 25 <= (a4.Position.Y - a5.Y) / u0.STUDS_PER_M

    if a2 == "drone" or a3:IsDescendantOf(workspace.Drones) then
        v1 = true
    end

    local v2 = false

    if a2 == "vehicle" then
        local Name = a3.Name

        if Name:sub(1, 7) == "Chassis" then
            local v3 = game.Players:FindFirstChild((Name:sub(8)))

            if v3 and v3.Team == a6 then
                v2 = true
            end
        end
    elseif a2 == "drone" then
        local Attribute = a3:GetAttribute("Owner") or a4 and a4:GetAttribute("Owner")

        if Attribute then
            local v4 = game.Players:FindFirstChild(Attribute)

            if v4 and v4.Team == a6 then
                v2 = true
            end
        end
    end

    return if not v2 then
        if not v1 then self.Enemy else self.Airborne or self.Enemy or self.Enemy
    else
        self.Friendly
            or self.Enemy
                or (if not v1 then
                    self.Enemy
                else
                    self.Airborne or self.Enemy or self.Enemy)
end

function u0:getDatalinkTemplate(a2, a3, a4)
    -- Line: 108
    -- upvalues: u0 (val)
    -- types: a2: string, a3: userdata, a4: vector
    if a2 == "drone" then
        return self.Airborne or self.Friendly or self.Enemy
    end

    return if not (a3 and 25 <= (a3.Position.Y - a4.Y) / u0.STUDS_PER_M) then
        self.Friendly or self.Enemy
    else
        self.Airborne
            or self.Friendly or self.Enemy or self.Friendly or self.Enemy
end

function u0.hasLineOfSight(a1, a2, a3, a4) -- Line: 118
    local Unit = (a2 - a1).Unit
    local Magnitude = (a2 - a1).Magnitude
    local v1 = RaycastParams.new()
    v1.ExcludeInstances = {workspace.VehiclesSim, a3, a4}
    v1.IgnoreWater = true
    local v2 = workspace:Raycast(a1, Unit * Magnitude, v1)
    local Instance_2 = v2 and v2.Instance
    local Position = v2 and v2.Position or a1 + Unit * Magnitude

    if Instance_2 and (Position - a1).Magnitude < Magnitude then
        return false
    end

    return true
end

local function isInCone(a1, a2, a3, a4) -- Line: 133
    local v1 = (a3 - a1).Unit:Dot(a2)

    if v1 <= 0 then
        return false, 180
    end

    v1 = math.deg((math.acos((math.clamp(v1, -1, 1)))))

    return v1 <= a4, v1
end

function u0.calculateJammer(a1, a2, a3, a4) -- Line: 142; upvalues: u0 (val)
    local Attribute_2, LookVector, Position, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = 0
    local v10 = false
    local v11, v12, v13 = a1, a4, a2

    for i, v in ipairs(a3) do
        v1 = (v:GetAttribute("Range")) / u0.STUDS_PER_M
        v2 = (v:GetAttribute("Burnthrough") or 0) / u0.STUDS_PER_M

        if u0.hasLineOfSight(v.Position, v11, v, v12) then
            LookVector = v.CFrame.LookVector
            Position = v.Position
            Attribute_2 = v:GetAttribute("FOV")
            v8 = (v11 - Position).Unit:Dot(LookVector)

            if not (v8 <= 0) then
                v8 = math.deg((math.acos((math.clamp(v8, -1, 1)))))
                v4 = v8 <= Attribute_2
                v5 = v8
            else
                v4 = false
                v5 = 180
            end

            if v4 then
                v10 = true
                v3 = (v11 - v.Position).Magnitude / u0.STUDS_PER_M

                if v2 <= v3 and v3 <= v1 then
                    v6 = (1 - v5 / v:GetAttribute("FOV")) ^ 2
                    v7 = math.max(0, 1 - (math.deg((math.acos((math.clamp(v13:Dot((v.Position - v11).Unit), -1, 1)))))) / 90)
                    v8 = math.max(math.max(1, v2), v3)
                    v9 = v9
                        + math.min((v:GetAttribute("Power")) / v8 ^ 2 * u0.JAMMER_MULT * ((v:GetAttribute("Health")) / v:GetAttribute("TotalHealth")) ^ 2 * v6 * v7, 1)
                end
            end
        end
    end

    if v9 > 0.8 or v9 == 0 then
        return 0
    end

    if not v10 then
        return (math.max(0, 1 - v9 * 1.5))
    end

    return (math.max(0, 1 - v9))
end

function u0.updateJammingCurtain(a1, a2) -- Line: 175; types: a2: number
    if not a1 then
        return
    end

    local v1 = 0

    if a2 == 0 then
        v1 = 0.5
    elseif a2 > 0 and a2 < 1 then
        v1 = (1 - a2) * 0.5
    end

    local v2 = 1 - v1

    if v1 > 0 then
        v2 = math.clamp(v2 + math.random() * 0.15 * (if not (0.5 < math.random()) then -1 else 1), 0, 1)
    end

    a1.BackgroundTransparency = v2
end

function u0.setupHinge(a1, a2, a3, a4, a5) -- Line: 191; types: a2: number, a3: number, a4: number, a5: number
    if not a1 then
        return
    end

    if not (a2 < 360) then
        a1.ActuatorType = Enum.ActuatorType.Motor
        a1.LimitsEnabled = false
        a1.AngularVelocity = a4

        return
    end

    a1.ActuatorType = Enum.ActuatorType.Servo
    a1.LimitsEnabled = true
    a1.LowerAngle = -a3
    a1.UpperAngle = a3
    a1.ServoMaxTorque = a1.MotorMaxTorque
    a1.AngularSpeed = math.max(a5, 0.1)
    a1.TargetAngle = -a3
end

function u0.updateServoSweep(a1, a2, a3, a4) -- Line: 208; types: a2: number, a3: boolean, a4: boolean
    if not a1 then
        return a3, a4
    end

    local CurrentAngle = a1.CurrentAngle
    local TargetAngle = a1.TargetAngle

    if (math.abs(CurrentAngle - TargetAngle)) < 1 then
        if a3 then
            a3 = false
            a4 = true
            TargetAngle = a2
        elseif a4 then
            a3 = true
            a4 = false
            TargetAngle = -a2
        end

        a1.TargetAngle = TargetAngle
    end

    return a3, a4
end

function u0.getAntennaCF(a1, a2, a3) -- Line: 225; types: a3: userdata
    return a1
        and a1.Attachment1
            and a1.Attachment1.Parent and a1.Attachment1.Parent.CFrame
        or a2.turretModelReal
            and a2.turretModelReal.PrimaryPart and a2.turretModelReal.PrimaryPart.CFrame
            or a3.CFrame
end

function u0.updateDatalink(a1) -- Line: 231; upvalues: CollectionService (val)
    local Drones, Drones_2, HullNode, PrimaryPart, TopPoint, Vehicles, Vehicles_2, v1, v2, v3

    if not a1.datalink then
        return
    end

    local Name = a1.module.player.Team.Name
    local Name_2 = a1.module.player.Name
    local v4 = {}
    local v5 = a1

    for i, v in ipairs(CollectionService:GetTagged(Name)) do
        if v.Parent then
            Vehicles = workspace.Vehicles

            if not v:IsDescendantOf(Vehicles) then
                Drones = workspace.Drones

                if v:IsDescendantOf(Drones)
                    and v ~= v5.module.chassis
                    and v:GetAttribute("LastTagger") ~= Name_2
                    and not CollectionService:HasTag(v, "ownscan") then
                    v1 = {}
                    Vehicles_2 = workspace.Vehicles

                    if not v:IsDescendantOf(Vehicles_2) then
                        Drones_2 = workspace.Drones

                        if v:IsDescendantOf(Drones_2) then
                            PrimaryPart = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true)

                            if PrimaryPart then
                                table.insert(v1, PrimaryPart)
                            end
                        end
                    else
                        HullNode = v:FindFirstChild("HullNode") or v.PrimaryPart
                        TopPoint = v:FindFirstChild("TopPoint", true)
                        v2 = TopPoint
                            and (TopPoint:IsA("BasePart") and TopPoint
                                or TopPoint:FindFirstAncestorWhichIsA("BasePart"))

                        if HullNode then
                            table.insert(v1, HullNode)
                        end

                        if v2 and v2 ~= HullNode then
                            table.insert(v1, v2)
                        end
                    end

                    for i4, j in ipairs(v1) do
                        if not v5.blips[j] then
                            v4[j] = v

                            if v5.datalinkBlips[j] then
                                v3 = v5.datalinkBlips[j]
                                v3.lastSeen = os.clock()
                            else
                                v5:createDatalinkBlip(j, v)
                            end
                        end
                    end
                end
            elseif v ~= v5.module.chassis
                and v:GetAttribute("LastTagger") ~= Name_2
                and not CollectionService:HasTag(v, "ownscan") then
                v1 = {}
                Vehicles_2 = workspace.Vehicles

                if not v:IsDescendantOf(Vehicles_2) then
                    Drones_2 = workspace.Drones

                    if v:IsDescendantOf(Drones_2) then
                        PrimaryPart = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true)

                        if PrimaryPart then
                            table.insert(v1, PrimaryPart)
                        end
                    end
                else
                    HullNode = v:FindFirstChild("HullNode") or v.PrimaryPart
                    TopPoint = v:FindFirstChild("TopPoint", true)
                    v2 = TopPoint
                        and (TopPoint:IsA("BasePart") and TopPoint
                            or TopPoint:FindFirstAncestorWhichIsA("BasePart"))

                    if HullNode then
                        table.insert(v1, HullNode)
                    end

                    if v2 and v2 ~= HullNode then
                        table.insert(v1, v2)
                    end
                end

                for i2, i3 in ipairs(v1) do
                    if not v5.blips[i3] then
                        v4[i3] = v

                        if v5.datalinkBlips[i3] then
                            v3 = v5.datalinkBlips[i3]
                            v3.lastSeen = os.clock()
                        else
                            v5:createDatalinkBlip(i3, v)
                        end
                    end
                end
            end
        end
    end

    local v6 = os.clock()

    for k, k2 in pairs(v5.datalinkBlips) do
        if not v4[k] then
            if not k2.lastSeen or 1 < v6 - k2.lastSeen then
                if k2.blip then
                    k2.blip:Destroy()
                end

                v5.datalinkBlips[k] = nil
            end
        end
    end
end

function u0:createDatalinkBlip(a2, a3) -- Line: 275; types: a2: userdata
    local v1
    local v2 = self:getDatalinkTemplate(if not a3:IsDescendantOf(workspace.Drones) then "vehicle" else "drone", a2)

    if not v2 then
        return
    end

    local v3 = v2:Clone()
    v3.Name = "DataLink_" .. (a3.Name or "Unknown")
    v3.Parent = self.tracks
    self.datalinkBlips[a2] = {blip = v3, parentModel = a3, targetType = v1, lastSeen = os.clock()}

    self:updateBlipPosition(a2, v3, true)

    v2 = v3:FindFirstChildOfClass("TextButton") or v3

    if v2:IsA("GuiButton") and not v3:GetAttribute("ClickSetup") then
        v3:SetAttribute("ClickSetup", true)

        v2.MouseButton1Click:Connect(function() -- Line: 287; upvalues: self (val), a3 (val), a2 (val)
            self:handleBlipClick(a3, a2)
        end)
    end
end

function u0:createBlip(a2, a3, a4) -- Line: 291; upvalues: u0 (val); types: a2: userdata, a4: string
    local v1 = self:getTemplate(a4, a3, a2)

    if not v1 then
        return
    end

    local v2 = v1:Clone()
    v2.Name = "Track_" .. (a3.Name or "Unknown")
    v2.Parent = self.tracks
    self.blips[a2] = v2
    v1 = a2
        and 25 <= (a2.Position.Y - self.vehicle.Position.Y) / u0.STUDS_PER_M

    if a4 == "drone" or a3:IsDescendantOf(workspace.Drones) then
        v1 = true
    end

    v2:SetAttribute("IsAirborne", v1)
    v2:SetAttribute("TargetType", a4)
    self:refreshBlip(a2, a3, a4)

    v1 = v2:FindFirstChildOfClass("TextButton") or v2

    if v1:IsA("GuiButton") and not v2:GetAttribute("ClickSetup") then
        v2:SetAttribute("ClickSetup", true)

        v1.MouseButton1Click:Connect(function() -- Line: 309; upvalues: self (val), a3 (val), a2 (val)
            self:handleBlipClick(a3, a2)
        end)
    end

    if a4 == "missile" then
        v1 = v2:FindFirstChild("MSLText")

        if v1 and v1:IsA("TextLabel") then
            v1.Visible = true
            v1.TextTransparency = 0
            v1.TextStrokeTransparency = 0
        end
    end

    u0.flashNewBlip(v2, 1.5)
end

function u0:refreshBlip(a2, a3, a4) -- Line: 323; types: a2: userdata, a4: string?
    local v1 = self.blips[a2]

    if not v1 then
        return
    end

    local Frame = v1:FindFirstChild("Frame") or v1:FindFirstChildWhichIsA("Frame")
    local UIStroke = Frame and Frame:FindFirstChildOfClass("UIStroke")
        or v1:FindFirstChildOfClass("UIStroke")
    local Alt = v1:FindFirstChild("Alt")

    if Frame then
        Frame.BackgroundTransparency = 0
    end

    if UIStroke then
        UIStroke.Transparency = 0
    end

    if Alt and Alt:IsA("TextLabel") then
        Alt.TextTransparency = 0
        Alt.TextStrokeTransparency = 0
    end

    self:updateBlipPosition(a2, v1, false, a4 or v1:GetAttribute("TargetType"))

    if a3 and not self.tslb[a3.Name] then
        self.tslb[a3.Name] = 0
    end

    if self.tslb and a3 and self.tslb[a3.Name] then
        if not self.tslb[a3.Name] or 5 < tick() - self.tslb[a3.Name] then
            self.tslb[a3.Name] = (tick())
            game.ReplicatedStorage.dl:FireServer(a3)
        end
    end
end

function u0.parseMTIAttribute(a1) -- Line: 345; types: a1: userdata
    local Attribute = a1:GetAttribute("MTI") or a1:GetAttribute("SpeedGate")

    if Attribute and Attribute ~= "" then
        local v1, v2 = Attribute:match("^([%d%.%-]+),([%d%.%-]+)$")

        if v1 and v2 then
            return (tonumber(v1)), (tonumber(v2))
        end

        return nil, nil
    end

    return nil, nil
end

function u0.passesMTIFilter(a1, a2, a3)
    -- Line: 353
    -- upvalues: u0 (val)
    -- types: a1: userdata, a2: number?, a3: number?
    if a2 and a3 then
        local v1 = (a1:IsA("BasePart") and a1.AssemblyLinearVelocity or Vector3.new(0, 0, 0)).Magnitude
            / u0.STUDS_PER_M
        local v2 = false

        if a2 <= v1 then
            v2 = v1 <= a3
        end

        return v2
    end

    return true
end

function u0.passesElevationFilter(a1, a2) -- Line: 360; types: a1: vector, a2: number
    return math.abs((math.deg((math.atan2(a1.Y, (math.sqrt(a1.X * a1.X + a1.Z * a1.Z)))))))
        <= a2
end

function u0.didBeamCrossLinear(a1, a2, a3, a4) -- Line: 366; types: a1: number, a2: number, a3: number, a4: number
    local v1, v2

    if (math.abs(a3 - a2)) < 0.01 then
        return math.abs(a1 - a3) <= a4
    end

    if not (a2 < a3) then
        v1 = a3 - a4
        v2 = a2 + a4
    else
        v1 = a2 - a4
        v2 = a3 + a4
    end

    local v3 = false

    if v1 <= a1 then
        v3 = a1 <= v2
    end

    return v3
end

function u0.didBeamCrossRadial(a1, a2, a3, a4)
    -- Line: 381
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1, v2, v3

    if (math.abs(a3 - a2)) < 0.01 then
        return u0.angdiff(a1, a3) <= a4
    end

    local v4 = a3 - a2

    if v4 > 180 then
        v4 = v4 - 360
    end

    if v4 < -180 then
        v4 = v4 + 360
    end

    if (math.abs(v4)) > 180 then
        return false
    end

    if not (v4 > 0) then
        v1 = (a3 - a4) % 360
        v2 = (a2 + a4) % 360
    else
        v1 = (a2 - a4) % 360
        v2 = (a3 + a4) % 360
    end

    local v5 = a1 % 360

    if v1 <= v2 then
        v3 = false

        if v1 <= v5 then
            v3 = v5 <= v2
        end

        return v3
    end

    v3 = true

    if not (v1 <= v5) then
        v3 = v5 <= v2
    end

    return v3
end

function u0.gatherTargets(a1) -- Line: 405; upvalues: CollectionService (val)
    local HullNode, PrimaryPart
    local v1 = {}
    local v2 = a1

    for k, v in pairs(workspace.Vehicles:GetChildren()) do
        if v ~= v2.module.chassis then
            HullNode = v:FindFirstChild("HullNode") or v.PrimaryPart

            if HullNode then
                table.insert(
                    v1,
                    {HullNode, v, "vehicle"}
                )
            end
        end
    end

    for k2, i in pairs(workspace.Drones:GetChildren()) do
        PrimaryPart = i.PrimaryPart or i:FindFirstChildWhichIsA("BasePart", true)

        if PrimaryPart then
            table.insert(
                v1,
                {PrimaryPart, i, "drone"}
            )
        end
    end

    if v2.kinematics and workspace.Projectiles then
        for k3, j in pairs(workspace.Projectiles:GetChildren()) do
            if j:IsA("BasePart") and CollectionService:HasTag(j, "ATGMShell") then
                if j:GetAttribute("Inactive") ~= true then
                    if not CollectionService:HasTag(j, "hello") then
                        table.insert(
                            v1,
                            {j, j, "missile"}
                        )
                    end
                elseif v2.blips[j] then
                    v2.blips[j]:Destroy()

                    v2.blips[j] = nil
                    v2.lastPing[j] = nil
                end
            end
        end
    end

    if workspace:FindFirstChild("Projectiles") then
        for k4, k5 in pairs(workspace.Projectiles:GetChildren()) do
            if k5:IsA("BasePart") and k5.Name == "Chaff" then
                table.insert(
                    v1,
                    {k5, k5, "chaff"}
                )
            end
        end
    end

    return v1
end

function u0.processTargetCrossing(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 442
    -- upvalues: u0 (val), CollectionService (val)
    -- types: a2: userdata, a4: string, a5: number, a6: number, a7: function, a8: function
    local v1, v2, v3, v4, v5
    local Hitbox = a4 == "missile" and a2
        or a4 == "drone"
            and (a3:IsA("Model") and a3 or a3:FindFirstAncestorOfClass("Model")):FindFirstChild("Hitbox", true)
            or a2 or a3

    if a4 ~= "chaff" and not a1.radarScript.canLockTarget(Hitbox) then
        return
    end

    local v6 = if a4 == "missile" then
        {a2} or u0.getCandidateParts(a3, a2)
    else
        not (a4 ~= "chaff") and {a2} or u0.getCandidateParts(a3, a2)
    local v7 = nil

    for i, v in ipairs(v6) do
        if a1.blips[v] then
            v7 = v
            break
        end
    end

    local v8 = (a1.vehicle:GetAttribute("VtAngle") or 90) / 2

    for i2, i3 in ipairs(v6) do
        v8 = {workspace.Vehicles, workspace.VehiclesSim, workspace.Drones}

        if a3 and a3:IsA("Model") then
            table.insert(v8, a3)
        end

        if a4 == "chaff" or a4 == "missile" then
            table.insert(v8, workspace.Projectiles)
        end

        if (i3.Position - a1.vehicle.Position).Magnitude / u0.STUDS_PER_M
                <= a1.currentRange
            and not select(1, a1.module.segmentRay(a1.vehicle.Position, i3.Position, v8, true))
            and u0.passesMTIFilter(i3, a1.mtiMinSpeed, a1.mtiMaxSpeed) then
            v1 = a1.vehicle.CFrame:VectorToObjectSpace(i3.Position - a1.vehicle.Position)

            if not (0 < v1.Z) then
                v2 = math.deg((math.atan2(math.abs(v1.X), -v1.Z)))
                v3 = math.deg((math.atan2(math.abs(v1.Y), -v1.Z)))

                if not ((a1.vehicle:GetAttribute("HzAngle") or 360) / 2 < v2)
                    and not ((a1.vehicle:GetAttribute("VtAngle") or 45) / 2 < v3) then
                    v4, v5 = a7(i3.Position - a1.vehicle.Position)

                    if v5 and a8(v4, a5, a6, a1.gateWidth) then
                        v3 = v7 or i3
                        a1.lastPing[v3] = (os.clock())

                        if not CollectionService:HasTag(a3, "ownscan") then
                            CollectionService:AddTag(a3, "ownscan")
                        end

                        if not a1.blips[v3] then
                            a1:createBlip(v3, a3, a4)
                            return
                        end

                        a1:refreshBlip(v3, a3, a4)

                        return
                    end
                end
            end
        end
    end
end

function u0.updateDisplay(a1) -- Line: 508; upvalues: u0 (val), CollectionService (val)
    local Alt, Frame, MSLText, UIStroke, v1, v2, v3
    local v4 = os.clock()
    local v5 = a1

    for k, v in pairs(a1.blips) do
        if k.Parent then
            v1 = v4 - (v5.lastPing[k] or 0)

            if not (v5.fadeTime <= v1) then
                if not v:GetAttribute("IsFlashing") then
                    v2 = if not v:GetAttribute("IsAirborne") then
                        math.clamp(v1 / v5.fadeTime, 0, 1)
                    else
                        0
                    Frame = v:FindFirstChild("Frame") or v:FindFirstChildWhichIsA("Frame")
                    UIStroke = Frame and Frame:FindFirstChildOfClass("UIStroke")
                        or v:FindFirstChildOfClass("UIStroke")
                    Alt = v:FindFirstChild("Alt")
                    MSLText = v:FindFirstChild("MSLText")

                    if Frame then
                        Frame.BackgroundTransparency = v2
                    end

                    if UIStroke then
                        UIStroke.Transparency = v2
                    end

                    if Alt and Alt:IsA("TextLabel") and v5.advancedRadar then
                        Alt.TextTransparency = v2
                        Alt.TextStrokeTransparency = v2
                    end

                    if MSLText and MSLText:IsA("TextLabel") then
                        MSLText.TextTransparency = v2
                        MSLText.TextStrokeTransparency = v2
                    end
                end

                if v5.sttMode and v5.isLocked then
                    v3 = u0.getParentModel(k) == v5.lockedTarget
                    v.Visible = v3
                end
            else
                v:Destroy()

                v5.blips[k] = nil
                v5.lastPing[k] = nil
                v2 = u0.getParentModel(k)

                if v2 and CollectionService:HasTag(v2, "ownscan") then
                    CollectionService:RemoveTag(v2, "ownscan")
                end
            end
        else
            v:Destroy()

            v5.blips[k] = nil
            v5.lastPing[k] = nil
            v1 = u0.getParentModel(k)

            if v1 and CollectionService:HasTag(v1, "ownscan") then
                CollectionService:RemoveTag(v1, "ownscan")
            end
        end
    end

    if v5.datalink then
        local blip

        for k2, i in pairs(v5.datalinkBlips) do
            blip = i.blip

            if not k2 or not k2.Parent or not blip then
                if blip and blip.Parent then
                    blip:Destroy()
                end

                v5.datalinkBlips[k2] = nil
            elseif blip.Parent then
                v5:updateBlipPosition(k2, blip, true)
            else
                if blip and blip.Parent then
                    blip:Destroy()
                end

                v5.datalinkBlips[k2] = nil
            end
        end
    end
end

function u0:untrack() -- Line: 566
    self.pendingLock = false

    for k, v in pairs(self.lockLines) do
        v:Destroy()
    end

    table.clear(self.lockLines)
    table.clear(self.lockedTargets)

    self.isLocked = false
    self.lockedTarget = nil
    self.lockedTargetPart = nil
    shared.isTracking = false
    shared.trackedTarget = nil

    if self.radarScript._clickCandidate then
        self.radarScript._clickCandidate = nil
        self.radarScript._clickCandidateIsDatalink = nil
    end

    if self.module.radarthread then
        task.cancel(self.module.radarthread)

        self.module.radarthread = nil
    end

    self.datalinkCheckCounter = nil
end

function u0.handleScopeClick(a1, a2, a3, a4)
    -- Line: 587
    -- upvalues: u0 (val)
    -- types: a2: userdata, a3: userdata, a4: userdata
    local v1
    local v2 = (a2.X - a3.X) / a4.X
    local v3 = (a2.Y - a3.Y) / a4.Y
    local v4 = nil
    local v5 = (1 / 0)

    for k, v in pairs(a1.blips) do
        if v.Visible and v.Parent then
            v1 = math.sqrt((v2 - v.Position.X.Scale) ^ 2 + (v3 - v.Position.Y.Scale) ^ 2)

            if v1 < 0.05 and v1 < v5 then
                v5 = v1
                v4 = {targetPart = k, blip = v}
            end
        end
    end

    if a1.datalink then
        local blip, v6

        for k2, i in pairs(a1.datalinkBlips) do
            blip = i.blip

            if blip and blip.Visible and blip.Parent then
                v6 = math.sqrt((v2 - blip.Position.X.Scale) ^ 2 + (v3 - blip.Position.Y.Scale) ^ 2)

                if v6 < 0.05 and v6 < v5 then
                    v5 = v6
                    v4 = {isDatalink = true, targetPart = k2, blip = blip}
                end
            end
        end
    end

    if not v4 then
        a1:untrack()
        return
    end

    v5 = u0.getParentModel(v4.targetPart)

    if not v5 then
        return
    end

    a1:handleBlipClick(v5, v4.targetPart)
end

function u0:handleBlipClick(a2, a3) -- Line: 625; types: a3: userdata
    local v1
    local v2 = a2

    if a2:IsDescendantOf(workspace.Drones) then
        v1 = a2:IsA("Model") and a2 or a2:FindFirstAncestorOfClass("Model")
        v2 = v1 and v1:FindFirstChild("Hitbox", true) or a3 or a2
    end

    if not (self.datalinkBlips[a3] ~= nil or self.radarScript.canLockTarget(v2)) then
        return
    end

    local v3 = v1

    if not v3 then
        local TopPoint = v2:FindFirstChild("TopPoint", true)
            or v2:IsA("Model") and v2.PrimaryPart or v2
        local HullNode = v2:FindFirstChild("HullNode")
            or v2:IsA("Model") and v2.PrimaryPart or v2
        local v4 = {workspace.Vehicles, workspace.VehiclesSim, workspace.Drones}
        local Tagged = self.module.cs:GetTagged("SmokeObj")
        local v5 = #Tagged

        for i = 1, v5 do
            v4[#v4 + 1] = Tagged[i]
        end

        local v6 = select(1, self.module.segmentRay(self.vehicle.Position, TopPoint.Position, v4, true))
        local v7 = select(1, self.module.segmentRay(self.vehicle.Position, HullNode.Position, v4, true))
        v3 = not v6 or not v7
    end

    if not v3 then
        return
    end

    self.pendingLock = true

    if self.module.radarthread then
        task.cancel(self.module.radarthread)

        self.module.radarthread = nil
    end

    self.radarScript._clickCandidate = v2
    self.radarScript._clickCandidateIsDatalink = v1
    shared.isTracking = true
    shared.trackedTarget = v2

    for k, v in pairs(self.lockLines) do
        v:Destroy()
    end

    table.clear(self.lockLines)
    table.clear(self.lockedTargets)

    self.lockedTarget = a2
    self.lockedTargetPart = a3
    self.isLocked = true

    if not self.lockedTargets[a3] then
        self.lockedTargets[a3] = a2
        local Frame = Instance.new("Frame")
        Frame.Name = "LockLine"
        Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Frame.BorderSizePixel = 0
        Frame.ZIndex = (self.tracks and self.tracks.ZIndex or 2) + 1
        Frame.Parent = self.scope
        self.lockLines[a3] = Frame
    end

    if self.module._startTrack then
        task.defer(function() -- Line: 680; upvalues: self (val), a3 (val)
            if self.isLocked and self.lockedTargetPart == a3 then
                self.module._startTrack()
            end

            task.wait(0.1)

            self.pendingLock = false
        end)
        return
    end

    self.pendingLock = false
end

function u0.createCursor(a1) -- Line: 692; types: a1: userdata
    local Frame = Instance.new("Frame")
    Frame.Name = "RadarCursor"
    Frame.Size = UDim2.fromOffset(24, 24)
    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.ZIndex = 100
    Frame.Visible = false
    Frame.Parent = a1
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 2
    UIStroke.Transparency = 0
    UIStroke.Parent = Frame

    return Frame
end

function u0.setupControls(a1, a2)
    -- Line: 714
    -- upvalues: u0 (val), UserInputService (val), GuiService (val)
    -- types: a2: boolean
    u0.setupHinge(a1.hinge, a1.hzAngle, a1.halfFOV, a1.origRate, a1.servoSpeed)

    table.insert(
        a1.connections,
        (UserInputService.InputBegan:Connect(function(a1_2, a2)
            -- Line: 717
            -- upvalues: a1 (val), u0 (upval)
            -- types: a1_2: userdata, a2: boolean
            if a2 then
                return
            end

            if a1_2.KeyCode == Enum.KeyCode.LeftBracket then
                a1.currentRange = math.max(a1.currentRange / 2, u0.MIN_RANGE)
                a1:updateLabels()

                return
            end

            if a1_2.KeyCode == Enum.KeyCode.RightBracket then
                a1.currentRange = math.min(a1.currentRange * 2, a1.maxRange)
                a1:updateLabels()
            end
        end))
    )

    if not a2 then
        return
    end

    table.insert(
        a1.connections,
        (UserInputService.InputChanged:Connect(function(a1_2)
            -- Line: 731
            -- upvalues: UserInputService (upval), a1 (val), GuiService (upval)
            if a1_2.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end

            local MouseLocation = UserInputService:GetMouseLocation()
            local AbsolutePosition = a1.scope.AbsolutePosition
            local AbsoluteSize = a1.scope.AbsoluteSize
            local v1 = MouseLocation - GuiService:GetGuiInset()
            local v2 = false

            if AbsolutePosition.X <= v1.X then
                v2 = false

                if v1.X <= AbsolutePosition.X + AbsoluteSize.X then
                    v2 = false

                    if AbsolutePosition.Y <= v1.Y then
                        v2 = v1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end

            if a1.cursor then
                a1.cursor.Visible = v2

                if v2 then
                    a1.cursor.Position = UDim2.fromScale((v1.X - AbsolutePosition.X) / AbsoluteSize.X, (v1.Y - AbsolutePosition.Y) / AbsoluteSize.Y)
                end
            end
        end))
    )

    if a1.scope:IsA("TextButton") then
        table.insert(
            a1.connections,
            (a1.scope.MouseButton1Click:Connect(function()
                -- Line: 752
                -- upvalues: UserInputService (upval), GuiService (upval), u0 (upval), a1 (val)
                local v1 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
                u0.handleScopeClick(a1, v1, a1.scope.AbsolutePosition, a1.scope.AbsoluteSize)
            end))
        )
    end
end

function u0.setupRangeControls(a1, a2) -- Line: 760; upvalues: u0 (val)
    return (a2.InputBegan:Connect(function(a1_2, a2)
        -- Line: 761
        -- upvalues: a1 (val), u0 (upval)
        -- types: a1_2: userdata, a2: boolean
        if a2 then
            return
        end

        if a1_2.KeyCode == Enum.KeyCode.LeftBracket then
            a1.currentRange = math.max(a1.currentRange / 2, u0.MIN_RANGE)
            a1:updateLabels()

            return
        end

        if a1_2.KeyCode == Enum.KeyCode.RightBracket then
            a1.currentRange = math.min(a1.currentRange * 2, a1.maxRange)
            a1:updateLabels()
        end
    end))
end

function u0.destroyRadar(a1) -- Line: 774; upvalues: u0 (val), CollectionService (val)
    local v1
    a1.isActive = false

    for k, v in pairs(a1.blips) do
        v1 = u0.getParentModel(k)

        if v1 and CollectionService:HasTag(v1, "ownscan") then
            CollectionService:RemoveTag(v1, "ownscan")
        end
    end

    for i, i2 in ipairs(a1.connections) do
        if typeof(i2) == "RBXScriptConnection" then
            i2:Disconnect()
        elseif typeof(i2) == "thread" then
            task.cancel(i2)
        end
    end

    table.clear(a1.connections)

    if a1.gui then
        a1.gui:Destroy()
    end

    if a1.hinge and a1.hinge.ActuatorType == Enum.ActuatorType.Motor then
        a1.hinge.AngularVelocity = 0
    end

    for k2, j in pairs(a1.lockLines) do
        j:Destroy()
    end

    table.clear(a1.lockLines)
    table.clear(a1.lockedTargets)

    for k3, k4 in pairs(a1.blips) do
        k4:Destroy()
    end

    table.clear(a1.blips)
    table.clear(a1.lastPing)

    for k5, n in pairs(a1.datalinkBlips) do
        if n.blip then
            n.blip:Destroy()
        end
    end

    table.clear(a1.datalinkBlips)

    a1.tslb = nil
end

function u0.flashNewBlip(a1, a2) -- Line: 802; types: a1: userdata, a2: number?
    local BackgroundTransparency, TextStrokeTransparency, TextStrokeTransparency_2, TextTransparency,
        TextTransparency_2, Transparency, UIStroke

    if not a1 then
        return
    end

    local u3 = (a2 or 1.5) / 6
    local u13 = a1:FindFirstChild("Frame")

    if not u13 then
        u13 = a1:FindFirstChildWhichIsA("Frame")
    end

    if not u13 then
        UIStroke = a1:FindFirstChildOfClass("UIStroke")
    else
        UIStroke = u13:FindFirstChildOfClass("UIStroke")

        if not UIStroke then
            UIStroke = a1:FindFirstChildOfClass("UIStroke")
        end
    end

    local Alt = a1:FindFirstChild("Alt")
    local MSLText = a1:FindFirstChild("MSLText")
    local VelocityLine = a1:FindFirstChild("VelocityLine")

    if not u13 then
        BackgroundTransparency = 0
    else
        BackgroundTransparency = u13.BackgroundTransparency

        if not BackgroundTransparency then
            BackgroundTransparency = 0
        end
    end

    if not UIStroke then
        Transparency = 0
    else
        Transparency = UIStroke.Transparency

        if not Transparency then
            Transparency = 0
        end
    end

    if not Alt or not Alt:IsA("TextLabel") then
        TextTransparency = 0
    else
        TextTransparency = Alt.TextTransparency

        if not TextTransparency then
            TextTransparency = 0
        end
    end

    if not Alt or not Alt:IsA("TextLabel") then
        TextStrokeTransparency = 0
    else
        TextStrokeTransparency = Alt.TextStrokeTransparency

        if not TextStrokeTransparency then
            TextStrokeTransparency = 0
        end
    end

    if not MSLText or not MSLText:IsA("TextLabel") then
        TextTransparency_2 = 0
    else
        TextTransparency_2 = MSLText.TextTransparency

        if not TextTransparency_2 then
            TextTransparency_2 = 0
        end
    end

    if not MSLText or not MSLText:IsA("TextLabel") then
        TextStrokeTransparency_2 = 0
    else
        TextStrokeTransparency_2 = MSLText.TextStrokeTransparency

        if not TextStrokeTransparency_2 then
            TextStrokeTransparency_2 = 0
        end
    end

    a1:SetAttribute("IsFlashing", true)

    task.spawn(function()
        -- Line: 823
        -- upvalues: u13 (val), BackgroundTransparency (val), UIStroke (val), Transparency (val), Alt (val)
        -- upvalues: TextTransparency (val), TextStrokeTransparency (val), MSLText (val), TextTransparency_2 (val)
        -- upvalues: TextStrokeTransparency_2 (val), VelocityLine (val), u3 (val), a1 (val)
        for i = 1, 3 do
            if u13 then
                u13.BackgroundTransparency = BackgroundTransparency
            end

            if UIStroke then
                UIStroke.Transparency = Transparency
            end

            if Alt and Alt:IsA("TextLabel") then
                Alt.TextTransparency = TextTransparency
                Alt.TextStrokeTransparency = TextStrokeTransparency
            end

            if MSLText and MSLText:IsA("TextLabel") then
                MSLText.TextTransparency = TextTransparency_2
                MSLText.TextStrokeTransparency = TextStrokeTransparency_2
            end

            if VelocityLine then
                VelocityLine.BackgroundTransparency = 0
            end

            task.wait(u3)

            if u13 then
                u13.BackgroundTransparency = 1
            end

            if UIStroke then
                UIStroke.Transparency = 1
            end

            if Alt and Alt:IsA("TextLabel") then
                Alt.TextTransparency = 1
                Alt.TextStrokeTransparency = 1
            end

            if MSLText and MSLText:IsA("TextLabel") then
                MSLText.TextTransparency = 1
                MSLText.TextStrokeTransparency = 1
            end

            if VelocityLine then
                VelocityLine.BackgroundTransparency = 1
            end

            task.wait(u3)
        end

        if u13 then
            u13.BackgroundTransparency = BackgroundTransparency
        end

        if UIStroke then
            UIStroke.Transparency = Transparency
        end

        if Alt and Alt:IsA("TextLabel") then
            Alt.TextTransparency = TextTransparency
            Alt.TextStrokeTransparency = TextStrokeTransparency
        end

        if MSLText and MSLText:IsA("TextLabel") then
            MSLText.TextTransparency = TextTransparency_2
            MSLText.TextStrokeTransparency = TextStrokeTransparency_2
        end

        if VelocityLine then
            VelocityLine.BackgroundTransparency = 0
        end

        a1:SetAttribute("IsFlashing", false)
    end)
end

return u0
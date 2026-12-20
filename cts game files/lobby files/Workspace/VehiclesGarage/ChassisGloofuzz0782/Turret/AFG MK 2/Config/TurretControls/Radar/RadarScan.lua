-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarScan
-- Decompile time: 28.91 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")
local RadarCore = require(script.Parent.RadarCore)
local RadarEW = require(script.Parent.RadarEW)
local u19 = setmetatable(
    {},
    {__mode = "k"}
)
local u23 = setmetatable(
    {},
    {__mode = "k"}
)

local function getState(a1) -- Line: 12; upvalues: u23 (val)
    local v1 = u23[a1]

    if not v1 then
        u23[a1] = {hits = 0, lastVel = Vector3.new(0, 0, 0), lastSeen = 0, firm = false}
    end

    return v1
end

local function clearState(a1) -- Line: 21; upvalues: u23 (val)
    u23[a1] = nil
end

function u0.getTrackState(a1) -- Line: 25; upvalues: u23 (val)
    return u23[a1]
end

function u0.getCoastedPosition(a1, a2) -- Line: 29; upvalues: u23 (val)
    local v1 = u23[a1]

    if v1 and v1.firm and v1.lastPos then
        local v2 = (a2 or os.clock()) - v1.lastSeen
        return v1.lastPos + v1.lastVel * v2, v2, v1.lastVel
    end

    return nil
end

local function passesGates(a1, a2, a3) -- Line: 37
    local v1 = a1.vehicle.CFrame:VectorToObjectSpace(a2.Position - a1.vehicle.Position)
    local v2 = a1.vehicle:GetAttribute("HzAngle") or 360

    if v2 < 360 and 0 <= v1.Z then
        return false
    end

    local v3 = math.deg((math.atan2(math.abs(v1.X), -v1.Z)))
    local v4 = math.deg((math.atan2(math.abs(v1.Y), -v1.Z)))

    if v2 / 2 < v3 or (a1.vehicle:GetAttribute("VtAngle") or 90) / 2 < v4 then
        return false
    end

    return true
end

local function passesLOS(a1, a2, a3, a4, a5) -- Line: 48
    return not select(1, a1.module.segmentRay(a1.vehicle.Position, a2.Position, if a3 == "missile" then a5 or a4 else not (a3 ~= "chaff") and a5 or a4, true))
end

local function passesMTI(a1, a2, a3) -- Line: 54; upvalues: RadarCore (val)
    if a2 and a3 then
        local v1 = a1:IsA("BasePart")
            and a1.AssemblyLinearVelocity.Magnitude / RadarCore.STUDS_PER_M
            or 0
        local v2 = false

        if a2 <= v1 then
            v2 = v1 <= a3
        end

        return v2
    end

    return true
end

local function passesRange(a1, a2) -- Line: 60; upvalues: RadarCore (val)
    return (a2.Position - a1.vehicle.Position).Magnitude / RadarCore.STUDS_PER_M
        <= a1.currentRange
end

function u0.didBeamCross(a1, a2, a3, a4, a5) -- Line: 65; upvalues: RadarCore (val)
    local v1 = RadarCore.h(a3 - a4)

    if v1.Magnitude == 0 then
        return false
    end

    local v2 = v1:Dot((RadarCore.h(a1.LookVector)))
    local v3 = v1:Dot((RadarCore.h(a2.LookVector)))
    v1 = math.deg((math.acos((math.clamp(v2, -1, 1)))))
    local v4 = math.deg((math.acos((math.clamp(v3, -1, 1)))))
    local v5 = true

    if not (v4 <= a5) then
        v5 = false

        if a5 < v1 then
            v5 = false

            if v4 <= a5 * 2 then
                v5 = v2 < v3
            end
        end
    end

    return v5
end

function u0.sweep(a1, a2, a3)
    -- Line: 79
    -- upvalues: u23 (val), RadarCore (val), passesGates (val), u0 (val), RadarEW (val), CollectionService (val)
    local byType = a1.byType
    local Position = a1.vehicle.Position
    local u6 = {a1.module.chassis}
    u6[2] = workspace.Vehicles
    u6[3] = workspace.VehiclesSim
    u6[4] = workspace.Drones
    local _next = next
    local Tagged, Tagged_2 = a1.module.cs:GetTagged("SmokeObj")

    for k, v in _next, Tagged, Tagged_2 do
        table.insert(u6, v)
    end

    local u34 = table.create(#u6 + 1)
    table.move(u6, 1, #u6, 1, u34)
    table.insert(u34, workspace.Projectiles)

    local u48 = os.clock()
    local u57 = a1.vehicle:GetAttribute("IntegrationHits") or 2

    if u57 < 1 then
        u57 = 1
    end

    local function processEntry(a1_2, a2_2, a3_2)
        -- Line: 95
        -- upvalues: a1 (val), u23 (upval), RadarCore (upval), passesGates (upval), u0 (upval), a2 (val), a3 (val)
        -- upvalues: Position (val), u6 (val), u34 (val), RadarEW (upval), u57 (ref), u48 (val)
        -- upvalues: CollectionService (upval)
        if a2_2 and a2_2.Parent then
            local v1, v2
            local v3 = a1.cache[a1_2]
            local model = v3 and v3.model or a1_2

            if a3_2 == "vehicle" and model:IsA("Model") and model:GetAttribute("Dead") then
                if a1.blips[model] then
                    a1.blips[model]:Destroy()

                    a1.blips[model] = nil
                    a1.lastPing[model] = nil
                end

                u23[model] = nil

                return
            end

            if shared.notchedTarget == model then
                return
            end

            if not ((a2_2.Position - a1.vehicle.Position).Magnitude
                / RadarCore.STUDS_PER_M
                <= a1.currentRange) then
                return
            end

            if a3_2 ~= "drone" and not passesGates(a1, a2_2, model) then
                return
            end

            local mtiMinSpeed = a1.mtiMinSpeed
            local mtiMaxSpeed = a1.mtiMaxSpeed

            if not mtiMinSpeed then
                v1 = true
            elseif mtiMaxSpeed then
                v2 = a2_2:IsA("BasePart")
                    and a2_2.AssemblyLinearVelocity.Magnitude / RadarCore.STUDS_PER_M
                    or 0
                v1 = false

                if mtiMinSpeed <= v2 then
                    v1 = v2 <= mtiMaxSpeed
                end
            else
                v1 = true
            end

            if not v1 then
                return
            end

            if a3_2 ~= "chaff"
                and a3_2 ~= "missile"
                and not a1.radarScript.canLockTarget(model) then
                return
            end

            if not u0.didBeamCross(a2, a3, a2_2.Position, Position, a1.gateWidth) then
                return
            end

            local v4 = a1
            local v5 = u6
            v2 = u34

            if select(1, v4.module.segmentRay(v4.vehicle.Position, a2_2.Position, if a3_2 == "missile" then v2 or v5 else not (a3_2 ~= "chaff") and v2 or v5, true)) then
                return
            end

            if a3_2 ~= "chaff" and RadarEW.isChaffOccluded(Position, a2_2.Position, a1) then
                if a1.blips[model] then
                    a1.blips[model]:Destroy()

                    a1.blips[model] = nil
                    a1.lastPing[model] = nil
                end

                u23[model] = nil

                return
            end

            v1 = u23[model]

            if not v1 then
                v1 = {hits = 0, lastVel = Vector3.new(0, 0, 0), lastSeen = 0, firm = false}
                u23[model] = v1
            end

            v1.hits = math.min(v1.hits + 1, u57 + 2)
            local lastPos = v1.lastPos
            local lastSeen = v1.lastSeen

            if lastPos and lastSeen > 0 then
                v2 = u48 - lastSeen

                if v2 > 0.001 and v2 < 1 then
                    v1.lastVel = (a2_2.Position - lastPos) / v2
                end
            end

            v1.lastPos = a2_2.Position
            v1.lastSeen = u48

            if v1.hits < u57 and not v1.firm then
                return
            end

            v1.firm = true
            a1.lastPing[model] = u48

            if not CollectionService:HasTag(model, "ownscan") then
                CollectionService:AddTag(model, "ownscan")
            end

            v5 = {part = a2_2, type = a3_2}

            if not a1.blips[model] then
                u0.createBlip(a1, model, v5)
                return
            end

            u0.refreshBlip(a1, model, v5)
        end
    end

    for k2, i in next, byType.vehicle do
        processEntry(k2, i, "vehicle")
    end

    for k3, j in next, byType.drone do
        processEntry(k3, j, "drone")
    end

    for k4, k5 in next, byType.missile do
        processEntry(k4, k5, "missile")
    end

    for k6, n in next, byType.chaff do
        processEntry(k6, n, "chaff")
    end
end

function u0.createBlip(a1, a2, a3) -- Line: 172; upvalues: u0 (val), RadarCore (val)
    local v1 = u0.getTemplate(a1, a3.type, a2, a3.part)

    if not v1 then
        return
    end

    local v2 = v1:Clone()
    v2.Name = "Track_" .. tostring(a2.Name or "Unknown")
    v2.Parent = a1.tracks
    v1 = 25
        <= (a3.part.Position.Y - a1.vehicle.Position.Y)
            / RadarCore.STUDS_PER_M

    if a3.type == "drone" then
        v1 = true
    end

    v2:SetAttribute("TargetType", a3.type)
    v2:SetAttribute("IsAirborne", v1)

    a1.blips[a2] = v2
    v1 = v2:FindFirstChildOfClass("TextButton") or v2

    if v1:IsA("GuiButton") and not v2:GetAttribute("ClickSetup") then
        v2:SetAttribute("ClickSetup", true)

        v1.MouseButton1Click:Connect(function() -- Line: 188; upvalues: a1 (val), a2 (val), a3 (val)
            a1:handleBlipClick(a2, a3.part)
        end)
    end

    u0.flashBlip(v2, 1.5)
    v2:SetAttribute("ScannedPos", a3.part.Position)
    a1:updateBlipPosition(a2, a3.part, v2, false)
end

function u0.refreshBlip(a1, a2, a3) -- Line: 198
    local v1 = a1.blips[a2]

    if not v1 then
        return
    end

    if not v1:GetAttribute("IsFlashing") then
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
    end

    v1:SetAttribute("ScannedPos", a3.part.Position)
    a1:updateBlipPosition(a2, a3.part, v1, false)

    if not a1.tslb[a2] or 5 < tick() - a1.tslb[a2] then
        a1.tslb[a2] = (tick())
        game.ReplicatedStorage.dl:FireServer(a2)
    end
end

function u0.getTemplate(a1, a2, a3, a4) -- Line: 218; upvalues: RadarCore (val)
    local v1
    local templates = a1.templates

    if a2 == "missile" then
        return templates.Missile or templates.Enemy
    end

    if a2 == "chaff" then
        return templates.Chaff or templates.Enemy
    end

    local v2 = 25
        <= (a4.Position.Y - a1.vehicle.Position.Y) / RadarCore.STUDS_PER_M

    if a2 == "drone" then
        v2 = true
    end

    local v3 = false
    local Team = a1.module.plr and a1.module.plr.Team
        or a1.module.player and a1.module.player.Team

    if a2 == "vehicle" then
        local Name = a3.Name

        if Name:sub(1, 7) == "Chassis" then
            v1 = game.Players:FindFirstChild((Name:sub(8)))

            if v1 and v1.Team == Team then
                v3 = true
            end
        end
    elseif a2 == "drone" then
        local Attribute = a3:GetAttribute("Owner")

        if Attribute then
            v1 = game.Players:FindFirstChild(Attribute)

            if v1 and v1.Team == Team then
                v3 = true
            end
        end
    end

    if v3 then
        return templates.Friendly or templates.Enemy
    end

    if v2 then
        return templates.Airborne or templates.Enemy
    end

    return templates.Enemy
end

local u37 = {}

function u37.__index(a1, a2) -- Line: 248
    if a2 == "Position" then
        return (rawget(a1, "_pos"))
    end

    if a2 == "Parent" then
        return (rawget(a1, "_parent"))
    end

    if a2 == "AssemblyLinearVelocity" then
        return (rawget(a1, "_vel"))
    end

    return nil
end

local function makeCoastProxy(a1, a2, a3) -- Line: 254; upvalues: u37 (val)
    return (setmetatable(
        {
            _pos = a1,
            _parent = a2,
            _vel = a3,
            IsA = function(a1, a2) -- Line: 255
                return a2 == "BasePart"
            end,
        },
        u37
    ))
end

function u0.updateDisplay(a1) -- Line: 258; upvalues: RadarCore (val), u19 (val), u23 (val), CollectionService (val)
    local Alt, Frame, MSLText, UIStroke, VelocityLine, part, v1, v2, v3, v4
    local v5 = os.clock()
    local _next = next
    local v6 = nil
    local v7 = a1

    for k, v in _next, a1.blips, v6 do
        v2 = v7.cache[k]
        part = v2 and v2.part

        if not part then
            v2 = RadarCore.getVehicleModels()[k]

            if v2 then
                for k2, i in next, v2 do
                    if i and i.Parent then
                        part = i
                        break
                    end
                end
            end
        elseif not part.Parent then
            v2 = RadarCore.getVehicleModels()[k]

            if v2 then
                for k3, j in next, v2 do
                    if j and j.Parent then
                        part = j
                        break
                    end
                end
            end
        end

        v4 = not part or not part.Parent
        v3 = v5 - (v7.lastPing[k] or 0)

        if v4 then
            u19[v] = nil
            v:Destroy()

            v7.blips[k] = nil
            v7.lastPing[k] = nil
            v7.lastUpdate[k] = nil
            u23[k] = nil

            if CollectionService:HasTag(k, "ownscan") then
                CollectionService:RemoveTag(k, "ownscan")
            end
        elseif not (v7.fadeTime <= v3) then
            if not v:GetAttribute("IsFlashing") then
                v4 = math.clamp(v3 / v7.fadeTime, 0, 1)
                Frame = v:FindFirstChild("Frame") or v:FindFirstChildWhichIsA("Frame")
                UIStroke = Frame and Frame:FindFirstChildOfClass("UIStroke")
                    or v:FindFirstChildOfClass("UIStroke")
                Alt = v:FindFirstChild("Alt")
                MSLText = v:FindFirstChild("MSLText")
                VelocityLine = v:FindFirstChild("VelocityLine")

                if Frame then
                    Frame.BackgroundTransparency = v4
                end

                if UIStroke then
                    UIStroke.Transparency = v4
                end

                if Alt and Alt:IsA("TextLabel") and v7.advancedRadar then
                    Alt.TextTransparency = v4
                    Alt.TextStrokeTransparency = v4
                end

                if MSLText and MSLText:IsA("TextLabel") then
                    MSLText.TextTransparency = v4
                    MSLText.TextStrokeTransparency = v4
                end

                if VelocityLine then
                    VelocityLine.BackgroundTransparency = v4
                end
            end

            if v7.sttMode and v7.isLocked then
                if v:GetAttribute("TargetType") == "chaff" then
                    v.Visible = true
                else
                    v1 = k == v7.lockedModel
                    v.Visible = v1
                end
            end
        else
            u19[v] = nil
            v:Destroy()

            v7.blips[k] = nil
            v7.lastPing[k] = nil
            v7.lastUpdate[k] = nil
            u23[k] = nil

            if CollectionService:HasTag(k, "ownscan") then
                CollectionService:RemoveTag(k, "ownscan")
            end
        end
    end
end

function u0.drawVelocityLine(a1, a2, a3, a4, a5, a6)
    -- Line: 314
    -- upvalues: u19 (val), CollectionService (val), RadarCore (val)
    local VelocityLine = a1:FindFirstChild("VelocityLine")

    if not VelocityLine then
        VelocityLine = Instance.new("Frame")
        VelocityLine.Name = "VelocityLine"
        VelocityLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        VelocityLine.BorderSizePixel = 0
        VelocityLine.AnchorPoint = Vector2.new(0.5, 0.5)
        VelocityLine.ZIndex = a1.ZIndex + 1
        VelocityLine.Parent = a1
        local UIGradient = Instance.new("UIGradient")
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 1),
            NumberSequenceKeypoint.new(0.5, 0),
            (NumberSequenceKeypoint.new(1, 0)),
        })
        UIGradient.Parent = VelocityLine
    end

    local v1 = os.clock()
    local v2 = u19[a1]
    local v3 = if not v2 or v2.part ~= a2 or not (0 < v1 - v2.t) then
        a2:IsA("BasePart") and a2.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
    else
        (a2.Position - v2.pos) / (v1 - v2.t)
    u19[a1] = {pos = a2.Position, t = v1, part = a2}
    local Magnitude = v3.Magnitude

    if Magnitude < 5 then
        VelocityLine.Visible = false
        return
    end

    v1 = a2:IsA("BasePart")

    if v1 then
        v1 = false

        if typeof(a2) == "Instance" then
            v1 = CollectionService:HasTag(a2, RadarCore.MISSILE_TAG)
        end
    end

    local v4 = v1 and Color3.fromRGB(255, 40, 25) or Color3.fromRGB(255, 255, 255)
    VelocityLine.BackgroundColor3 = v4
    local Unit = Vector3.new((a2.Position - a3).X, 0, (a2.Position - a3).Z).Unit
    v4 = Vector3.new(v3.X, 0, v3.Z)
    v3 = v4:Dot(Unit)
    local v5 = v4 - Unit * v3
    VelocityLine.Visible = true
    VelocityLine.Size = UDim2.new(math.clamp(Magnitude / 50, 0.05, 10), 0, 0, 2)
    VelocityLine.Position = UDim2.new(0.5, 0, 0.5, 0)
    local v6 = -v3
    local v7 = if not a6 then 0 else 180
    VelocityLine.Rotation = (math.deg((math.atan2(v6, (a4:Dot(v5)))))) + v7
end

function u0.flashBlip(a1, a2) -- Line: 360
    local UIStroke

    if not a1 then
        return
    end

    local u3 = (a2 or 1.5) / 6
    local Frame = a1:FindFirstChild("Frame")

    if not Frame then
        Frame = a1:FindFirstChildWhichIsA("Frame")
    end

    if not Frame then
        UIStroke = a1:FindFirstChildOfClass("UIStroke")
    else
        UIStroke = Frame:FindFirstChildOfClass("UIStroke")

        if not UIStroke then
            UIStroke = a1:FindFirstChildOfClass("UIStroke")
        end
    end

    local Alt = a1:FindFirstChild("Alt")
    a1:SetAttribute("IsFlashing", true)

    task.spawn(function() -- Line: 369; upvalues: Frame (val), UIStroke (val), Alt (val), u3 (val), a1 (val)
        for i = 1, 3 do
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

            task.wait(u3)

            if Frame then
                Frame.BackgroundTransparency = 1
            end

            if UIStroke then
                UIStroke.Transparency = 1
            end

            if Alt and Alt:IsA("TextLabel") then
                Alt.TextTransparency = 1
                Alt.TextStrokeTransparency = 1
            end

            task.wait(u3)
        end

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

        a1:SetAttribute("IsFlashing", false)
    end)
end

return u0
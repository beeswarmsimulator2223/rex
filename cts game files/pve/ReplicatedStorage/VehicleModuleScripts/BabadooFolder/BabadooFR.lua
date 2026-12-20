-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooFR
-- Decompile time: 101.48 ms

local v1 = {}
local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
local TrackUtils = require(script.Parent.TrackUtils)
local TrackEffects = require(script.Parent.TrackEffects)
local pyTh = TrackUtils.pyTh
local revPyTh = TrackUtils.revPyTh
local sin = math.sin
local cos = math.cos
local acos = math.acos
local asin = math.asin
local clamp = math.clamp
local floor = math.floor
local abs = math.abs
local max = math.max

local function safeAcos(a1) -- Line: 20; upvalues: clamp (val), acos (val)
    if a1 ~= a1 then
        return 0
    end

    return (acos((clamp(a1, -1, 1))))
end

local function safeAsin(a1) -- Line: 24; upvalues: clamp (val), asin (val)
    if a1 ~= a1 then
        return 0
    end

    return (asin((clamp(a1, -1, 1))))
end

local u31 = 0

function v1.createBaba(a1)
    -- Line: 33
    -- upvalues: TrackUtils (val), u31 (ref), RunService (val), TrackEffects (val), pyTh (val), revPyTh (val)
    -- upvalues: clamp (val), acos (val), cos (val), sin (val), asin (val), floor (val), max (val), abs (val)
    local u7 = workspace:GetAttribute("UseQhassisV5") == true
    local u9 = RaycastParams.new()
    u9.ExcludeInstances = {a1}
    u9.RespectCanCollide = true
    u9.IgnoreWater = true
    local u15 = {}

    if not a1 then
        return
    end

    local HullNode = a1:WaitForChild("HullNode")
    local Config = a1.Hull[a1.HullStr.Value].Config
    local Value = Config.SpringLength.Value
    local Value_2 = Config.SpringLengthOffset.Value
    local u34 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u40 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks.Value
    local Value_4 = Config.TracksOffsetAbs.Value
    local Value_5 = Config.TrackThickness.Value
    local u47 = true
    local u54 = TrackUtils.makeActivityGate(a1, u34, u40, u15)
    local Value_6 = shared.TrackParticles.Value

    table.insert(
        u15,
        (shared.TrackParticles.Changed:Connect(function(a1) -- Line: 58; upvalues: Value_6 (ref)
            Value_6 = a1
        end))
    )

    local IdealTrackLength = Config:FindFirstChild("IdealTrackLength")
    u31 = u31 + 1
    local u75 = u31 % 3
    local u76 = {frame = -1}
    local _next = next
    local Children, Children_2 = a1.WheelsFolder:GetChildren()

    for k, v in _next, Children, Children_2 do
        local Value_7 = Config.TracksOffset.Value

        if v.Name == "Right" then
            Value_7 = -Value_7
        end

        task.defer(function()
            -- Line: 74
            -- upvalues: TrackUtils (upval), v (val), u7 (val), Config (val), IdealTrackLength (ref), u15 (val)
            -- upvalues: RunService (upval), u47 (ref), a1 (val), Value_3 (val), HullNode (val), Value_5 (val)
            -- upvalues: TrackEffects (upval), Value_7 (ref), Value_4 (val), u54 (val), u76 (val), u75 (val), u9 (val)
            -- upvalues: Value (val), Value_2 (val), pyTh (upval), revPyTh (upval), clamp (upval), acos (upval)
            -- upvalues: cos (upval), sin (upval), asin (upval), Value_6 (ref), floor (upval), max (upval), abs (upval)
            -- upvalues: u34 (val), u40 (val)
            local v1
            local u1133 = 0
            local v2 = TrackUtils.findWheelRef(v, u7)

            if not v2 then
                return
            end

            local u1137 = (v2.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1099 = {}
            local u1126 = {}
            local u1117 = {}
            local u1149 = {}
            local u1153 = {}
            local u1156 = {}
            local u1159 = {}
            local u1112 = -u1137 + Config.TrackThickness.Value / 2

            if not IdealTrackLength then
                IdealTrackLength = Instance.new("NumberValue")
                IdealTrackLength.Name = "IdealTrackLength"
                IdealTrackLength.Parent = Config
                local u39 = false

                table.insert(
                    u15,
                    (RunService.Heartbeat:Connect(function()
                        -- Line: 92
                        -- upvalues: u39 (ref), u47 (upval), u1149 (val), IdealTrackLength (upval)
                        if not u39 and u47 and u1149 and #u1149 > 0 then
                            IdealTrackLength.Value = u1149[#u1149]
                            u39 = true
                        end
                    end))
                )
            end

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1156, u1159, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1126, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1099, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u1112, 0)

                        table.insert(u1117, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1126, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u1099, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u1112, 0)

                    table.insert(u1117, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u1126, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u1099, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u1112, 0)

                    table.insert(u1117, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u1126, i)
                end
            end

            table.sort(
                u1099,
                function(a1, a2) -- Line: 115; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u1099 do
                if v.Name ~= "Right" then
                    table.insert(u1153, (u1099[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1153, -(u1099[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local RearWheel = v.RearWheel
            local FrontWheel = v.FrontWheel
            local u405 = #u1099
            local u627 = u405 + 1
            local u641 = u405 + 2
            local u655 = u405 + 3
            local u599 = u405 + 4
            local u753 = u405 + 5
            local u760 = u405 * 2 + 4
            local u690 = u405 * 2 + 5
            local u725 = u405 * 2 + 6
            local u711 = u405 * 2 + 7
            local u704 = u405 * 2 + 8
            local u851 = u405 * 2 + 8
            local u592 = table.create(u851)
            local u606 = table.create(u851)
            local u662 = Instance.new("Attachment", HullNode)
            u662.Name = "testtest"
            local u732 = Instance.new("Attachment", HullNode)
            local Position = HullNode.CFrame:ToObjectSpace(u1099[1].CFrame).Position
            local Position_2 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position
            local Position_3 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position
            local Position_4 = HullNode.CFrame:ToObjectSpace(u1099[u405].CFrame).Position
            local v3 = Vector3.new(Position.X, Position_4.Y, Position_4.Z)
            local u767 = Vector3.new(Position.X, Position_2.Y, Position_2.Z - 50)
            local u774 = Vector3.new(Position.X, Position_3.Y, Position_3.Z + 50)
            local u781 = v3 + Vector3.new(0, 0, -50)
            local u788 = Position + Vector3.new(0, 0, 50)
            local u613 = nil
            local u697 = nil
            local u578 = nil
            local u683 = nil
            local u564 = nil
            local u676 = nil
            local u648 = nil
            local u718 = nil
            local u669 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u585 = u1137 - Value_5 / 2
            local u634 = (RearWheel.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u571 = u585 - u634
            local u434, u441, u448, u455 = TrackEffects.ParticleDirt(u1117[u405], u732, u662, u1117[1])
            local u462 = table.create(u405)

            for k3 = 1, u405 do
                u462[k3] = (TrackEffects.ParticleDust(u1117[k3]))
            end

            local u802 = TrackEffects.getDustProperties()
            local u795 = RaycastParams.new()
            u795.CollisionGroup = "2MAP"
            u795.IgnoreWater = false
            local u809 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u816 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u823 = NumberRange.new(1, 1)
            local u476 = table.create(Value_3)
            local u837 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u529 = {}
            local u543 = {}
            local u536 = {}
            local u522 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k4, n in _next_3, Children_3, Children_4 do
                if u7 or n.Name ~= "Wheel" then
                    table.insert(u529, n)
                    table.insert(u543, (HullNode.CFrame:ToObjectSpace(n.CFrame)))
                    table.insert(u536, 0)

                    if not u7 and n:GetAttribute("WheelFollow") then
                        table.insert(u522, n)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u529)

            local X_4 = HullNode.CFrame:ToObjectSpace(u529[2].CFrame).Position.X
            local Value_10 = nil
            local u343 = table.create(#u522)

            if not u7 then
                local v4

                for k5, m in next, u522 do
                    if m:FindFirstChild("ObjVal") then
                        Value_10 = m.ObjVal.Value
                        break
                    end
                end

                local _next_5 = next
                local v5 = nil

                for k6, i5 in _next_5, u522, v5 do
                    v4 = i5:FindFirstChild("ObjVal")
                    u343[k6] = v4 and v4.Value or Value_10
                end
            end

            local u408 = table.create(u405)
            local u412 = table.create(u405)
            local isLocal = u54.isLocal
            local active = u54.active
            local u417 = -1
            local u418 = true
            local u421 = table.create(Value_3)
            local u422 = false
            local u423 = 0
            local u424 = nil
            u424 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 231
                -- upvalues: HullNode (upval), u15 (upval), u424 (ref), u54 (upval), active (ref), u434 (val)
                -- upvalues: u441 (val), u448 (val), u455 (val), u462 (val), u1156 (val), u417 (ref), u422 (ref)
                -- upvalues: TrackUtils (upval), u76 (upval), u47 (upval), u418 (ref), isLocal (val), u423 (ref)
                -- upvalues: u75 (upval), u476 (val), u421 (val), u1099 (val), u405 (val), RearWheel (ref)
                -- upvalues: FrontWheel (ref), u1133 (ref), u7 (upval), v (upval), a1 (upval), u1137 (val), u1126 (val)
                -- upvalues: u522 (val), u343 (val), u529 (val), u536 (val), u543 (val), Value_8 (val), Value_9 (val)
                -- upvalues: u9 (upval), Value (upval), Value_2 (upval), Value_5 (upval), pyTh (upval), u564 (ref)
                -- upvalues: revPyTh (upval), u571 (ref), u578 (ref), clamp (upval), acos (upval), u585 (ref)
                -- upvalues: cos (upval), sin (upval), u592 (val), u599 (val), u606 (val), u613 (ref), u1112 (val)
                -- upvalues: u627 (val), u634 (ref), u641 (val), u648 (ref), asin (upval), u655 (val), u662 (ref)
                -- upvalues: u669 (ref), u676 (ref), u683 (ref), u690 (val), u697 (ref), u704 (val), u711 (val)
                -- upvalues: u718 (ref), u725 (val), u732 (ref), u1153 (val), u1117 (val), u753 (val), u760 (val)
                -- upvalues: u767 (val), u774 (val), u781 (val), u788 (val), Value_6 (upval), floor (upval), max (upval)
                -- upvalues: abs (upval), u795 (val), u408 (val), u412 (val), u802 (val), u809 (val), u816 (val)
                -- upvalues: u823 (val), u1149 (val), Value_3 (upval), u837 (val), Value_4 (upval), u1159 (val)
                -- upvalues: u851 (val), Value_7 (upval), u34 (upval), u40 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23, v24, v25, v26, v27

                if not HullNode.Parent then
                    for k5, i18 in next, u15 do
                        i18:Disconnect()
                    end

                    u424:Disconnect()

                    return
                end

                if not u54.active then
                    if active then
                        local v28
                        u434.Rate = 0
                        u441.Rate = 0
                        u448.Rate = 0
                        u455.Rate = 0

                        for k4, i16 in next, u462 do
                            i16.Rate = 0
                        end

                        v2 = #u1156

                        for i17 = 1, v2 do
                            v28 = u1156[i17]
                            v28.Transparency = 1
                        end

                        u417 = -1
                        active = false
                        u422 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u424:Disconnect()

                    return
                end

                v2 = TrackUtils.getFrame()

                if u76.frame ~= v2 then
                    local CFrame_2 = HullNode.CFrame
                    _, _, v22 = CFrame_2:ToOrientation()
                    u76.hullCF = CFrame_2
                    u76.hullCFInv = CFrame_2:Inverse()
                    u76.hullUp = CFrame_2.UpVector
                    u76.orientZ = v22
                    u76.angBottom = CFrame.Angles(3.141592653589793, 0, v22)
                    u76.angTop = CFrame.Angles(0, 3.141592653589793, -v22)
                    u76.angZ = CFrame.Angles(0, 0, v22)
                    u76.angNegZ = CFrame.Angles(0, 0, -v22)
                    u76.onScreen = TrackUtils.onScreen(HullNode)
                    u76.camDist = TrackUtils.camDistance(HullNode)
                    u76.frame = v2
                end

                u47 = u76.onScreen

                if not u76.onScreen then
                    if u418 then
                        v5 = #u1156

                        for j = 1, v5 do
                            v22 = u1156[j]
                            v22.Transparency = 1
                        end

                        u417 = -1
                        u418 = false
                    end

                    TrackUtils.OffScreen(u434, u441, u448, u455, u462, u1156, u529)

                    u422 = false

                    return
                end

                u418 = true

                if not u54.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u434, u441, u448, u455, u462, u34, u40, v)

                    u422 = false

                    return
                end

                v2 = not isLocal and 1000 < u76.camDist
                v5 = #u1156

                if v2 and u422 and u423 == v5 and (u76.frame + u75) % 3 ~= 0 then
                    for k2 = 1, v5 do
                        u476[k2] = u76.hullCF * u421[k2]
                    end

                    TrackUtils.queueBulkMove(u1156, u476)

                    return
                end

                table.clear(u476)

                local hullCF_2 = u76.hullCF
                local hullCFInv = u76.hullCFInv
                local hullUp = u76.hullUp
                local v29 = u1099[1]
                local v30 = u1099[u405]
                local v31 = hullCFInv * RearWheel.Position
                local v32 = hullCFInv * FrontWheel.Position
                local v33 = hullCFInv * v29.Position
                v29 = hullCFInv * v30.Position
                v30 = Vector3.new(v33.X, v32.Y, v32.Z)
                local v34 = Vector3.new(v33.X, v31.Y, v31.Z)
                local v35 = Vector3.new(v33.X, v29.Y, v29.Z)
                local orientZ = u76.orientZ
                u1133 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1137, v33.X, u1126, u424, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u76.angBottom
                local angTop = u76.angTop
                local angZ = u76.angZ
                local angNegZ = u76.angNegZ

                if not u7 then
                    local Name, wheelPosUpdate
                    v3 = 0
                    v4 = #u522

                    for n = 1, v4 do
                        v7 = u343[n]
                        v3 = v3
                            + v7.CFrame:vectorToObjectSpace(v7.AssemblyAngularVelocity).X
                                * v7.Size.Y
                                / 2
                    end

                    v3 = v3 / #u522

                    for k3, m in next, u529 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v12 = HullNode
                        Name = v.Name
                        v14 = u536[k3]
                        u536[k3] = (wheelPosUpdate(k3, m, v12, Name, u543, v3, a1_2, v14, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                v3 = v31 - v29
                v4 = pyTh(v3.Y, v3.Z)
                u564 = revPyTh(v4, u571)
                v7 = v3.Y / v4

                if v7 == v7 then
                    v8 = clamp(v7, -1, 1)
                    v6 = acos(v8)
                else
                    v6 = 0
                end

                local v36 = u571 / v4

                if v36 == v36 then
                    v9 = clamp(v36, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                u578 = v6 - v7
                local v37 = if not (u578 < 0) then
                    v35 + Vector3.new(0, u585 * cos(u578), u585 * (sin(u578)))
                else
                    v35
                        + Vector3.new(0, 2 * u585 - u585 * cos(u578), -u585 * (sin(u578)))
                u592[u599] = v37
                u606[u599] = hullCF_2 * v37
                v8 = v3.Y / v4

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v36 = acos(v10)
                else
                    v36 = 0
                end

                v7 = 3.141592653589793 - v36
                v8 = u571 / v4

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v36 = acos(v10)
                else
                    v36 = 0
                end

                u613 = v7 - v36
                v37 = v35 + Vector3.new(0, u1112 * cos(u613), -u1112 * (sin(u613)))
                u592[u627] = v37
                u606[u627] = hullCF_2 * v37
                v37 = Vector3.new(v33.X, v31.Y - u634 * cos(u613), v31.Z + u634 * (sin(u613)))
                u592[u641] = v37
                u606[u641] = hullCF_2 * v37
                v37 = pyTh(v29.Y + u585 - v31.Y, v3.Z)
                v4 = revPyTh(v37, u634)
                v7 = (v3.Y - u585 + u634) / v4

                if v7 == v7 then
                    v8 = clamp(v7, -1, 1)
                    v6 = asin(v8)
                else
                    v6 = 0
                end

                u648 = v6
                v37 = Vector3.new(v33.X, v31.Y + u634 * cos(u648), v31.Z - u634 * (sin(u648)))
                u592[u655] = v37
                u606[u655] = hullCF_2 * v37
                u662.Position = v37
                v37 = v32 - v33
                v4 = u585 - u669
                v3 = pyTh(v37.Y, v37.Z)
                u676 = revPyTh(v3, v4)
                v36 = v37.Y / v3

                if v36 == v36 then
                    v9 = clamp(v36, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                v8 = v4 / v3

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v36 = acos(v10)
                else
                    v36 = 0
                end

                u683 = v7 - v36
                v6 = if not (u683 < 0) then
                    v33 + Vector3.new(0, u585 * cos(u683), -u585 * (sin(u683)))
                else
                    v33
                        + Vector3.new(0, 2 * u585 - u585 * cos(u683), u585 * (sin(u683)))
                u592[u690] = v6
                u606[u690] = hullCF_2 * v6
                v9 = v37.Y / v3

                if v9 == v9 then
                    v11 = clamp(v9, -1, 1)
                    v8 = acos(v11)
                else
                    v8 = 0
                end

                v36 = 3.141592653589793 - v8
                v9 = v4 / v3

                if v9 == v9 then
                    v11 = clamp(v9, -1, 1)
                    v8 = acos(v11)
                else
                    v8 = 0
                end

                u697 = v36 - v8
                v6 = v33 + Vector3.new(0, u1112 * cos(u697), u1112 * (sin(u697)))
                u592[u704] = v6
                u606[u704] = hullCF_2 * v6
                v6 = Vector3.new(v33.X, v32.Y - u669 * cos(u697), v32.Z - u669 * (sin(u697)))
                u592[u711] = v6
                u606[u711] = hullCF_2 * v6
                v6 = pyTh(v33.Y + u585 - v32.Y, v37.Z)
                v4 = revPyTh(v6, u669)
                v36 = (v37.Y - u585 + u669) / v4

                if v36 == v36 then
                    v9 = clamp(v36, -1, 1)
                    v7 = asin(v9)
                else
                    v7 = 0
                end

                u718 = v7
                v6 = Vector3.new(v33.X, v32.Y + u669 * cos(u718), v32.Z + u669 * (sin(u718)))
                u592[u725] = v6
                u606[u725] = hullCF_2 * v6
                u732.Position = v6

                for i5 = 1, u405 do
                    v6 = hullCFInv * u1099[i5].Position
                        + Vector3.new(u1153[i5], u1112, 0)
                    u592[i5] = v6
                    u606[i5] = hullCF_2 * v6
                    u1117[i5].Position = v6
                end

                v7 = u760

                for i6 = u753, v7 do
                    v37 = u405 * 2 + 5 - i6
                    v4 = hullCFInv * u1099[v37].Position
                        + Vector3.new(u1153[v37], -u1112, 0)
                    u592[i6] = v4
                    u606[i6] = hullCF_2 * v4
                end

                v3 = hullCF_2 * u767
                v32 = hullCF_2 * u774
                v31 = hullCF_2 * u781
                v29 = hullCF_2 * u788

                if Value_6 ~= 1 then
                    v1 = a1_2
                else
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v9 = -u1133
                        v8 = floor(v9)
                        u434.Rate = clamp(v8, 0, 20)
                        v9 = -u1133
                        v8 = floor(v9)
                        u441.Rate = clamp(v8, 0, 20)
                        v8 = floor(u1133)
                        u448.Rate = clamp(v8, 0, 20)
                        v8 = floor(u1133)
                        u455.Rate = clamp(v8, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v9 = (max(u1133, Attribute.Magnitude)) / 6
                        v8 = abs(v9)
                        v36 = floor(v8)
                        v7 = clamp(v36, 0, 6)

                        if v7 ~= 0 then
                            v36 = -hullUp
                            v1 = a1_2

                            for i7 = 1, u405 do
                                v11 = u462[i7]
                                v12 = workspace:Raycast(u606[i7], v36, u795)

                                if not v12 then
                                    v11.Rate = 0
                                else
                                    Instance_2 = v12.Instance
                                    Material = v12.Material
                                    v11.Rate = v7

                                    if Instance_2 ~= u408[i7] or Material ~= u412[i7] then
                                        u408[i7] = Instance_2
                                        u412[i7] = Material
                                        v13 = u802[Material]
                                        v11.Size = v13 and v13.Size or u809
                                        v11.Transparency = v13 and v13.Transparency or u816
                                        v11.Lifetime = v13 and v13.Lifetime or u823
                                        v11.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u405 do
                                v10 = u462[i8]
                                v10.Rate = 0
                            end

                            v1 = a1_2
                        end
                    elseif (u76.frame + u75) % 3 ~= 0 then
                        v1 = a1_2
                    else
                        v9 = -u1133
                        v8 = floor(v9)
                        u434.Rate = clamp(v8, 0, 20)
                        v9 = -u1133
                        v8 = floor(v9)
                        u441.Rate = clamp(v8, 0, 20)
                        v8 = floor(u1133)
                        u448.Rate = clamp(v8, 0, 20)
                        v8 = floor(u1133)
                        u455.Rate = clamp(v8, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v9 = (max(u1133, Attribute.Magnitude)) / 6
                        v8 = abs(v9)
                        v36 = floor(v8)
                        v7 = clamp(v36, 0, 6)

                        if v7 ~= 0 then
                            v36 = -hullUp
                            v1 = a1_2

                            for i9 = 1, u405 do
                                v11 = u462[i9]
                                v12 = workspace:Raycast(u606[i9], v36, u795)

                                if not v12 then
                                    v11.Rate = 0
                                else
                                    Instance_2 = v12.Instance
                                    Material = v12.Material
                                    v11.Rate = v7

                                    if Instance_2 ~= u408[i9] or Material ~= u412[i9] then
                                        u408[i9] = Instance_2
                                        u412[i9] = Material
                                        v13 = u802[Material]
                                        v11.Size = v13 and v13.Size or u809
                                        v11.Transparency = v13 and v13.Transparency or u816
                                        v11.Lifetime = v13 and v13.Lifetime or u823
                                        v11.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u405 do
                                v10 = u462[i10]
                                v10.Rate = 0
                            end

                            v1 = a1_2
                        end
                    end
                end

                v22 = 0

                for i11 = 1, u405 do
                    v9 = if i11 ~= 1 then i11 - 1 else 1
                    v22 = v22 + (u606[i11] - u606[v9]).Magnitude
                    u1149[i11] = v22
                end

                v22 = v22 + u585 * u613
                u1149[u627] = v22
                v22 = v22 + u564
                u1149[u641] = v22
                v22 = v22 + u634 * (u648 + 3.141592653589793 - u613)
                u1149[u655] = v22
                v22 = v22 + (u606[u599] - u606[u599 - 1]).Magnitude
                u1149[u599] = v22
                v22 = v22 + u585 * abs(u578)
                u1149[u753] = v22

                for i12 = u753 + 1, u760 do
                    v22 = v22 + (u606[i12] - u606[i12 - 1]).Magnitude
                    u1149[i12] = v22
                end

                v22 = v22 + u585 * abs(u683)
                u1149[u690] = v22
                v22 = v22 + (u606[u725] - u606[u725 - 1]).Magnitude
                u1149[u725] = v22
                v22 = v22 + u669 * (u718 + 3.141592653589793 - u697)
                u1149[u711] = v22
                v22 = v22 + u676
                u1149[u704] = v22
                v22 = v22 + u585 * u697
                u1149[u405 * 2 + 9] = v22
                v22 = u1149[#u1149]
                v7 = v22 / Value_3
                local leftBroken = if v.Name ~= "Left" then u54.rightBroken else u54.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v9 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v9 ~= u417 then
                    for i13 = 1, v5 do
                        u1156[i13].Transparency = v9
                    end

                    u417 = v9
                end

                v9 = angBottom * u837
                v8 = angTop * u837
                v11 = u1133 / 2 + 0.5
                v36 = clamp(v11, 0, 1)
                local v38 = 1 - v36
                v12 = abs(u1133) / 2
                local v39 = -(1 - clamp(v12, 0, 1))
                v10 = hullCF_2 * v35
                v35 = hullCF_2 * v34
                v34 = hullCF_2 * v30
                v30 = hullCF_2 * v33

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 505; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v40 = (u1159[1] - v1 * u1133) % v22
                u1159[1] = v40
                v11 = 1
                v12 = #u1149 - 1
                local v41 = (-1 / 0)
                local v42 = -1
                v13 = 0
                local v43 = 0
                v14 = 0
                local v44 = nil
                local LookVector = nil
                local UpVector = nil
                local v45 = 0
                local v46 = nil

                for i14 = 1, v5 do
                    v15 = if i14 ~= 1 then (v40 + v7 * (i14 - 1)) % v22 else v40
                    u1159[i14] = v15

                    if v15 < v41 then
                        v11 = 1
                    end

                    v41 = v15

                    while v11 < v12 do
                        if not (u1149[v11 + 1] <= v15) then
                            break
                        end

                        v11 = v11 + 1
                    end

                    v16 = 1

                    if v11 <= v12 and u1149[v11] <= v15 then
                        v16 = v11
                    end

                    if v16 ~= v42 then
                        v42 = v16
                        v17 = v16 + 1

                        if u851 < v17 then
                            v17 = 1
                        end

                        v43 = u1149[v16]
                        v14 = u1149[v16 + 1] - v43

                        if v16 == u405 then
                            v13 = 2
                            v46 = CFrame.new(v10, v3) * angZ
                        elseif v16 == u641 then
                            v13 = 3
                            v46 = CFrame.new(v35, v3) * angZ
                        elseif v16 == u599 then
                            v13 = 4
                            v46 = CFrame.new(v10, v31) * angZ
                        elseif v16 == u760 then
                            v13 = 5
                            v46 = CFrame.new(v30, v29) * angNegZ
                        elseif v16 == u725 then
                            v13 = 6
                            v46 = CFrame.new(v34, v32) * angNegZ
                        elseif v16 ~= u704 then
                            v18 = true

                            if v16 ~= u655 then
                                if not (u599 < v16) then
                                    v18 = v16 == u690
                                else
                                    v18 = true

                                    if not (v16 < u760) then
                                        v18 = v16 == u690
                                    end
                                end
                            end

                            v13 = if not v18 then 0 else 1
                            v19 = CFrame.new(u606[v16], u606[v17])
                            LookVector = v19.LookVector
                            v44 = v19 * (if not v18 then v9 else v8)
                            UpVector = v44.UpVector
                            v45 = if not v18 then
                                if v16 ~= u627 then if v16 ~= u711 then 0 else v36 else v38
                            else
                                v39
                        else
                            v13 = 7
                            v46 = CFrame.new(v30, v32) * angNegZ
                        end
                    end

                    v16 = v15 - v43

                    if not (v13 <= 1) then
                        v17 = if not (v14 > 0) then 0 else v16 / v14

                        if v13 == 2 then
                            v18 = u613 * v17
                            v20 = -Value_7
                            v21 = -u585 * cos(v18)
                            v23 = u585 * sin(v18)
                            v25 = CFrame.Angles(-v18, 0, 3.141592653589793)
                            v27 = Vector3.new(v20, v21, v23)
                            u476[i14] = v46 * (v25 + (v27 + v25.UpVector * Value_4))
                        elseif v13 == 3 then
                            v18 = u613 + (3.141592653589793 - u613 + u648) * v17
                            v20 = -Value_7
                            v21 = -u634 * cos(v18)
                            v23 = u634 * sin(v18)
                            v25 = CFrame.Angles(-v18, 0, 3.141592653589793)
                            v27 = Vector3.new(v20, v21, v23)
                            u476[i14] = v46 * (v25 + (v27 + v25.UpVector * Value_4))
                        elseif v13 == 4 then
                            v18 = u578 * (1 - v17)

                            if not (u578 < 0) then
                                v20 = -Value_7
                                v21 = u585 * cos(v18)
                                v23 = u585 * sin(v18)
                            else
                                v20 = -Value_7
                                v21 = 2 * u585 - u585 * cos(v18)
                                v23 = -u585 * sin(v18)
                            end

                            v24 = CFrame.Angles(v18, 3.141592653589793, 0)
                            v26 = Vector3.new(v20, v21, v23)
                            u476[i14] = v46 * (v24 + (v26 + v24.UpVector * Value_4))
                        elseif v13 == 5 then
                            v18 = u683 * v17

                            if not (u683 < 0) then
                                v20 = Value_7
                                v21 = u585 * cos(v18)
                                v23 = u585 * sin(v18)
                            else
                                v20 = Value_7
                                v21 = 2 * u585 - u585 * cos(v18)
                                v23 = -u585 * sin(v18)
                            end

                            v24 = CFrame.Angles(v18, 0, 0)
                            v26 = Vector3.new(v20, v21, v23)
                            u476[i14] = v46 * (v24 + (v26 + v24.UpVector * Value_4))
                        elseif v13 ~= 6 then
                            v18 = u697 * (1 - v17)
                            v20 = Value_7
                            v21 = -u585 * cos(v18)
                            v23 = u585 * sin(v18)
                            v25 = CFrame.Angles(3.141592653589793 - v18, 0, 0)
                            v27 = Vector3.new(v20, v21, v23)
                            u476[i14] = v46 * (v25 + (v27 + v25.UpVector * Value_4))
                        else
                            v18 = -u718 + (3.141592653589793 - u697 + u718) * v17
                            v20 = Value_7
                            v21 = u669 * cos(v18)
                            v23 = u669 * sin(v18)
                            v24 = CFrame.Angles(v18, 0, 0)
                            v26 = Vector3.new(v20, v21, v23)
                            u476[i14] = v46 * (v24 + (v26 + v24.UpVector * Value_4))
                        end
                    else
                        v15 = v44 + LookVector * v16

                        if v45 ~= 0 and v14 > 0 then
                            v17 = v16 / v14
                            v15 = v15 + UpVector * (v14 * 0.2 * v17 * (1 - v17) * v45)
                        end

                        u476[i14] = v15
                    end
                end

                if not v2 then
                    u422 = false
                else
                    for i15 = 1, v5 do
                        u421[i15] = hullCFInv * u476[i15]
                    end

                    u422 = true
                    u423 = v5
                end

                TrackUtils.queueBulkMove(u1156, u476)
            end))
        end)
    end

    return nil
end

return v1
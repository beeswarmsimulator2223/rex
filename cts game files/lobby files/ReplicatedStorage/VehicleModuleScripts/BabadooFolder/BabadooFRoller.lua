-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooFRoller
-- Decompile time: 109.37 ms

local v1 = {}
game:GetService("RunService")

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

local function safeAcos(a1) -- Line: 17; upvalues: clamp (val), acos (val)
    if a1 ~= a1 then
        return 0
    end

    return (acos((clamp(a1, -1, 1))))
end

local function safeAsin(a1) -- Line: 21; upvalues: clamp (val), asin (val)
    if a1 ~= a1 then
        return 0
    end

    return (asin((clamp(a1, -1, 1))))
end

local floor = math.floor
local abs = math.abs
local max = math.max
local u31 = 0

function v1.createBaba(a1)
    -- Line: 33
    -- upvalues: TrackUtils (val), u31 (ref), TrackEffects (val), pyTh (val), revPyTh (val), clamp (val), asin (val)
    -- upvalues: cos (val), sin (val), acos (val), floor (val), max (val), abs (val)
    local u7 = workspace:GetAttribute("UseQhassisV5") == true
    local u9 = RaycastParams.new()
    u9.ExcludeInstances = {a1}
    u9.RespectCanCollide = true
    u9.IgnoreWater = true
    local u15 = {}
    local HullNode = a1.HullNode
    local Config = a1.Hull[a1.HullStr.Value].Config
    local Value = Config.SpringLength.Value
    local Value_2 = Config.SpringLengthOffset.Value
    local u31_2 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u37 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks.Value
    local Value_4 = Config.TracksOffsetAbs.Value
    local Value_5 = Config.TrackThickness.Value
    local u50 = TrackUtils.makeActivityGate(a1, u31_2, u37, u15)
    local Value_6 = shared.TrackParticles.Value

    table.insert(
        u15,
        (shared.TrackParticles.Changed:Connect(function(a1) -- Line: 53; upvalues: Value_6 (ref)
            Value_6 = a1
        end))
    )

    u31 = u31 + 1
    local u67 = u31 % 3
    local u68 = {frame = -1}
    local _next = next
    local Children, Children_2 = a1.WheelsFolder:GetChildren()

    for k, v in _next, Children, Children_2 do
        local Value_7 = Config.TracksOffset.Value

        if v.Name == "Right" then
            Value_7 = -Value_7
        end

        task.defer(function()
            -- Line: 65
            -- upvalues: TrackUtils (upval), v (val), u7 (val), Config (val), a1 (val), Value_3 (val), u15 (val)
            -- upvalues: HullNode (val), Value_5 (val), TrackEffects (upval), Value_7 (ref), Value_4 (val), u50 (val)
            -- upvalues: u68 (val), u67 (val), u9 (val), Value (val), Value_2 (val), pyTh (upval), revPyTh (upval)
            -- upvalues: clamp (upval), asin (upval), cos (upval), sin (upval), acos (upval), Value_6 (ref)
            -- upvalues: floor (upval), max (upval), abs (upval), u31_2 (val), u37 (val)
            local v1, v2, v3
            local u1190 = 0
            local v4 = TrackUtils.findWheelRef(v, u7)

            if not v4 then
                return
            end

            local u1194 = (v4.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1197 = {}
            local u1199 = {}
            local u1201 = {}
            local u1204 = {}
            local u1208 = {}
            local u1212 = {}
            local u1218 = {}
            local u1182 = {}
            local v5 = -u1194 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1212, u1218, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1199, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1197, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, v5, 0)

                        table.insert(u1201, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1199, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u1197, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, v5, 0)

                    table.insert(u1201, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u1199, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u1197, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, v5, 0)

                    table.insert(u1201, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u1199, i)
                end

                if i.Name == "WheelRoller" then
                    table.insert(u1182, i)
                end
            end

            table.sort(
                u1197,
                function(a1, a2) -- Line: 94; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u1197 do
                if v.Name ~= "Right" then
                    table.insert(u1208, (u1197[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1208, -(u1197[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u1182,
                function(a1, a2) -- Line: 110; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            local FrontWheel = v.FrontWheel
            local u456 = #u1197
            local u555 = #u1182
            local u671 = u456 + 1
            local u769 = u456 + 2
            local u860 = u456 + u555 + 1
            local u741 = u456 + u555 + 2
            local u727 = u456 + u555 + 3
            local u720 = u456 + u555 + 4
            local u832 = u456 + u555 + 4
            local u664 = table.create(u832)
            local u678 = table.create(u832)
            local u685 = Instance.new("Attachment", HullNode)
            u685.Name = "testtest"

            table.insert(u1201, u685)

            local Position = HullNode.CFrame:ToObjectSpace(u1197[1].CFrame).Position
            local u562 = Vector3.new(Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local u576 = Vector3.new(Position.X, HullNode.CFrame:ToObjectSpace(u1197[u456].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u1197[u456].CFrame)).Position.Z)
            local u776 = table.create(u555)

            for k3, k4 in next, u1182 do
                v2 = Vector3.new(Position.X, HullNode.CFrame:ToObjectSpace(k4.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(k4.CFrame)).Position.Z)
                v3 = k4.Size.Y / 2 + Value_5 / 2
                u776[k3] = v2 + Vector3.new(0, v3, 0)

                table.insert(u1201, true)
            end

            local u748 = Instance.new("Attachment", HullNode)
            table.insert(u1201, u748)
            table.insert(u1201, true)
            table.insert(u1201, true)

            local u783 = Vector3.new(Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50)
            local u790 = u576 + Vector3.new(0, 0, -50)
            local u713 = nil
            local u706 = nil
            local u657 = nil
            local u734 = nil
            local u699 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            v2 = u1194 - Value_5 / 2
            local u692 = u1197[1].Size.Y / 2 + Value_5 / 2
            local u650 = u1197[u456].Size.Y / 2 + Value_5 / 2
            local u643 = (u1182[1].Size.Y + Value_5) / 2
            local v6 = v2 - u643
            local ParticleDirt = TrackEffects.ParticleDirt
            local v7 = u1201[u456]
            local v8 = u1201[u456 + 1]
            local u485, u492, u499, u506 = ParticleDirt(v7, u748, v8, u1201[1])
            local u513 = table.create(u456)

            for n = 1, u456 do
                u513[n] = (TrackEffects.ParticleDust(u1201[n]))
            end

            local u804 = TrackEffects.getDustProperties()
            local u797 = RaycastParams.new()
            u797.CollisionGroup = "2MAP"
            u797.IgnoreWater = false
            local u811 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u818 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u825 = NumberRange.new(1, 1)
            local u527 = table.create(Value_3)
            local u846 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u608 = {}
            local u622 = {}
            local u615 = {}
            local u601 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_4 = next
            local Children_3, Children_4 = v:GetChildren()

            for k5, m in _next_4, Children_3, Children_4 do
                if u7 or m.Name ~= "Wheel" then
                    table.insert(u608, m)
                    table.insert(u622, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u615, 0)

                    if not u7 and m:GetAttribute("WheelFollow") then
                        table.insert(u601, m)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u608)

            local X_4 = HullNode.CFrame:ToObjectSpace(u608[2].CFrame).Position.X
            local Value_10 = nil
            local u394 = table.create(#u601)

            if not u7 then
                local v9

                for k6, i5 in next, u601 do
                    if i5:FindFirstChild("ObjVal") then
                        Value_10 = i5.ObjVal.Value
                        break
                    end
                end

                local _next_6 = next
                local v10 = nil

                for k7, i6 in _next_6, u601, v10 do
                    v9 = i6:FindFirstChild("ObjVal")
                    u394[k7] = v9 and v9.Value or Value_10
                end
            end

            local u459 = table.create(u456)
            local u463 = table.create(u456)
            local isLocal = u50.isLocal
            local active = u50.active
            local u468 = -1
            local u469 = true
            local u472 = table.create(Value_3)
            local u473 = false
            local u474 = 0
            local u475 = nil
            u475 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 220
                -- upvalues: HullNode (upval), u15 (upval), u475 (ref), u50 (upval), active (ref), u485 (val)
                -- upvalues: u492 (val), u499 (val), u506 (val), u513 (val), u1212 (val), u468 (ref), u473 (ref)
                -- upvalues: TrackUtils (upval), u68 (upval), u469 (ref), isLocal (val), u474 (ref), u67 (upval)
                -- upvalues: u527 (val), u472 (val), u1197 (val), u456 (val), FrontWheel (ref), u1182 (val), u555 (val)
                -- upvalues: u562 (ref), Position (ref), u576 (ref), u1190 (ref), u7 (upval), v (upval), a1 (upval)
                -- upvalues: u1194 (val), u1199 (val), u601 (val), u394 (val), u608 (val), u615 (val), u622 (val)
                -- upvalues: Value_8 (val), Value_9 (val), u9 (upval), Value (upval), Value_2 (upval), Value_5 (upval)
                -- upvalues: pyTh (upval), u643 (val), revPyTh (upval), u650 (val), u657 (ref), clamp (upval)
                -- upvalues: asin (upval), cos (upval), sin (upval), u664 (val), u671 (val), u678 (val), u685 (ref)
                -- upvalues: u692 (val), u699 (ref), u706 (ref), u713 (ref), acos (upval), u720 (val), u727 (val)
                -- upvalues: u734 (ref), u741 (val), u748 (ref), u1208 (val), u1201 (val), u769 (val), u776 (val)
                -- upvalues: u783 (val), u790 (val), Value_6 (upval), floor (upval), max (upval), abs (upval)
                -- upvalues: u797 (val), u459 (val), u463 (val), u804 (val), u811 (val), u818 (val), u825 (val)
                -- upvalues: u832 (val), u1204 (val), Value_3 (upval), u846 (val), Value_4 (upval), u1218 (val)
                -- upvalues: u860 (val), Value_7 (upval), u31_2 (upval), u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23, v24, v25, v26

                if not HullNode.Parent then
                    for k5, i17 in next, u15 do
                        i17:Disconnect()
                    end

                    u475:Disconnect()

                    return
                end

                if not u50.active then
                    if active then
                        local v27
                        u485.Rate = 0
                        u492.Rate = 0
                        u499.Rate = 0
                        u506.Rate = 0

                        for k4, i15 in next, u513 do
                            i15.Rate = 0
                        end

                        v2 = #u1212

                        for i16 = 1, v2 do
                            v27 = u1212[i16]
                            v27.Transparency = 1
                        end

                        u468 = -1
                        active = false
                        u473 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u475:Disconnect()

                    return
                end

                v2 = TrackUtils.getFrame()

                if u68.frame ~= v2 then
                    local CFrame_2 = HullNode.CFrame
                    _, _, v24 = CFrame_2:ToOrientation()
                    u68.hullCF = CFrame_2
                    u68.hullCFInv = CFrame_2:Inverse()
                    u68.hullUp = CFrame_2.UpVector
                    u68.orientZ = v24
                    u68.angBottom = CFrame.Angles(3.141592653589793, 0, v24)
                    u68.angRoller = CFrame.Angles(0, 3.141592653589793, -v24)
                    u68.angZ = CFrame.Angles(0, 0, v24)
                    u68.angNegZ = CFrame.Angles(0, 0, -v24)
                    u68.onScreen = TrackUtils.onScreen(HullNode)
                    u68.camDist = TrackUtils.camDistance(HullNode)
                    u68.frame = v2
                end

                if not u68.onScreen then
                    if u469 then
                        v7 = #u1212

                        for j = 1, v7 do
                            v24 = u1212[j]
                            v24.Transparency = 1
                        end

                        u468 = -1
                        u469 = false
                    end

                    TrackUtils.OffScreen(u485, u492, u499, u506, u513, u1212, u608)

                    u473 = false

                    return
                end

                u469 = true

                if not u50.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u485, u492, u499, u506, u513, u31_2, u37, v)

                    u473 = false

                    return
                end

                v2 = not isLocal and 1000 < u68.camDist
                v7 = #u1212

                if v2 and u473 and u474 == v7 and (u68.frame + u67) % 3 ~= 0 then
                    for k2 = 1, v7 do
                        u527[k2] = u68.hullCF * u472[k2]
                    end

                    TrackUtils.queueBulkMove(u1212, u527)

                    return
                end

                table.clear(u527)

                local hullCF_2 = u68.hullCF
                local hullCFInv = u68.hullCFInv
                local hullUp = u68.hullUp
                local v28 = u1197[1]
                local v29 = u1197[u456]
                local v30 = hullCFInv * FrontWheel.Position
                local v31 = hullCFInv * v28.Position
                v28 = hullCFInv * v29.Position
                v29 = hullCFInv * u1182[1].Position
                local v32 = hullCFInv * u1182[u555].Position
                u562 = Vector3.new(v31.X, v30.Y, v30.Z)
                u576 = Vector3.new(v31.X, v28.Y, v28.Z)
                local orientZ = u68.orientZ
                u1190 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1194, v31.X, u1199, u475, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u68.angBottom
                local angRoller = u68.angRoller
                local angZ = u68.angZ
                local angNegZ = u68.angNegZ

                if not u7 then
                    local Name, wheelPosUpdate
                    v3 = 0
                    v4 = #u601

                    for n = 1, v4 do
                        v6 = u394[n]
                        v3 = v3
                            + v6.CFrame:vectorToObjectSpace(v6.AssemblyAngularVelocity).X
                                * v6.Size.Y
                                / 2
                    end

                    v3 = v3 / #u601

                    for k3, m in next, u608 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v12 = HullNode
                        Name = v.Name
                        v13 = u615[k3]
                        u615[k3] = (wheelPosUpdate(k3, m, v12, Name, u622, v3, a1_2, v13, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                v3 = v28 - v29
                pyTh(v3.Y, v3.Z)

                v4 = pyTh(v29.Y + u643 - v28.Y, v3.Z)
                v29 = revPyTh(v4, u650)
                local v33 = (v3.Y - u643 + u650) / v29

                if v33 == v33 then
                    v8 = clamp(v33, -1, 1)
                    v5 = asin(v8)
                else
                    v5 = 0
                end

                u657 = v5
                v4 = u576 + Vector3.new(0, u650 * cos(u657), -u650 * (sin(u657)))
                u664[u671] = v4
                u678[u671] = hullCF_2 * v4
                u685.Position = v4
                v4 = v30 - v31
                v3 = v30 - v32
                v29 = u692 - u699
                v28 = pyTh(v4.Y, v4.Z)
                u706 = revPyTh(v28, v29)
                v8 = v4.Y / v28

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v6 = acos(v10)
                else
                    v6 = 0
                end

                v33 = 3.141592653589793 - v6
                v8 = v29 / v28

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v6 = acos(v10)
                else
                    v6 = 0
                end

                u713 = v33 - v6
                v4 = -u692
                v29 = v31 + Vector3.new(0, v4 * cos(u713), v4 * (sin(u713)))
                u664[u720] = v29
                u678[u720] = hullCF_2 * v29
                v4 = Vector3.new(v31.X, v30.Y - u699 * cos(u713), v30.Z - u699 * (sin(u713)))
                u664[u727] = v4
                u678[u727] = hullCF_2 * v4
                v4 = pyTh(v32.Y + u643 - v30.Y, v3.Z)
                v32 = revPyTh(v4, u699)
                v33 = (v3.Y - u643 + u699) / v32

                if v33 == v33 then
                    v8 = clamp(v33, -1, 1)
                    v5 = asin(v8)
                else
                    v5 = 0
                end

                u734 = v5
                v4 = Vector3.new(v31.X, v30.Y + u699 * cos(u734), v30.Z + u699 * (sin(u734)))
                u664[u741] = v4
                u678[u741] = hullCF_2 * v4
                u748.Position = v4

                for i5 = 1, u456 do
                    v4 = hullCFInv * u1197[i5].Position
                        + Vector3.new(u1208[i5], -(u1197[i5].Size.Y / 2 + Value_5 / 2), 0)
                    u664[i5] = v4
                    u678[i5] = hullCF_2 * v4
                    u1201[i5].Position = v4
                end

                for i6 = 1, u555 do
                    v9 = u769 - 1 + i6
                    u678[v9] = hullCF_2 * u776[i6]
                end

                v3 = hullCF_2 * u783
                v32 = hullCF_2 * u790

                if Value_6 ~= 1 then
                    v1 = a1_2
                else
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v8 = -u1190
                        v6 = floor(v8)
                        u485.Rate = clamp(v6, 0, 20)
                        v8 = -u1190
                        v6 = floor(v8)
                        u492.Rate = clamp(v6, 0, 20)
                        v6 = floor(u1190)
                        u499.Rate = clamp(v6, 0, 20)
                        v6 = floor(u1190)
                        u506.Rate = clamp(v6, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v8 = (max(u1190, Attribute.Magnitude)) / 6
                        v6 = abs(v8)
                        v33 = floor(v6)
                        v30 = clamp(v33, 0, 6)

                        if v30 ~= 0 then
                            v29 = -hullUp
                            v1 = a1_2

                            for i7 = 1, u456 do
                                v28 = u513[i7]
                                v8 = workspace:Raycast(u678[i7], v29, u797)

                                if not v8 then
                                    v28.Rate = 0
                                else
                                    Instance_2 = v8.Instance
                                    Material = v8.Material
                                    v28.Rate = v30

                                    if Instance_2 ~= u459[i7] or Material ~= u463[i7] then
                                        u459[i7] = Instance_2
                                        u463[i7] = Material
                                        v11 = u804[Material]
                                        v28.Size = v11 and v11.Size or u811
                                        v28.Transparency = v11 and v11.Transparency or u818
                                        v28.Lifetime = v11 and v11.Lifetime or u825
                                        v28.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u456 do
                                v8 = u513[i8]
                                v8.Rate = 0
                            end

                            v1 = a1_2
                        end
                    elseif (u68.frame + u67) % 3 ~= 0 then
                        v1 = a1_2
                    else
                        v8 = -u1190
                        v6 = floor(v8)
                        u485.Rate = clamp(v6, 0, 20)
                        v8 = -u1190
                        v6 = floor(v8)
                        u492.Rate = clamp(v6, 0, 20)
                        v6 = floor(u1190)
                        u499.Rate = clamp(v6, 0, 20)
                        v6 = floor(u1190)
                        u506.Rate = clamp(v6, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v8 = (max(u1190, Attribute.Magnitude)) / 6
                        v6 = abs(v8)
                        v33 = floor(v6)
                        v30 = clamp(v33, 0, 6)

                        if v30 ~= 0 then
                            v29 = -hullUp
                            v1 = a1_2

                            for i9 = 1, u456 do
                                v28 = u513[i9]
                                v8 = workspace:Raycast(u678[i9], v29, u797)

                                if not v8 then
                                    v28.Rate = 0
                                else
                                    Instance_2 = v8.Instance
                                    Material = v8.Material
                                    v28.Rate = v30

                                    if Instance_2 ~= u459[i9] or Material ~= u463[i9] then
                                        u459[i9] = Instance_2
                                        u463[i9] = Material
                                        v11 = u804[Material]
                                        v28.Size = v11 and v11.Size or u811
                                        v28.Transparency = v11 and v11.Transparency or u818
                                        v28.Lifetime = v11 and v11.Lifetime or u825
                                        v28.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u456 do
                                v8 = u513[i10]
                                v8.Rate = 0
                            end

                            v1 = a1_2
                        end
                    end
                end

                v24 = 0

                for i11 = 1, u832 do
                    if i11 <= u456 then
                        v9 = u678[i11]
                        v12 = i11 - 1
                        v24 = v24 + (v9 - u678[clamp(v12, 1, u832)]).Magnitude
                    elseif i11 == u456 + 1 then
                        v24 = v24 + (u650 * 3.141592653589793 + u657)
                    elseif not (u456 + 2 <= i11) then
                        if i11 == u456 + u555 + 3 then
                            v24 = v24 + u699 * (u734 + 3.141592653589793 - u713)
                        elseif i11 == u456 + u555 + 4 then
                            v24 = v24 + u706
                        end
                    elseif i11 <= u456 + u555 + 2 then
                        v24 = v24 + (u678[i11] - u678[i11 - 1]).Magnitude
                    elseif i11 == u456 + u555 + 3 then
                        v24 = v24 + u699 * (u734 + 3.141592653589793 - u713)
                    elseif i11 == u456 + u555 + 4 then
                        v24 = v24 + u706
                    end

                    u1204[i11] = v24
                end

                v24 = v24 + u692 * u713
                u1204[u456 + u555 + 5] = v24
                v24 = u1204[#u1204]
                v5 = v24 / Value_3
                local leftBroken = if v.Name ~= "Left" then u50.rightBroken else u50.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v8 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v8 ~= u468 then
                    for i12 = 1, v7 do
                        u1212[i12].Transparency = v8
                    end

                    u468 = v8
                end

                v8 = angBottom * u846
                v6 = angRoller * u846
                v10 = u1190 / 2 + 0.5
                v33 = clamp(v10, 0, 1)
                local v34 = 1 - v33
                v11 = abs(u1190) / 2
                v34 = -(1 - clamp(v11, 0, 1))
                local v35 = hullCF_2 * u576
                v9 = hullCF_2 * u562
                v10 = hullCF_2 * v31

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 447; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v36 = (u1218[1] - v1 * u1190) % v24
                u1218[1] = v36
                v11 = 1
                local v37 = #u1204 - 1
                v12 = (-1 / 0)
                local v38 = -1
                local v39 = 0
                local v40 = 0
                local v41 = 0
                v13 = nil
                local LookVector = nil
                local UpVector = nil
                local v42 = 0
                local v43 = nil

                for i13 = 1, v7 do
                    v14 = if i13 ~= 1 then (v36 + v5 * (i13 - 1)) % v24 else v36
                    u1218[i13] = v14

                    if v14 < v12 then
                        v11 = 1
                    end

                    v12 = v14

                    while v11 < v37 do
                        if not (u1204[v11 + 1] <= v14) then
                            break
                        end

                        v11 = v11 + 1
                    end

                    v15 = 1

                    if v11 <= v37 and u1204[v11] <= v14 then
                        v15 = v11
                    end

                    if v15 ~= v38 then
                        v38 = v15
                        v16 = v15 + 1

                        if u832 < v16 then
                            v16 = 1
                        end

                        v40 = u1204[v15]
                        v41 = u1204[v15 + 1] - v40

                        if v15 == u456 then
                            v39 = 2
                            v43 = CFrame.new(v35, v32) * angZ
                        elseif v15 == u741 then
                            v39 = 3
                            v43 = CFrame.new(v9, v3) * angNegZ
                        elseif v15 ~= u720 then
                            v17 = false

                            if u671 <= v15 then
                                v17 = v15 <= u860
                            end

                            v39 = if not v17 then 0 else 1
                            v18 = CFrame.new(u678[v15], u678[v16])
                            LookVector = v18.LookVector
                            v13 = v18 * (if not v17 then v8 else v6)
                            UpVector = v13.UpVector
                            v42 = if not v17 then if v15 ~= u727 then 0 else v33 else v34
                        else
                            v39 = 4
                            v43 = CFrame.new(v10, v3) * angNegZ
                        end
                    end

                    v15 = v14 - v40

                    if not (v39 <= 1) then
                        v16 = if not (v41 > 0) then 0 else v15 / v41

                        if v39 == 2 then
                            v17 = (3.141592653589793 + u657) * v16
                            v19 = -Value_7
                            v20 = -u650 * cos(v17)
                            v21 = u650 * sin(v17)
                            v23 = CFrame.Angles(-v17, 0, 3.141592653589793)
                            v26 = Vector3.new(v19, v20, v21)
                            u527[i13] = v43 * (v23 + (v26 + v23.UpVector * Value_4))
                        elseif v39 ~= 3 then
                            v17 = u713 * (1 - v16)
                            v19 = Value_7
                            v20 = -u692 * cos(v17)
                            v21 = u692 * sin(v17)
                            v23 = CFrame.Angles(3.141592653589793 - v17, 0, 0)
                            v26 = Vector3.new(v19, v20, v21)
                            u527[i13] = v43 * (v23 + (v26 + v23.UpVector * Value_4))
                        else
                            v17 = -u734 + (3.141592653589793 - u713 + u734) * v16
                            v19 = Value_7
                            v20 = u699 * cos(v17)
                            v21 = u699 * sin(v17)
                            v22 = CFrame.Angles(v17, 0, 0)
                            v25 = Vector3.new(v19, v20, v21)
                            u527[i13] = v43 * (v22 + (v25 + v22.UpVector * Value_4))
                        end
                    else
                        v14 = v13 + LookVector * v15

                        if v42 ~= 0 and v41 > 0 then
                            v16 = v15 / v41
                            v14 = v14 + UpVector * (v41 * 0.2 * v16 * (1 - v16) * v42)
                        end

                        u527[i13] = v14
                    end
                end

                if not v2 then
                    u473 = false
                else
                    for i14 = 1, v7 do
                        u472[i14] = hullCFInv * u527[i14]
                    end

                    u473 = true
                    u474 = v7
                end

                TrackUtils.queueBulkMove(u1212, u527)
            end))

            return nil
        end)
    end

    return nil
end

return v1
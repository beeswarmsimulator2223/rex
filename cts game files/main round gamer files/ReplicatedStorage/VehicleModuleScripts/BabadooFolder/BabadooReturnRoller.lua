-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooReturnRoller
-- Decompile time: 121.33 ms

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
            local u1198 = 0
            local v4 = TrackUtils.findWheelRef(v, u7)

            if not v4 then
                return
            end

            local u1202 = (v4.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1205 = {}
            local u1207 = {}
            local u1209 = {}
            local u1212 = {}
            local u1216 = {}
            local u1220 = {}
            local u1228 = {}
            local u1190 = {}
            local u1224 = -u1202 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1220, u1228, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1207, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1205, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Name = "QOLOOOOPATTACH"
                        v1.Position = Vector3.new(0, -i.Size.Y / 2 - Config.TrackThickness.Value / 2, 0)

                        table.insert(u1209, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1207, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u1205, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Name = "QOLOOOOPATTACH"
                    v1.Position = Vector3.new(0, -i.Size.Y / 2 - Config.TrackThickness.Value / 2, 0)

                    table.insert(u1209, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u1207, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u1205, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Name = "QOLOOOOPATTACH"
                    v1.Position = Vector3.new(0, -i.Size.Y / 2 - Config.TrackThickness.Value / 2, 0)

                    table.insert(u1209, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u1207, i)
                end

                if i.Name == "WheelRoller" then
                    table.insert(u1190, i)
                end
            end

            table.sort(
                u1205,
                function(a1, a2) -- Line: 96; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u1205 do
                if v.Name ~= "Right" then
                    table.insert(u1216, (u1205[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1216, -(u1205[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local u693 = Instance.new("Attachment", HullNode)
            u693.Name = "testtest"

            table.insert(u1209, u693)

            table.sort(
                u1190,
                function(a1, a2) -- Line: 116; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            local FrontWheel = v.FrontWheel
            Vector3.new(HullNode.CFrame:ToObjectSpace(u1205[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)

            local Position_2 = HullNode.CFrame:ToObjectSpace(u1205[1].CFrame).Position
            local v5 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1205[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u1205[#u1205].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u1205[#u1205].CFrame)).Position.Z)
            local u478 = #u1205
            local u784 = {}

            for k3, k4 in next, u1190 do
                v2 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1205[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(k4.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(k4.CFrame)).Position.Z)
                v3 = k4.Size.Y / 2 + Value_5 / 2
                u784[k3] = v2 + Vector3.new(0, v3, 0)

                table.insert(u1209, false)
            end

            local u616 = #u1190
            local u679 = u478 + 1
            local u777 = u478 + 2
            local u868 = u478 + u616 + 1
            local u749 = u478 + u616 + 2
            local u735 = u478 + u616 + 3
            local u728 = u478 + u616 + 4
            local u840 = u478 + u616 + 4
            local u756 = Instance.new("Attachment", HullNode)

            table.insert(u1209, u756)
            table.insert(u1209, false)
            table.insert(u1209, false)

            local u665 = u1205[#u1205].Size.Y / 2 + Value_5 / 2
            local u672 = table.create(u840)
            local u686 = table.create(u840)
            local u791 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1205[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50)
            local u798 = v5 + Vector3.new(0, 0, -50)
            local u714 = nil
            local u707 = nil
            local u658 = nil
            local u742 = nil
            local u700 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u651 = u1202 - Value_5 / 2
            local u644 = (u1190[1].Size.Y + Value_5) / 2
            local v6 = u651 - u644
            local ParticleDirt = TrackEffects.ParticleDirt
            local v7 = u1209[u478]
            local v8 = u1209[u478 + 1]
            local u507, u514, u521, u528 = ParticleDirt(v7, u756, v8, u1209[1])
            local u535 = table.create(u478)

            for n = 1, u478 do
                u535[n] = (TrackEffects.ParticleDust(u1209[n]))
            end

            local u812 = TrackEffects.getDustProperties()
            local u805 = RaycastParams.new()
            u805.CollisionGroup = "2MAP"
            u805.IgnoreWater = false
            local u819 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u826 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u833 = NumberRange.new(1, 1)
            local u549 = table.create(Value_3)
            local u854 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u560 = {}
            local u574 = {}
            local u567 = {}
            local u553 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_4 = next
            local Children_3, Children_4 = v:GetChildren()

            for k5, m in _next_4, Children_3, Children_4 do
                if u7 or m.Name ~= "Wheel" then
                    table.insert(u560, m)
                    table.insert(u574, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u567, 0)

                    if not u7 and m:GetAttribute("WheelFollow") then
                        table.insert(u553, m)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u560)

            local X_4 = HullNode.CFrame:ToObjectSpace(u560[2].CFrame).Position.X
            local Value_10 = nil
            local u416 = table.create(#u553)

            if not u7 then
                local v9

                for k6, i5 in next, u553 do
                    if i5:FindFirstChild("ObjVal") then
                        Value_10 = i5.ObjVal.Value
                        break
                    end
                end

                local _next_6 = next
                local v10 = nil

                for k7, i6 in _next_6, u553, v10 do
                    v9 = i6:FindFirstChild("ObjVal")
                    u416[k7] = v9 and v9.Value or Value_10
                end
            end

            local u481 = table.create(u478)
            local u485 = table.create(u478)
            local isLocal = u50.isLocal
            local active = u50.active
            local u490 = -1
            local u491 = true
            local u494 = table.create(Value_3)
            local u495 = false
            local u496 = 0
            local u497 = nil
            u497 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 222
                -- upvalues: HullNode (upval), u15 (upval), u497 (ref), u50 (upval), active (ref), u507 (val)
                -- upvalues: u514 (val), u521 (val), u528 (val), u535 (val), u1220 (val), u490 (ref), u495 (ref)
                -- upvalues: TrackUtils (upval), u68 (upval), u491 (ref), isLocal (val), u496 (ref), u67 (upval)
                -- upvalues: u549 (val), u494 (val), u7 (upval), u553 (val), u416 (val), u560 (val), u567 (val)
                -- upvalues: v (upval), u574 (val), Value_8 (val), Value_9 (val), u9 (upval), Value (upval)
                -- upvalues: Value_2 (upval), Value_5 (upval), u1205 (val), u478 (val), FrontWheel (ref), u1190 (val)
                -- upvalues: u616 (val), u1198 (ref), a1 (upval), u1202 (val), u1207 (val), pyTh (upval), u644 (val)
                -- upvalues: revPyTh (upval), u651 (ref), u658 (ref), clamp (upval), asin (upval), u665 (val)
                -- upvalues: cos (upval), sin (upval), u672 (val), u679 (val), u686 (val), u693 (ref), u700 (ref)
                -- upvalues: u707 (ref), u714 (ref), acos (upval), u1224 (val), u728 (val), u735 (val), u742 (ref)
                -- upvalues: u749 (val), u756 (ref), u1216 (val), Config (upval), u1209 (val), u777 (val), u784 (val)
                -- upvalues: u791 (val), u798 (val), Value_6 (upval), floor (upval), max (upval), abs (upval)
                -- upvalues: u805 (val), u481 (val), u485 (val), u812 (val), u819 (val), u826 (val), u833 (val)
                -- upvalues: u840 (val), u1212 (val), Value_3 (upval), u854 (val), Value_4 (upval), u1228 (val)
                -- upvalues: u868 (val), Value_7 (upval), u31_2 (upval), u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23, v24, v25, v26, v27, v28

                if not HullNode.Parent then
                    for k5, i17 in next, u15 do
                        i17:Disconnect()
                    end

                    u497:Disconnect()

                    return
                end

                if not u50.active then
                    if active then
                        u507.Rate = 0
                        u514.Rate = 0
                        u521.Rate = 0
                        u528.Rate = 0

                        for k4, i15 in next, u535 do
                            i15.Rate = 0
                        end

                        v2 = #u1220

                        for i16 = 1, v2 do
                            v16 = u1220[i16]
                            v16.Transparency = 1
                        end

                        u490 = -1
                        active = false
                        u495 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u497:Disconnect()

                    return
                end

                v2 = TrackUtils.getFrame()

                if u68.frame ~= v2 then
                    local CFrame_2 = HullNode.CFrame
                    _, _, v25 = CFrame_2:ToOrientation()
                    u68.hullCF = CFrame_2
                    u68.hullCFInv = CFrame_2:Inverse()
                    u68.hullUp = CFrame_2.UpVector
                    u68.orientZ = v25
                    u68.angBottom = CFrame.Angles(3.141592653589793, 0, v25)
                    u68.angTop = CFrame.Angles(0, 3.141592653589793, -v25)
                    u68.angZ = CFrame.Angles(0, 0, v25)
                    u68.angNegZ = CFrame.Angles(0, 0, -v25)
                    u68.onScreen = TrackUtils.onScreen(HullNode)
                    u68.camDist = TrackUtils.camDistance(HullNode)
                    u68.frame = v2
                end

                if not u68.onScreen then
                    if u491 then
                        v6 = #u1220

                        for j = 1, v6 do
                            v25 = u1220[j]
                            v25.Transparency = 1
                        end

                        u490 = -1
                        u491 = false
                    end

                    TrackUtils.OffScreen(u507, u514, u521, u528, u535, u1220, u560)

                    u495 = false

                    return
                end

                u491 = true

                if not u50.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u507, u514, u521, u528, u535, u31_2, u37, v)

                    u495 = false

                    return
                end

                v2 = not isLocal and 1000 < u68.camDist
                v6 = #u1220

                if v2 and u495 and u496 == v6 and (u68.frame + u67) % 3 ~= 0 then
                    for k2 = 1, v6 do
                        u549[k2] = u68.hullCF * u494[k2]
                    end

                    TrackUtils.queueBulkMove(u1220, u549)

                    return
                end

                if not u7 then
                    local Name, wheelPosUpdate
                    v13 = 0
                    v16 = #u553

                    for n = 1, v16 do
                        v28 = u416[n]
                        v13 = v13
                            + v28.CFrame:vectorToObjectSpace(v28.AssemblyAngularVelocity).X
                                * v28.Size.Y
                                / 2
                    end

                    v13 = v13 / #u553

                    for k3, m in next, u560 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v3 = HullNode
                        Name = v.Name
                        v4 = u567[k3]
                        u567[k3] = (wheelPosUpdate(k3, m, v3, Name, u574, v13, a1_2, v4, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                table.clear(u549)

                local hullCF_2 = u68.hullCF
                local hullCFInv = u68.hullCFInv
                local hullUp = u68.hullUp
                local v29 = u1205[1]
                v28 = u1205[u478]
                local v30 = hullCFInv * FrontWheel.Position
                local v31 = hullCFInv * v29.Position
                v29 = hullCFInv * v28.Position
                v28 = hullCFInv * u1190[1].Position
                local v32 = hullCFInv * u1190[u616].Position
                local v33 = Vector3.new(v31.X, v30.Y, v30.Z)
                local v34 = Vector3.new(v31.X, v29.Y, v29.Z)
                local orientZ = u68.orientZ
                u1198 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1202, v31.X, u1207, u497, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u68.angBottom
                local angTop = u68.angTop
                local angZ = u68.angZ
                local angNegZ = u68.angNegZ
                local v35 = v29 - v28

                pyTh(v35.Y, v35.Z)

                v4 = pyTh(v28.Y + u644 - v29.Y, v35.Z)
                v28 = revPyTh(v4, u651)
                local v36 = (v35.Y - u644 + u651) / v28

                if v36 == v36 then
                    v8 = clamp(v36, -1, 1)
                    v5 = asin(v8)
                else
                    v5 = 0
                end

                u658 = v5
                v4 = v34 + Vector3.new(0, u665 * cos(u658), -u665 * (sin(u658)))
                u672[u679] = v4
                u686[u679] = hullCF_2 * v4
                u693.Position = v4
                v4 = v30 - v31
                v35 = v30 - v32
                v28 = u651 - u700
                v29 = pyTh(v4.Y, v4.Z)
                u707 = revPyTh(v29, v28)
                v8 = v4.Y / v29

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v7 = acos(v10)
                else
                    v7 = 0
                end

                v36 = 3.141592653589793 - v7
                v8 = v28 / v29

                if v8 == v8 then
                    v10 = clamp(v8, -1, 1)
                    v7 = acos(v10)
                else
                    v7 = 0
                end

                u714 = v36 - v7
                v4 = v31 + Vector3.new(0, u1224 * cos(u714), u1224 * (sin(u714)))
                u672[u728] = v4
                u686[u728] = hullCF_2 * v4
                v4 = Vector3.new(v31.X, v30.Y - u700 * cos(u714), v30.Z - u700 * (sin(u714)))
                u672[u735] = v4
                u686[u735] = hullCF_2 * v4
                v4 = pyTh(v32.Y + u644 - v30.Y, v35.Z)
                v32 = revPyTh(v4, u700)
                v36 = (v35.Y - u644 + u700) / v32

                if v36 == v36 then
                    v8 = clamp(v36, -1, 1)
                    v5 = asin(v8)
                else
                    v5 = 0
                end

                u742 = v5
                v4 = Vector3.new(v31.X, v30.Y + u700 * cos(u742), v30.Z + u700 * (sin(u742)))
                u672[u749] = v4
                u686[u749] = hullCF_2 * v4
                u756.Position = v4

                for i5 = 1, u478 do
                    v4 = hullCFInv * u1205[i5].Position
                        + Vector3.new(u1216[i5], -u1205[i5].Size.Y / 2 - Config.TrackThickness.Value / 2, 0)
                    u672[i5] = v4
                    u686[i5] = hullCF_2 * v4
                    u1209[i5].Position = v4
                end

                for i6 = 1, u616 do
                    v9 = u777 + i6 - 1
                    u686[v9] = hullCF_2 * u784[i6]
                end

                v35 = hullCF_2 * u791
                v32 = hullCF_2 * u798

                if Value_6 ~= 1 then
                    v1 = a1_2
                else
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v8 = -u1198
                        v7 = floor(v8)
                        u507.Rate = clamp(v7, 0, 20)
                        v8 = -u1198
                        v7 = floor(v8)
                        u514.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1198)
                        u521.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1198)
                        u528.Rate = clamp(v7, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v8 = (max(u1198, Attribute.Magnitude)) / 6
                        v7 = abs(v8)
                        v36 = floor(v7)
                        v30 = clamp(v36, 0, 6)

                        if v30 ~= 0 then
                            v28 = -hullUp
                            v1 = a1_2

                            for i7 = 1, u478 do
                                v29 = u535[i7]
                                v8 = workspace:Raycast(u686[i7], v28, u805)

                                if not v8 then
                                    v29.Rate = 0
                                else
                                    Instance_2 = v8.Instance
                                    Material = v8.Material
                                    v29.Rate = v30

                                    if Instance_2 ~= u481[i7] or Material ~= u485[i7] then
                                        u481[i7] = Instance_2
                                        u485[i7] = Material
                                        v11 = u812[Material]
                                        v29.Size = v11 and v11.Size or u819
                                        v29.Transparency = v11 and v11.Transparency or u826
                                        v29.Lifetime = v11 and v11.Lifetime or u833
                                        v29.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u478 do
                                v8 = u535[i8]
                                v8.Rate = 0
                            end

                            v1 = a1_2
                        end
                    elseif (u68.frame + u67) % 3 ~= 0 then
                        v1 = a1_2
                    else
                        v8 = -u1198
                        v7 = floor(v8)
                        u507.Rate = clamp(v7, 0, 20)
                        v8 = -u1198
                        v7 = floor(v8)
                        u514.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1198)
                        u521.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1198)
                        u528.Rate = clamp(v7, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v8 = (max(u1198, Attribute.Magnitude)) / 6
                        v7 = abs(v8)
                        v36 = floor(v7)
                        v30 = clamp(v36, 0, 6)

                        if v30 ~= 0 then
                            v28 = -hullUp
                            v1 = a1_2

                            for i9 = 1, u478 do
                                v29 = u535[i9]
                                v8 = workspace:Raycast(u686[i9], v28, u805)

                                if not v8 then
                                    v29.Rate = 0
                                else
                                    Instance_2 = v8.Instance
                                    Material = v8.Material
                                    v29.Rate = v30

                                    if Instance_2 ~= u481[i9] or Material ~= u485[i9] then
                                        u481[i9] = Instance_2
                                        u485[i9] = Material
                                        v11 = u812[Material]
                                        v29.Size = v11 and v11.Size or u819
                                        v29.Transparency = v11 and v11.Transparency or u826
                                        v29.Lifetime = v11 and v11.Lifetime or u833
                                        v29.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u478 do
                                v8 = u535[i10]
                                v8.Rate = 0
                            end

                            v1 = a1_2
                        end
                    end
                end

                v25 = 0

                for i11 = 1, u840 do
                    if i11 <= u478 then
                        v9 = u686[i11]
                        v12 = i11 - 1
                        v25 = v25 + (v9 - u686[clamp(v12, 1, u840)]).Magnitude
                    elseif i11 == u478 + 1 then
                        v25 = v25 + (u665 * 3.141592653589793 + u658)
                    elseif not (u478 + 2 <= i11) then
                        if i11 == u478 + u616 + 3 then
                            v25 = v25 + u700 * (u742 + 3.141592653589793 - u714)
                        elseif i11 == u478 + u616 + 4 then
                            v25 = v25 + u707
                        end
                    elseif i11 <= u478 + u616 + 2 then
                        v25 = v25 + (u686[i11] - u686[i11 - 1]).Magnitude
                    elseif i11 == u478 + u616 + 3 then
                        v25 = v25 + u700 * (u742 + 3.141592653589793 - u714)
                    elseif i11 == u478 + u616 + 4 then
                        v25 = v25 + u707
                    end

                    u1212[i11] = v25
                end

                v25 = v25 + u651 * u714
                u1212[u478 + u616 + 5] = v25
                v25 = u1212[#u1212]
                v5 = v25 / Value_3
                local leftBroken = if v.Name ~= "Left" then u50.rightBroken else u50.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v8 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v8 ~= u490 then
                    for i12 = 1, v6 do
                        u1220[i12].Transparency = v8
                    end

                    u490 = v8
                end

                v8 = angBottom * u854
                v7 = angTop * u854
                v10 = u1198 / 2 + 0.5
                v36 = clamp(v10, 0, 1)
                local v37 = 1 - v36
                v11 = abs(u1198) / 2
                v37 = -(1 - clamp(v11, 0, 1))
                v3 = hullCF_2 * v34
                v34 = hullCF_2 * v33
                v33 = hullCF_2 * v31

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 447; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                v13 = (u1228[1] - v1 * u1198) % v25
                u1228[1] = v13
                v9 = 1
                v10 = #u1212 - 1
                v11 = (-1 / 0)
                local v38 = -1
                v12 = 0
                local v39 = 0
                local v40 = 0
                local v41 = nil
                local LookVector = nil
                local UpVector = nil
                local v42 = 0
                local v43 = nil

                for i13 = 1, v6 do
                    v14 = if i13 ~= 1 then (v13 + v5 * (i13 - 1)) % v25 else v13
                    u1228[i13] = v14

                    if v14 < v11 then
                        v9 = 1
                    end

                    v11 = v14

                    while v9 < v10 do
                        if not (u1212[v9 + 1] <= v14) then
                            break
                        end

                        v9 = v9 + 1
                    end

                    v15 = 1

                    if v9 <= v10 and u1212[v9] <= v14 then
                        v15 = v9
                    end

                    if v15 ~= v38 then
                        v38 = v15
                        v17 = v15 + 1

                        if u840 < v17 then
                            v17 = 1
                        end

                        v39 = u1212[v15]
                        v40 = u1212[v15 + 1] - v39

                        if v15 == u478 then
                            v12 = 2
                            v43 = CFrame.new(v3, v32) * angZ
                        elseif v15 == u749 then
                            v12 = 3
                            v43 = CFrame.new(v34, v35) * angNegZ
                        elseif v15 ~= u728 then
                            v18 = false

                            if u679 <= v15 then
                                v18 = v15 <= u868
                            end

                            v12 = if not v18 then 0 else 1
                            v19 = CFrame.new(u686[v15], u686[v17])
                            LookVector = v19.LookVector
                            v41 = v19 * (if not v18 then v8 else v7)
                            UpVector = v41.UpVector
                            v42 = if not v18 then if v15 ~= u735 then 0 else v36 else v37
                        else
                            v12 = 4
                            v43 = CFrame.new(v33, v35) * angNegZ
                        end
                    end

                    v15 = v14 - v39

                    if not (v12 <= 1) then
                        v17 = if not (v40 > 0) then 0 else v15 / v40

                        if v12 == 2 then
                            v18 = (3.141592653589793 + u658) * v17
                            v20 = -Value_7
                            v21 = -u665 * cos(v18)
                            v22 = u665 * sin(v18)
                            v24 = CFrame.Angles(-v18, 0, 3.141592653589793)
                            v27 = Vector3.new(v20, v21, v22)
                            u549[i13] = v43 * (v24 + (v27 + v24.UpVector * Value_4))
                        elseif v12 ~= 3 then
                            v18 = u714 * (1 - v17)
                            v20 = Value_7
                            v21 = -u651 * cos(v18)
                            v22 = u651 * sin(v18)
                            v24 = CFrame.Angles(3.141592653589793 - v18, 0, 0)
                            v27 = Vector3.new(v20, v21, v22)
                            u549[i13] = v43 * (v24 + (v27 + v24.UpVector * Value_4))
                        else
                            v18 = -u742 + (3.141592653589793 - u714 + u742) * v17
                            v20 = Value_7
                            v21 = u700 * cos(v18)
                            v22 = u700 * sin(v18)
                            v23 = CFrame.Angles(v18, 0, 0)
                            v26 = Vector3.new(v20, v21, v22)
                            u549[i13] = v43 * (v23 + (v26 + v23.UpVector * Value_4))
                        end
                    else
                        v14 = v41 + LookVector * v15

                        if v42 ~= 0 and v40 > 0 then
                            v17 = v15 / v40
                            v14 = v14 + UpVector * (v40 * 0.2 * v17 * (1 - v17) * v42)
                        end

                        u549[i13] = v14
                    end
                end

                if not v2 then
                    u495 = false
                else
                    for i14 = 1, v6 do
                        u494[i14] = hullCFInv * u549[i14]
                    end

                    u495 = true
                    u496 = v6
                end

                TrackUtils.queueBulkMove(u1220, u549)
            end))

            return nil
        end)
    end

    return nil
end

return v1
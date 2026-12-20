-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooFRRoller
-- Decompile time: 104.87 ms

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
    -- upvalues: TrackUtils (val), u31 (ref), TrackEffects (val), pyTh (val), revPyTh (val), clamp (val), acos (val)
    -- upvalues: cos (val), sin (val), asin (val), floor (val), max (val), abs (val)
    local u7 = workspace:GetAttribute("UseQhassisV5") == true
    local u9 = RaycastParams.new()
    u9.ExcludeInstances = {a1}
    u9.IgnoreWater = true
    u9.RespectCanCollide = true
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
            -- upvalues: clamp (upval), acos (upval), cos (upval), sin (upval), asin (upval), Value_6 (ref)
            -- upvalues: floor (upval), max (upval), abs (upval), u31_2 (val), u37 (val)
            local Position_5, v1, v2, v3
            local u1224 = 0
            local u1228 = nil
            local u1232 = nil
            local v4 = TrackUtils.findWheelRef(v, u7)

            if not v4 then
                return
            end

            local u1236 = (v4.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1241 = {}
            local u1243 = {}
            local u1245 = {}
            local u1248 = {}
            local u1252 = {}
            local u1256 = {}
            local u1260 = {}
            local u1216 = {}
            local u1239 = -u1236 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1256, u1260, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not i:GetAttribute("WHAT") then
                    if not u7 or not i:IsA("BasePart") then
                        if u7 then
                            if i.Name == "Wheel" and not u7 then
                                table.insert(u1243, i)
                            end
                        elseif i:GetAttribute("WheelFollow") then
                            table.insert(u1241, i)

                            v1 = Instance.new("Attachment", HullNode)
                            v1.Position = Vector3.new(0, u1239, 0)

                            table.insert(u1245, v1)
                        elseif i.Name == "Wheel" and not u7 then
                            table.insert(u1243, i)
                        end
                    elseif i.Name == "Wheel" then
                        table.insert(u1241, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u1239, 0)

                        table.insert(u1245, v1)
                    elseif u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1243, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1241, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u1239, 0)

                        table.insert(u1245, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1243, i)
                    end

                    if i.Name == "WheelRoller" then
                        table.insert(u1216, i)
                    end
                end
            end

            table.sort(
                u1241,
                function(a1, a2) -- Line: 95; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u1241 do
                if v.Name ~= "Right" then
                    table.insert(u1252, (u1241[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1252, -(u1241[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u1216,
                function(a1, a2) -- Line: 111; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k3, k4 in _next_3, Children_3, Children_4 do
                if not k4:GetAttribute("WHAT") then
                    if k4.Name == "RearWheel" then
                        u1228 = k4
                    elseif k4.Name == "FrontWheel" then
                        u1232 = k4
                    end
                end
            end

            local u454 = #u1241
            local u560 = #u1216
            local u662 = u454 + 1
            local u683 = u454 + 2
            local u704 = u454 + 3
            local u767 = u454 + u560 + 4
            local u753 = u454 + u560 + 5
            local u746 = u454 + u560 + 6
            local u872 = u454 + u560 + 6
            local u655 = table.create(u872)
            local u669 = table.create(u872)
            local u711 = Instance.new("Attachment", HullNode)
            u711.Name = "testtest"
            local u774 = Instance.new("Attachment", HullNode)
            u774.Name = "lastAttach"
            local Position = HullNode.CFrame:ToObjectSpace(u1241[1].CFrame).Position
            local Position_2 = HullNode.CFrame:ToObjectSpace(u1228.CFrame).Position
            local Position_3 = HullNode.CFrame:ToObjectSpace(u1232.CFrame).Position
            local Position_4 = HullNode.CFrame:ToObjectSpace(u1241[u454].CFrame).Position
            local u795 = table.create(u560)

            for n = 1, u560 do
                Position_5 = HullNode.CFrame:ToObjectSpace(u1216[n].CFrame).Position
                v2 = Vector3.new(Position.X, Position_5.Y, Position_5.Z)
                v3 = u1216[n].Size.Y / 2 + Value_5 / 2
                u795[n] = v2 + Vector3.new(0, v3, 0)
            end

            local u802 = Vector3.new(Position.X, Position_2.Y, Position_2.Z - 50)
            local u809 = Vector3.new(Position.X, Position_3.Y, Position_3.Z + 50)
            local u641 = nil
            local u739 = nil
            local u627 = nil
            local u732 = nil
            local u697 = nil
            local u760 = nil
            local u725 = (u1232.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u718 = u1236 - Value_5 / 2
            local u676 = (u1228.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u690 = (u1216[1].Size.Y + Value_5) / 2
            local u634 = u718 - u676
            local u483, u490, u497, u504 = TrackEffects.ParticleDirt(u1245[u454], u774, u711, u1245[1])
            local u511 = table.create(u454)

            for m = 1, u454 do
                u511[m] = (TrackEffects.ParticleDust(u1245[m]))
            end

            local u823 = TrackEffects.getDustProperties()
            local u816 = RaycastParams.new()
            u816.CollisionGroup = "2MAP"
            u816.IgnoreWater = false
            local u830 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u837 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u844 = NumberRange.new(1, 1)
            local u525 = table.create(Value_3)
            local u858 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u592 = {}
            local u606 = {}
            local u599 = {}
            local u585 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_4 = next
            local Children_5, Children_6 = v:GetChildren()

            for k5, i5 in _next_4, Children_5, Children_6 do
                if u7 or i5.Name ~= "Wheel" then
                    if not i5:GetAttribute("WHAT") then
                        table.insert(u592, i5)
                        table.insert(u606, (HullNode.CFrame:ToObjectSpace(i5.CFrame)))
                        table.insert(u599, 0)

                        if not u7 and i5:GetAttribute("WheelFollow") then
                            table.insert(u585, i5)
                        end
                    end
                elseif i5:GetAttribute("WheelFollow") and not i5:GetAttribute("WHAT") then
                    table.insert(u592, i5)
                    table.insert(u606, (HullNode.CFrame:ToObjectSpace(i5.CFrame)))
                    table.insert(u599, 0)

                    if not u7 and i5:GetAttribute("WheelFollow") then
                        table.insert(u585, i5)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u592)

            local X_4 = HullNode.CFrame:ToObjectSpace(u592[2].CFrame).Position.X
            local Value_10 = nil
            local u392 = table.create(#u585)

            if not u7 then
                local v5

                for k6, i6 in next, u585 do
                    if i6:FindFirstChild("ObjVal") then
                        Value_10 = i6.ObjVal.Value
                        break
                    end
                end

                local _next_6 = next
                local v6 = nil

                for k7, i7 in _next_6, u585, v6 do
                    v5 = i7:FindFirstChild("ObjVal")
                    u392[k7] = v5 and v5.Value or Value_10
                end
            end

            local u457 = table.create(u454)
            local u461 = table.create(u454)
            local isLocal = u50.isLocal
            local active = u50.active
            local u466 = -1
            local u467 = true
            local u470 = table.create(Value_3)
            local u471 = false
            local u472 = 0
            local u473 = nil
            u473 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 224
                -- upvalues: HullNode (upval), u15 (upval), u473 (ref), u50 (upval), active (ref), u483 (val)
                -- upvalues: u490 (val), u497 (val), u504 (val), u511 (val), u1256 (val), u466 (ref), u471 (ref)
                -- upvalues: TrackUtils (upval), u68 (upval), u467 (ref), isLocal (val), u472 (ref), u67 (upval)
                -- upvalues: u525 (val), u470 (val), u1241 (val), u454 (val), u1228 (ref), u1232 (ref), u1216 (val)
                -- upvalues: u560 (val), u1224 (ref), u7 (upval), v (upval), a1 (upval), u1236 (val), u1243 (val)
                -- upvalues: u585 (val), u392 (val), u592 (val), u599 (val), u606 (val), Value_8 (val), Value_9 (val)
                -- upvalues: u9 (upval), Value (upval), Value_2 (upval), Value_5 (upval), pyTh (upval), u627 (ref)
                -- upvalues: revPyTh (upval), u634 (ref), u641 (ref), clamp (upval), acos (upval), u1239 (val)
                -- upvalues: cos (upval), sin (upval), u655 (val), u662 (val), u669 (val), u676 (ref), u683 (val)
                -- upvalues: u690 (val), u697 (ref), asin (upval), u704 (val), u711 (ref), u718 (ref), u725 (ref)
                -- upvalues: u732 (ref), u739 (ref), u746 (val), u753 (val), u760 (ref), u767 (val), u774 (ref)
                -- upvalues: u1252 (val), u1245 (val), u795 (val), u802 (val), u809 (val), Value_6 (upval)
                -- upvalues: floor (upval), max (upval), abs (upval), u816 (val), u457 (val), u461 (val), u823 (val)
                -- upvalues: u830 (val), u837 (val), u844 (val), u1248 (val), Value_3 (upval), u858 (val)
                -- upvalues: Value_4 (upval), u1260 (val), u872 (val), Value_7 (upval), u31_2 (upval), u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23

                if not HullNode.Parent then
                    for k5, i18 in next, u15 do
                        i18:Disconnect()
                    end

                    u473:Disconnect()

                    return
                end

                if not u50.active then
                    if active then
                        local v24
                        u483.Rate = 0
                        u490.Rate = 0
                        u497.Rate = 0
                        u504.Rate = 0

                        for k4, i16 in next, u511 do
                            i16.Rate = 0
                        end

                        v2 = #u1256

                        for i17 = 1, v2 do
                            v24 = u1256[i17]
                            v24.Transparency = 1
                        end

                        u466 = -1
                        active = false
                        u471 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u473:Disconnect()

                    return
                end

                v2 = TrackUtils.getFrame()

                if u68.frame ~= v2 then
                    local CFrame_2 = HullNode.CFrame
                    _, _, v18 = CFrame_2:ToOrientation()
                    u68.hullCF = CFrame_2
                    u68.hullCFInv = CFrame_2:Inverse()
                    u68.hullUp = CFrame_2.UpVector
                    u68.orientZ = v18
                    u68.angBottom = CFrame.Angles(3.141592653589793, 0, v18)
                    u68.angRoller = CFrame.Angles(0, 3.141592653589793, -v18)
                    u68.angZ = CFrame.Angles(0, 0, v18)
                    u68.angNegZ = CFrame.Angles(0, 0, -v18)
                    u68.onScreen = TrackUtils.onScreen(HullNode)
                    u68.camDist = TrackUtils.camDistance(HullNode)
                    u68.frame = v2
                end

                if not u68.onScreen then
                    if u467 then
                        v4 = #u1256

                        for j = 1, v4 do
                            v18 = u1256[j]
                            v18.Transparency = 1
                        end

                        u466 = -1
                        u467 = false
                    end

                    TrackUtils.OffScreen(u483, u490, u497, u504, u511, u1256, u592)

                    u471 = false

                    return
                end

                u467 = true

                if not u50.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u483, u490, u497, u504, u511, u31_2, u37, v)

                    u471 = false

                    return
                end

                v2 = not isLocal and 1000 < u68.camDist
                v4 = #u1256

                if v2 and u471 and u472 == v4 and (u68.frame + u67) % 3 ~= 0 then
                    for k2 = 1, v4 do
                        u525[k2] = u68.hullCF * u470[k2]
                    end

                    TrackUtils.queueBulkMove(u1256, u525)

                    return
                end

                table.clear(u525)

                local hullCF_2 = u68.hullCF
                local hullCFInv = u68.hullCFInv
                local hullUp = u68.hullUp
                local v25 = u1241[1]
                local v26 = u1241[u454]
                local v27 = hullCFInv * u1228.Position
                local v28 = hullCFInv * u1232.Position
                local v29 = hullCFInv * v25.Position
                v25 = hullCFInv * v26.Position
                v26 = hullCFInv * u1216[1].Position
                local v30 = hullCFInv * u1216[u560].Position
                local v31 = Vector3.new(v29.X, v28.Y, v28.Z)
                local v32 = Vector3.new(v29.X, v27.Y, v27.Z)
                local v33 = Vector3.new(v29.X, v25.Y, v25.Z)
                local orientZ = u68.orientZ
                u1224 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1236, v29.X, u1243, u473, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u68.angBottom
                local angRoller = u68.angRoller
                local angZ = u68.angZ
                local angNegZ = u68.angNegZ

                if not u7 then
                    local Name, v34, wheelPosUpdate
                    v3 = 0
                    v5 = #u585

                    for n = 1, v5 do
                        v7 = u392[n]
                        v3 = v3
                            + v7.CFrame:vectorToObjectSpace(v7.AssemblyAngularVelocity).X
                                * v7.Size.Y
                                / 2
                    end

                    v3 = v3 / #u585

                    for k3, m in next, u592 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v10 = HullNode
                        Name = v.Name
                        v34 = u599[k3]
                        u599[k3] = (wheelPosUpdate(k3, m, v10, Name, u606, v3, a1_2, v34, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                v3 = v27 - v25
                v25 = v27 - v26
                v5 = pyTh(v3.Y, v3.Z)
                u627 = revPyTh(v5, u634)
                local v35 = v3.Y / v5

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                local v36 = 3.141592653589793 - v7
                v35 = u634 / v5

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                u641 = v36 - v7
                v5 = v33 + Vector3.new(0, u1239 * cos(u641), -u1239 * (sin(u641)))
                u655[u662] = v5
                u669[u662] = hullCF_2 * v5
                v5 = Vector3.new(v29.X, v27.Y - u676 * cos(u641), v27.Z + u676 * (sin(u641)))
                u655[u683] = v5
                u669[u683] = hullCF_2 * v5
                v5 = pyTh(v26.Y + u690 - v27.Y, v25.Z)
                v3 = revPyTh(v5, u676)
                v36 = (v25.Y - u690 + u676) / v3

                if v36 == v36 then
                    v35 = clamp(v36, -1, 1)
                    v6 = asin(v35)
                else
                    v6 = 0
                end

                u697 = v6
                v5 = Vector3.new(v29.X, v27.Y + u676 * cos(u697), v27.Z - u676 * (sin(u697)))
                u655[u704] = v5
                u669[u704] = hullCF_2 * v5
                u711.Position = v5
                v5 = v28 - v29
                v3 = v28 - v30
                v27 = u718 - u725
                v26 = pyTh(v5.Y, v5.Z)
                u732 = revPyTh(v26, v27)
                v35 = v5.Y / v26

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                v36 = 3.141592653589793 - v7
                v35 = v27 / v26

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                u739 = v36 - v7
                v5 = v29 + Vector3.new(0, u1239 * cos(u739), u1239 * (sin(u739)))
                u655[u746] = v5
                u669[u746] = hullCF_2 * v5
                v5 = Vector3.new(v29.X, v28.Y - u725 * cos(u739), v28.Z - u725 * (sin(u739)))
                u655[u753] = v5
                u669[u753] = hullCF_2 * v5
                v5 = pyTh(v30.Y + u690 - v28.Y, v3.Z)
                v30 = revPyTh(v5, u725)
                v36 = (v3.Y - u690 + u725) / v30

                if v36 == v36 then
                    v35 = clamp(v36, -1, 1)
                    v6 = asin(v35)
                else
                    v6 = 0
                end

                u760 = v6
                v5 = Vector3.new(v29.X, v28.Y + u725 * cos(u760), v28.Z + u725 * (sin(u760)))
                u655[u767] = v5
                u669[u767] = hullCF_2 * v5
                u774.Position = v5

                for i5 = 1, u454 do
                    v5 = hullCFInv * u1241[i5].Position
                        + Vector3.new(u1252[i5], u1239, 0)
                    u655[i5] = v5
                    u669[i5] = hullCF_2 * v5
                    u1245[i5].Position = v5
                end

                for i6 = 1, u560 do
                    v8 = u454 + 3 + i6
                    u669[v8] = hullCF_2 * u795[i6]
                end

                v3 = hullCF_2 * u802
                v30 = hullCF_2 * u809

                if Value_6 ~= 1 then
                    v1 = a1_2
                else
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v35 = -u1224
                        v7 = floor(v35)
                        u483.Rate = clamp(v7, 0, 20)
                        v35 = -u1224
                        v7 = floor(v35)
                        u490.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1224)
                        u497.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1224)
                        u504.Rate = clamp(v7, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v35 = (max(u1224, Attribute.Magnitude)) / 6
                        v7 = abs(v35)
                        v36 = floor(v7)
                        v28 = clamp(v36, 0, 6)

                        if v28 ~= 0 then
                            v27 = -hullUp
                            v1 = a1_2

                            for i7 = 1, u454 do
                                v26 = u511[i7]
                                v25 = workspace:Raycast(u669[i7], v27, u816)

                                if not v25 then
                                    v26.Rate = 0
                                else
                                    Instance_2 = v25.Instance
                                    Material = v25.Material
                                    v26.Rate = v28

                                    if Instance_2 ~= u457[i7] or Material ~= u461[i7] then
                                        u457[i7] = Instance_2
                                        u461[i7] = Material
                                        v9 = u823[Material]
                                        v26.Size = v9 and v9.Size or u830
                                        v26.Transparency = v9 and v9.Transparency or u837
                                        v26.Lifetime = v9 and v9.Lifetime or u844
                                        v26.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u454 do
                                v35 = u511[i8]
                                v35.Rate = 0
                            end

                            v1 = a1_2
                        end
                    elseif (u68.frame + u67) % 3 ~= 0 then
                        v1 = a1_2
                    else
                        v35 = -u1224
                        v7 = floor(v35)
                        u483.Rate = clamp(v7, 0, 20)
                        v35 = -u1224
                        v7 = floor(v35)
                        u490.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1224)
                        u497.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1224)
                        u504.Rate = clamp(v7, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v35 = (max(u1224, Attribute.Magnitude)) / 6
                        v7 = abs(v35)
                        v36 = floor(v7)
                        v28 = clamp(v36, 0, 6)

                        if v28 ~= 0 then
                            v27 = -hullUp
                            v1 = a1_2

                            for i9 = 1, u454 do
                                v26 = u511[i9]
                                v25 = workspace:Raycast(u669[i9], v27, u816)

                                if not v25 then
                                    v26.Rate = 0
                                else
                                    Instance_2 = v25.Instance
                                    Material = v25.Material
                                    v26.Rate = v28

                                    if Instance_2 ~= u457[i9] or Material ~= u461[i9] then
                                        u457[i9] = Instance_2
                                        u461[i9] = Material
                                        v9 = u823[Material]
                                        v26.Size = v9 and v9.Size or u830
                                        v26.Transparency = v9 and v9.Transparency or u837
                                        v26.Lifetime = v9 and v9.Lifetime or u844
                                        v26.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u454 do
                                v35 = u511[i10]
                                v35.Rate = 0
                            end

                            v1 = a1_2
                        end
                    end
                end

                v18 = 0

                for i11 = 1, u454 do
                    v35 = if i11 ~= 1 then i11 - 1 else 1
                    v18 = v18 + (u669[i11] - u669[v35]).Magnitude
                    u1248[i11] = v18
                end

                v18 = v18 + u718 * u641
                u1248[u662] = v18
                v18 = v18 + u627
                u1248[u683] = v18
                v18 = v18 + u676 * (u697 + 3.141592653589793 - u641)
                u1248[u704] = v18
                v7 = u454 + 4
                v6 = u454 + u560 + 4

                for i12 = v7, v6 do
                    v18 = v18 + (u669[i12] - u669[i12 - 1]).Magnitude
                    u1248[i12] = v18
                end

                v18 = v18 + u725 * (u760 + 3.141592653589793 - u739)
                u1248[u753] = v18
                v18 = v18 + u732
                u1248[u746] = v18
                v18 = v18 + u718 * u739
                u1248[u454 + u560 + 7] = v18
                v18 = u1248[#u1248]
                v6 = v18 / Value_3
                local leftBroken = if v.Name ~= "Left" then u50.rightBroken else u50.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v35 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v35 ~= u466 then
                    for i13 = 1, v4 do
                        u1256[i13].Transparency = v35
                    end

                    u466 = v35
                end

                v35 = angBottom * u858
                v7 = angRoller * u858
                v9 = u1224 / 2 + 0.5
                v36 = clamp(v9, 0, 1)
                local v37 = 1 - v36
                local v38 = abs(u1224) / 2
                local v39 = -(1 - clamp(v38, 0, 1))
                v8 = hullCF_2 * v33
                v33 = hullCF_2 * v32
                v32 = hullCF_2 * v31
                v31 = hullCF_2 * v29

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 468; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v40 = (u1260[1] - v1 * u1224) % v18
                u1260[1] = v40
                v9 = 1
                v38 = #u1248 - 1
                local v41 = (-1 / 0)
                v10 = -1
                local v42 = 0
                local v43 = 0
                local v44 = 0
                local v45 = nil
                local LookVector = nil
                local UpVector = nil
                local v46 = 0
                local v47 = nil

                for i14 = 1, v4 do
                    v11 = if i14 ~= 1 then (v40 + v6 * (i14 - 1)) % v18 else v40
                    u1260[i14] = v11

                    if v11 < v41 then
                        v9 = 1
                    end

                    v41 = v11

                    while v9 < v38 do
                        if not (u1248[v9 + 1] <= v11) then
                            break
                        end

                        v9 = v9 + 1
                    end

                    v12 = 1

                    if v9 <= v38 and u1248[v9] <= v11 then
                        v12 = v9
                    end

                    if v12 ~= v10 then
                        v10 = v12
                        v13 = v12 + 1

                        if u872 < v13 then
                            v13 = 1
                        end

                        v43 = u1248[v12]
                        v44 = u1248[v12 + 1] - v43

                        if v12 == u454 then
                            v42 = 2
                            v47 = CFrame.new(v8, v3) * angZ
                        elseif v12 == u683 then
                            v42 = 3
                            v47 = CFrame.new(v33, v3) * angZ
                        elseif v12 == u767 then
                            v42 = 4
                            v47 = CFrame.new(v32, v30) * angNegZ
                        elseif v12 ~= u746 then
                            v14 = false

                            if u704 <= v12 then
                                v14 = v12 < u767
                            end

                            v42 = if not v14 then 0 else 1
                            v15 = CFrame.new(u669[v12], u669[v13])
                            LookVector = v15.LookVector
                            v45 = v15 * (if not v14 then v35 else v7)
                            UpVector = v45.UpVector
                            v46 = if not v14 then
                                if v12 ~= u662 then if v12 ~= u753 then 0 else v36 else v37
                            else
                                v39
                        else
                            v42 = 5
                            v47 = CFrame.new(v31, v30) * angNegZ
                        end
                    end

                    v12 = v11 - v43

                    if not (v42 <= 1) then
                        v13 = if not (v44 > 0) then 0 else v12 / v44

                        if v42 == 2 then
                            v14 = u641 * v13
                            v16 = -Value_7
                            v17 = -u718 * cos(v14)
                            v19 = u718 * sin(v14)
                            v21 = CFrame.Angles(-v14, 0, 3.141592653589793)
                            v23 = Vector3.new(v16, v17, v19)
                            u525[i14] = v47 * (v21 + (v23 + v21.UpVector * Value_4))
                        elseif v42 == 3 then
                            v14 = u641 + (3.141592653589793 - u641 + u697) * v13
                            v16 = -Value_7
                            v17 = -u676 * cos(v14)
                            v19 = u676 * sin(v14)
                            v21 = CFrame.Angles(-v14, 0, 3.141592653589793)
                            v23 = Vector3.new(v16, v17, v19)
                            u525[i14] = v47 * (v21 + (v23 + v21.UpVector * Value_4))
                        elseif v42 ~= 4 then
                            v14 = u739 * (1 - v13)
                            v16 = Value_7
                            v17 = -u718 * cos(v14)
                            v19 = u718 * sin(v14)
                            v21 = CFrame.Angles(3.141592653589793 - v14, 0, 0)
                            v23 = Vector3.new(v16, v17, v19)
                            u525[i14] = v47 * (v21 + (v23 + v21.UpVector * Value_4))
                        else
                            v14 = -u760 + (3.141592653589793 - u739 + u760) * v13
                            v16 = Value_7
                            v17 = u725 * cos(v14)
                            v19 = u725 * sin(v14)
                            v20 = CFrame.Angles(v14, 0, 0)
                            v22 = Vector3.new(v16, v17, v19)
                            u525[i14] = v47 * (v20 + (v22 + v20.UpVector * Value_4))
                        end
                    else
                        v11 = v45 + LookVector * v12

                        if v46 ~= 0 and v44 > 0 then
                            v13 = v12 / v44
                            v11 = v11 + UpVector * (v44 * 0.2 * v13 * (1 - v13) * v46)
                        end

                        u525[i14] = v11
                    end
                end

                if not v2 then
                    u471 = false
                else
                    for i15 = 1, v4 do
                        u470[i15] = hullCFInv * u525[i15]
                    end

                    u471 = true
                    u472 = v4
                end

                TrackUtils.queueBulkMove(u1256, u525)
            end))
        end)
    end
end

return v1
-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooFRRollerTEST2
-- Decompile time: 179.44 ms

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
    u9.RespectCanCollide = true
    u9.IgnoreWater = true
    local u15 = {}
    local HullNode = a1.HullNode
    local Config = a1.Hull[a1.HullStr.Value].Config
    local Value = Config.SpringLength.Value
    local Value_2 = Config.SpringLengthOffset.Value
    local u31_2 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u37 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks2.Value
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
            local u1191 = 0
            local u1195 = nil
            local u1199 = nil
            local v4 = TrackUtils.findWheelRef(v, u7)

            if not v4 then
                return
            end

            local u1203 = (v4.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1208 = {}
            local u1210 = {}
            local u1212 = {}
            local u1215 = {}
            local u1219 = {}
            local u1223 = {}
            local u1227 = {}
            local u1183 = {}
            local u1206 = -u1203 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1223, u1227, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if i:GetAttribute("WHAT") then
                    if not u7 or not i:IsA("BasePart") then
                        if u7 then
                            if i.Name == "Wheel" and not u7 then
                                table.insert(u1210, i)
                            end
                        elseif i:GetAttribute("WheelFollow") then
                            table.insert(u1208, i)

                            v1 = Instance.new("Attachment", HullNode)
                            v1.Position = Vector3.new(0, u1206, 0)

                            table.insert(u1212, v1)
                        elseif i.Name == "Wheel" and not u7 then
                            table.insert(u1210, i)
                        end
                    elseif i.Name == "Wheel" then
                        table.insert(u1208, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u1206, 0)

                        table.insert(u1212, v1)
                    elseif u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1210, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1208, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u1206, 0)

                        table.insert(u1212, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1210, i)
                    end

                    if i.Name == "WheelRoller" then
                        table.insert(u1183, i)
                    end
                end
            end

            table.sort(
                u1208,
                function(a1, a2) -- Line: 95; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u1208 do
                if v.Name ~= "Right" then
                    table.insert(u1219, (u1208[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1219, -(u1208[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u1183,
                function(a1, a2) -- Line: 111; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k3, k4 in _next_3, Children_3, Children_4 do
                if k4:GetAttribute("WHAT") then
                    if k4.Name == "RearWheel" then
                        u1195 = k4
                    elseif k4.Name == "FrontWheel" then
                        u1199 = k4
                    end
                end
            end

            local u441 = #u1208
            local u547 = #u1183
            local u635 = u441 + 1
            local u656 = u441 + 2
            local u677 = u441 + 3
            local u740 = u441 + u547 + 4
            local u726 = u441 + u547 + 5
            local u719 = u441 + u547 + 6
            local u845 = u441 + u547 + 6
            local u628 = table.create(u845)
            local u642 = table.create(u845)
            local u684 = Instance.new("Attachment", HullNode)
            u684.Name = "testtest"
            local u747 = Instance.new("Attachment", HullNode)
            u747.Name = "lastAttach"
            local Position = HullNode.CFrame:ToObjectSpace(u1208[1].CFrame).Position
            local Position_2 = HullNode.CFrame:ToObjectSpace(u1195.CFrame).Position
            local Position_3 = HullNode.CFrame:ToObjectSpace(u1199.CFrame).Position
            local Position_4 = HullNode.CFrame:ToObjectSpace(u1208[u441].CFrame).Position
            local u768 = table.create(u547)

            for n = 1, u547 do
                Position_5 = HullNode.CFrame:ToObjectSpace(u1183[n].CFrame).Position
                v2 = Vector3.new(Position.X, Position_5.Y, Position_5.Z)
                v3 = u1183[n].Size.Y / 2 + Value_5 / 2
                u768[n] = v2 + Vector3.new(0, v3, 0)
            end

            local u775 = Vector3.new(Position.X, Position_2.Y, Position_2.Z - 50)
            local u782 = Vector3.new(Position.X, Position_3.Y, Position_3.Z + 50)
            local u614 = nil
            local u712 = nil
            local u600 = nil
            local u705 = nil
            local u670 = nil
            local u733 = nil
            local u698 = (u1199.Size.Y + Value_5) / 2 - 0.14
            local u691 = u1203 - Value_5 / 2
            local u649 = (u1195.Size.Y + Value_5) / 2
            local u663 = (u1183[1].Size.Y + Value_5) / 2
            local u607 = u691 - u649
            local u470, u477, u484, u491 = TrackEffects.ParticleDirt(u1212[u441], u747, u684, u1212[1])
            local u498 = table.create(u441)

            for m = 1, u441 do
                u498[m] = (TrackEffects.ParticleDust(u1212[m]))
            end

            local u796 = TrackEffects.getDustProperties()
            local u789 = RaycastParams.new()
            u789.CollisionGroup = "2MAP"
            u789.IgnoreWater = false
            local u803 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u810 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u817 = NumberRange.new(1, 1)
            local u512 = table.create(Value_3)
            local u831 = CFrame.new(Value_7, Value_4, 0)
            local u579 = {}
            local u593 = {}
            local u586 = {}
            local u572 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_4 = next
            local Children_5, Children_6 = v:GetChildren()

            for k5, i5 in _next_4, Children_5, Children_6 do
                if u7 then
                    if i5:GetAttribute("WHAT") then
                        table.insert(u579, i5)
                        table.insert(u593, (HullNode.CFrame:ToObjectSpace(i5.CFrame)))
                        table.insert(u586, 0)

                        if not u7 and i5:GetAttribute("WheelFollow") then
                            table.insert(u572, i5)
                        end
                    end
                elseif i5.Name ~= "Wheel" and i5:GetAttribute("WHAT") then
                    table.insert(u579, i5)
                    table.insert(u593, (HullNode.CFrame:ToObjectSpace(i5.CFrame)))
                    table.insert(u586, 0)

                    if not u7 and i5:GetAttribute("WheelFollow") then
                        table.insert(u572, i5)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u579)

            local X_4 = HullNode.CFrame:ToObjectSpace(u579[2].CFrame).Position.X
            local Value_8 = nil
            local u379 = table.create(#u572)

            if not u7 then
                local v5

                for k6, i6 in next, u572 do
                    if i6:FindFirstChild("ObjVal") then
                        Value_8 = i6.ObjVal.Value
                        break
                    end
                end

                local _next_6 = next
                local v6 = nil

                for k7, i7 in _next_6, u572, v6 do
                    v5 = i7:FindFirstChild("ObjVal")
                    u379[k7] = v5 and v5.Value or Value_8
                end
            end

            local u444 = table.create(u441)
            local u448 = table.create(u441)
            local isLocal = u50.isLocal
            local active = u50.active
            local u453 = -1
            local u454 = true
            local u457 = table.create(Value_3)
            local u458 = false
            local u459 = 0
            local u460 = nil
            u460 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 224
                -- upvalues: HullNode (upval), u15 (upval), u460 (ref), u50 (upval), active (ref), u470 (val)
                -- upvalues: u477 (val), u484 (val), u491 (val), u498 (val), u1223 (val), u453 (ref), u458 (ref)
                -- upvalues: TrackUtils (upval), u68 (upval), u454 (ref), isLocal (val), u459 (ref), u67 (upval)
                -- upvalues: u512 (val), u457 (val), u1208 (val), u441 (val), u1195 (ref), u1199 (ref), u1183 (val)
                -- upvalues: u547 (val), u1191 (ref), u7 (upval), v (upval), a1 (upval), u1203 (val), u1210 (val)
                -- upvalues: u572 (val), u379 (val), u579 (val), u586 (val), u593 (val), u9 (upval), Value (upval)
                -- upvalues: Value_2 (upval), Value_5 (upval), pyTh (upval), u600 (ref), revPyTh (upval), u607 (ref)
                -- upvalues: u614 (ref), clamp (upval), acos (upval), u1206 (val), cos (upval), sin (upval), u628 (val)
                -- upvalues: u635 (val), u642 (val), u649 (ref), u656 (val), u663 (val), u670 (ref), asin (upval)
                -- upvalues: u677 (val), u684 (ref), u691 (ref), u698 (ref), u705 (ref), u712 (ref), u719 (val)
                -- upvalues: u726 (val), u733 (ref), u740 (val), u747 (ref), u1219 (val), u1212 (val), u768 (val)
                -- upvalues: u775 (val), u782 (val), Value_6 (upval), floor (upval), max (upval), abs (upval)
                -- upvalues: u789 (val), u444 (val), u448 (val), u796 (val), u803 (val), u810 (val), u817 (val)
                -- upvalues: u1215 (val), Value_3 (upval), u831 (val), Value_4 (upval), u1227 (val), u845 (val)
                -- upvalues: Value_7 (upval), u31_2 (upval), u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23

                if not HullNode.Parent then
                    for k5, i18 in next, u15 do
                        i18:Disconnect()
                    end

                    u460:Disconnect()

                    return
                end

                if not u50.active then
                    if active then
                        local v24
                        u470.Rate = 0
                        u477.Rate = 0
                        u484.Rate = 0
                        u491.Rate = 0

                        for k4, i16 in next, u498 do
                            i16.Rate = 0
                        end

                        v2 = #u1223

                        for i17 = 1, v2 do
                            v24 = u1223[i17]
                            v24.Transparency = 1
                        end

                        u453 = -1
                        active = false
                        u458 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u460:Disconnect()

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
                    if u454 then
                        v4 = #u1223

                        for j = 1, v4 do
                            v18 = u1223[j]
                            v18.Transparency = 1
                        end

                        u453 = -1
                        u454 = false
                    end

                    TrackUtils.OffScreen(u470, u477, u484, u491, u498, u1223, u579)

                    u458 = false

                    return
                end

                u454 = true

                if not u50.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u470, u477, u484, u491, u498, u31_2, u37, v)

                    u458 = false

                    return
                end

                v2 = not isLocal and 1000 < u68.camDist
                v4 = #u1223

                if v2 and u458 and u459 == v4 and (u68.frame + u67) % 3 ~= 0 then
                    for k2 = 1, v4 do
                        u512[k2] = u68.hullCF * u457[k2]
                    end

                    TrackUtils.queueBulkMove(u1223, u512)

                    return
                end

                table.clear(u512)

                local hullCF_2 = u68.hullCF
                local hullCFInv = u68.hullCFInv
                local hullUp = u68.hullUp
                local v25 = u1208[1]
                local v26 = u1208[u441]
                local v27 = hullCFInv * u1195.Position
                local v28 = hullCFInv * u1199.Position
                local v29 = hullCFInv * v25.Position
                v25 = hullCFInv * v26.Position
                v26 = hullCFInv * u1183[1].Position
                local v30 = hullCFInv * u1183[u547].Position
                local v31 = Vector3.new(v29.X, v28.Y, v28.Z)
                local v32 = Vector3.new(v29.X, v27.Y, v27.Z)
                local v33 = Vector3.new(v29.X, v25.Y, v25.Z)
                local orientZ = u68.orientZ
                u1191 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1203, v29.X, u1210, u460, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u68.angBottom
                local angRoller = u68.angRoller
                local angZ = u68.angZ
                local angNegZ = u68.angNegZ

                if not u7 then
                    local Name, v34, wheelPosUpdate
                    v3 = 0
                    v5 = #u572

                    for n = 1, v5 do
                        v7 = u379[n]
                        v3 = v3
                            + v7.CFrame:vectorToObjectSpace(v7.AssemblyAngularVelocity).X
                                * v7.Size.Y
                                / 2
                    end

                    v3 = v3 / #u572

                    for k3, m in next, u579 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v10 = HullNode
                        Name = v.Name
                        v34 = u586[k3]
                        u586[k3] = (wheelPosUpdate(k3, m, v10, Name, u593, v3, a1_2, v34, 0, 0.14, u9, Value, Value_2, Value_5))
                    end
                end

                v3 = v27 - v25
                v25 = v27 - v26
                v5 = pyTh(v3.Y, v3.Z)
                u600 = revPyTh(v5, u607)
                local v35 = v3.Y / v5

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                local v36 = 3.141592653589793 - v7
                v35 = u607 / v5

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v7 = acos(v9)
                else
                    v7 = 0
                end

                u614 = v36 - v7
                v5 = v33 + Vector3.new(0, u1206 * cos(u614), -u1206 * (sin(u614)))
                u628[u635] = v5
                u642[u635] = hullCF_2 * v5
                v5 = Vector3.new(v29.X, v27.Y - u649 * cos(u614), v27.Z + u649 * (sin(u614)))
                u628[u656] = v5
                u642[u656] = hullCF_2 * v5
                v5 = pyTh(v26.Y + u663 - v27.Y, v25.Z)
                v3 = revPyTh(v5, u649)
                v36 = (v25.Y - u663 + u649) / v3

                if v36 == v36 then
                    v35 = clamp(v36, -1, 1)
                    v6 = asin(v35)
                else
                    v6 = 0
                end

                u670 = v6
                v5 = Vector3.new(v29.X, v27.Y + u649 * cos(u670), v27.Z - u649 * (sin(u670)))
                u628[u677] = v5
                u642[u677] = hullCF_2 * v5
                u684.Position = v5
                v5 = v28 - v29
                v3 = v28 - v30
                v27 = u691 - u698
                v26 = pyTh(v5.Y, v5.Z)
                u705 = revPyTh(v26, v27)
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

                u712 = v36 - v7
                v5 = v29 + Vector3.new(0, u1206 * cos(u712), u1206 * (sin(u712)))
                u628[u719] = v5
                u642[u719] = hullCF_2 * v5
                v5 = Vector3.new(v29.X, v28.Y - u698 * cos(u712), v28.Z - u698 * (sin(u712)))
                u628[u726] = v5
                u642[u726] = hullCF_2 * v5
                v5 = pyTh(v30.Y + u663 - v28.Y, v3.Z)
                v30 = revPyTh(v5, u698)
                v36 = (v3.Y - u663 + u698) / v30

                if v36 == v36 then
                    v35 = clamp(v36, -1, 1)
                    v6 = asin(v35)
                else
                    v6 = 0
                end

                u733 = v6
                v5 = Vector3.new(v29.X, v28.Y + u698 * cos(u733), v28.Z + u698 * (sin(u733)))
                u628[u740] = v5
                u642[u740] = hullCF_2 * v5
                u747.Position = v5

                for i5 = 1, u441 do
                    v5 = hullCFInv * u1208[i5].Position
                        + Vector3.new(u1219[i5], u1206, 0)
                    u628[i5] = v5
                    u642[i5] = hullCF_2 * v5
                    u1212[i5].Position = v5
                end

                for i6 = 1, u547 do
                    v8 = u441 + 3 + i6
                    u642[v8] = hullCF_2 * u768[i6]
                end

                v3 = hullCF_2 * u775
                v30 = hullCF_2 * u782

                if Value_6 ~= 1 then
                    v1 = a1_2
                else
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v35 = -u1191
                        v7 = floor(v35)
                        u470.Rate = clamp(v7, 0, 20)
                        v35 = -u1191
                        v7 = floor(v35)
                        u477.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1191)
                        u484.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1191)
                        u491.Rate = clamp(v7, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v35 = (max(u1191, Attribute.Magnitude)) / 6
                        v7 = abs(v35)
                        v36 = floor(v7)
                        v28 = clamp(v36, 0, 6)

                        if v28 ~= 0 then
                            v27 = -hullUp
                            v1 = a1_2

                            for i7 = 1, u441 do
                                v26 = u498[i7]
                                v25 = workspace:Raycast(u642[i7], v27, u789)

                                if not v25 then
                                    v26.Rate = 0
                                else
                                    Instance_2 = v25.Instance
                                    Material = v25.Material
                                    v26.Rate = v28

                                    if Instance_2 ~= u444[i7] or Material ~= u448[i7] then
                                        u444[i7] = Instance_2
                                        u448[i7] = Material
                                        v9 = u796[Material]
                                        v26.Size = v9 and v9.Size or u803
                                        v26.Transparency = v9 and v9.Transparency or u810
                                        v26.Lifetime = v9 and v9.Lifetime or u817
                                        v26.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u441 do
                                v35 = u498[i8]
                                v35.Rate = 0
                            end

                            v1 = a1_2
                        end
                    elseif (u68.frame + u67) % 3 ~= 0 then
                        v1 = a1_2
                    else
                        v35 = -u1191
                        v7 = floor(v35)
                        u470.Rate = clamp(v7, 0, 20)
                        v35 = -u1191
                        v7 = floor(v35)
                        u477.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1191)
                        u484.Rate = clamp(v7, 0, 20)
                        v7 = floor(u1191)
                        u491.Rate = clamp(v7, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v35 = (max(u1191, Attribute.Magnitude)) / 6
                        v7 = abs(v35)
                        v36 = floor(v7)
                        v28 = clamp(v36, 0, 6)

                        if v28 ~= 0 then
                            v27 = -hullUp
                            v1 = a1_2

                            for i9 = 1, u441 do
                                v26 = u498[i9]
                                v25 = workspace:Raycast(u642[i9], v27, u789)

                                if not v25 then
                                    v26.Rate = 0
                                else
                                    Instance_2 = v25.Instance
                                    Material = v25.Material
                                    v26.Rate = v28

                                    if Instance_2 ~= u444[i9] or Material ~= u448[i9] then
                                        u444[i9] = Instance_2
                                        u448[i9] = Material
                                        v9 = u796[Material]
                                        v26.Size = v9 and v9.Size or u803
                                        v26.Transparency = v9 and v9.Transparency or u810
                                        v26.Lifetime = v9 and v9.Lifetime or u817
                                        v26.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u441 do
                                v35 = u498[i10]
                                v35.Rate = 0
                            end

                            v1 = a1_2
                        end
                    end
                end

                v18 = 0

                for i11 = 1, u441 do
                    v35 = if i11 ~= 1 then i11 - 1 else 1
                    v18 = v18 + (u642[i11] - u642[v35]).Magnitude
                    u1215[i11] = v18
                end

                v18 = v18 + u691 * u614
                u1215[u635] = v18
                v18 = v18 + u600
                u1215[u656] = v18
                v18 = v18 + u649 * (u670 + 3.141592653589793 - u614)
                u1215[u677] = v18
                v7 = u441 + 4
                v6 = u441 + u547 + 4

                for i12 = v7, v6 do
                    v18 = v18 + (u642[i12] - u642[i12 - 1]).Magnitude
                    u1215[i12] = v18
                end

                v18 = v18 + u698 * (u733 + 3.141592653589793 - u712)
                u1215[u726] = v18
                v18 = v18 + u705
                u1215[u719] = v18
                v18 = v18 + u691 * u712
                u1215[u441 + u547 + 7] = v18
                v18 = u1215[#u1215]
                v6 = v18 / Value_3
                local leftBroken = if v.Name ~= "Left" then u50.rightBroken else u50.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v35 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v35 ~= u453 then
                    for i13 = 1, v4 do
                        u1223[i13].Transparency = v35
                    end

                    u453 = v35
                end

                v35 = angBottom * u831
                v7 = angRoller * u831
                v9 = u1191 / 2 + 0.5
                v36 = clamp(v9, 0, 1)
                local v37 = 1 - v36
                local v38 = abs(u1191) / 2
                local v39 = -(1 - clamp(v38, 0, 1))
                v8 = hullCF_2 * v33
                v33 = hullCF_2 * v32
                v32 = hullCF_2 * v31
                v31 = hullCF_2 * v29

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 467; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v40 = (u1227[1] - v1 * u1191) % v18
                u1227[1] = v40
                v9 = 1
                v38 = #u1215 - 1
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
                    u1227[i14] = v11

                    if v11 < v41 then
                        v9 = 1
                    end

                    v41 = v11

                    while v9 < v38 do
                        if not (u1215[v9 + 1] <= v11) then
                            break
                        end

                        v9 = v9 + 1
                    end

                    v12 = 1

                    if v9 <= v38 and u1215[v9] <= v11 then
                        v12 = v9
                    end

                    if v12 ~= v10 then
                        v10 = v12
                        v13 = v12 + 1

                        if u845 < v13 then
                            v13 = 1
                        end

                        v43 = u1215[v12]
                        v44 = u1215[v12 + 1] - v43

                        if v12 == u441 then
                            v42 = 2
                            v47 = CFrame.new(v8, v3) * angZ
                        elseif v12 == u656 then
                            v42 = 3
                            v47 = CFrame.new(v33, v3) * angZ
                        elseif v12 == u740 then
                            v42 = 4
                            v47 = CFrame.new(v32, v30) * angNegZ
                        elseif v12 ~= u719 then
                            v14 = false

                            if u677 <= v12 then
                                v14 = v12 < u740
                            end

                            v42 = if not v14 then 0 else 1
                            v15 = CFrame.new(u642[v12], u642[v13])
                            LookVector = v15.LookVector
                            v45 = v15 * (if not v14 then v35 else v7)
                            UpVector = v45.UpVector
                            v46 = if not v14 then
                                if v12 ~= u635 then if v12 ~= u726 then 0 else v36 else v37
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
                            v14 = u614 * v13
                            v16 = -Value_7
                            v17 = -u691 * cos(v14)
                            v19 = u691 * sin(v14)
                            v21 = CFrame.Angles(-v14, 0, 3.141592653589793)
                            v23 = Vector3.new(v16, v17, v19)
                            u512[i14] = v47 * (v21 + (v23 + v21.UpVector * Value_4))
                        elseif v42 == 3 then
                            v14 = u614 + (3.141592653589793 - u614 + u670) * v13
                            v16 = -Value_7
                            v17 = -u649 * cos(v14)
                            v19 = u649 * sin(v14)
                            v21 = CFrame.Angles(-v14, 0, 3.141592653589793)
                            v23 = Vector3.new(v16, v17, v19)
                            u512[i14] = v47 * (v21 + (v23 + v21.UpVector * Value_4))
                        elseif v42 ~= 4 then
                            v14 = u712 * (1 - v13)
                            v16 = Value_7
                            v17 = -u691 * cos(v14)
                            v19 = u691 * sin(v14)
                            v21 = CFrame.Angles(3.141592653589793 - v14, 0, 0)
                            v23 = Vector3.new(v16, v17, v19)
                            u512[i14] = v47 * (v21 + (v23 + v21.UpVector * Value_4))
                        else
                            v14 = -u733 + (3.141592653589793 - u712 + u733) * v13
                            v16 = Value_7
                            v17 = u698 * cos(v14)
                            v19 = u698 * sin(v14)
                            v20 = CFrame.Angles(v14, 0, 0)
                            v22 = Vector3.new(v16, v17, v19)
                            u512[i14] = v47 * (v20 + (v22 + v20.UpVector * Value_4))
                        end
                    else
                        v11 = v45 + LookVector * v12

                        if v46 ~= 0 and v44 > 0 then
                            v13 = v12 / v44
                            v11 = v11 + UpVector * (v44 * 0.2 * v13 * (1 - v13) * v46)
                        end

                        u512[i14] = v11
                    end
                end

                if not v2 then
                    u458 = false
                else
                    for i15 = 1, v4 do
                        u457[i15] = hullCFInv * u512[i15]
                    end

                    u458 = true
                    u459 = v4
                end

                TrackUtils.queueBulkMove(u1223, u512)
            end))
        end)
    end

    return nil
end

return v1
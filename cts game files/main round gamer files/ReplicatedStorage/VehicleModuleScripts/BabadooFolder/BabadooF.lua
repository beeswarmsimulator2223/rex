-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooF
-- Decompile time: 103.90 ms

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
            local v1
            local u1057 = 0
            local v2 = TrackUtils.findWheelRef(v, u7)

            if not v2 then
                return
            end

            local u1060 = (v2.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1023 = {}
            local u1051 = {}
            local u1042 = {}
            local u1066 = {}
            local u1069 = {}
            local u1072 = {}
            local u1076 = {}
            local u1037 = -u1060 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1072, u1076, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1051, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1023, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u1037, 0)

                        table.insert(u1042, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1051, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u1023, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u1037, 0)

                    table.insert(u1042, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u1051, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u1023, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u1037, 0)

                    table.insert(u1042, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u1051, i)
                end
            end

            table.sort(
                u1023,
                function(a1_2, a2) -- Line: 90; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u1023 do
                if v.Name ~= "Right" then
                    table.insert(u1069, (u1023[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1069, -(u1023[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local u429 = #u1023
            local v3 = Instance.new("Attachment", u1042[u429].Parent)
            v3.Position = Vector3.new(0, -u1037, 0)

            table.insert(u1042, v3)

            local FrontWheel = v.FrontWheel
            local u521 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1023[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u1023[1].CFrame).Position
            local u535 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1023[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u1023[u429].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u1023[u429].CFrame)).Position.Z)
            local u693 = Instance.new("Attachment", HullNode)
            local u714 = u429 + 1
            local u721 = u429 * 2
            local u630 = u429 * 2 + 1
            local u686 = u429 * 2 + 2
            local u672 = u429 * 2 + 3
            local u658 = u429 * 2 + 4
            local u784 = u429 * 2 + 4
            local u623 = table.create(u784)
            local u637 = table.create(u784)
            local u644 = nil
            local u602 = nil
            local u679 = nil
            local u665 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u616 = u1060 - Value_5 / 2
            local u609 = u616 - u665
            local u728 = u535 + Vector3.new(0, 0, -50)
            local u735 = Position + Vector3.new(0, 0, 50)
            local u742 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1023[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50)
            local ParticleDirt = TrackEffects.ParticleDirt
            local v4 = u1042[u429]
            local v5 = u1042[u429 + 1]
            local u458, u465, u472, u479 = ParticleDirt(v4, u693, v5, u1042[1])
            local u486 = table.create(u429)

            for k3 = 1, u429 do
                u486[k3] = (TrackEffects.ParticleDust(u1042[k3]))
            end

            local u756 = TrackEffects.getDustProperties()
            local u749 = RaycastParams.new()
            u749.CollisionGroup = "2MAP"
            u749.IgnoreWater = false
            local u763 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u770 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u777 = NumberRange.new(1, 1)
            local u500 = table.create(Value_3)
            local u798 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u567 = {}
            local u581 = {}
            local u574 = {}
            local u560 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k4, n in _next_3, Children_3, Children_4 do
                if u7 or n.Name ~= "Wheel" then
                    table.insert(u567, n)
                    table.insert(u581, (HullNode.CFrame:ToObjectSpace(n.CFrame)))
                    table.insert(u574, 0)

                    if not u7 and n:GetAttribute("WheelFollow") then
                        table.insert(u560, n)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u567)

            local X_4 = HullNode.CFrame:ToObjectSpace(u567[2].CFrame).Position.X
            local Value_10 = nil
            local u367 = table.create(#u560)

            if not u7 then
                local v6

                for k5, m in next, u560 do
                    if m:FindFirstChild("ObjVal") then
                        Value_10 = m.ObjVal.Value
                        break
                    end
                end

                local _next_5 = next
                local v7 = nil

                for k6, i5 in _next_5, u560, v7 do
                    v6 = i5:FindFirstChild("ObjVal")
                    u367[k6] = v6 and v6.Value or Value_10
                end
            end

            local u432 = table.create(u429)
            local u436 = table.create(u429)
            local isLocal = u50.isLocal
            local active = u50.active
            local u441 = -1
            local u442 = true
            local u445 = table.create(Value_3)
            local u446 = false
            local u447 = 0
            local u448 = nil
            u448 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 197
                -- upvalues: HullNode (upval), u15 (upval), u448 (ref), u50 (upval), active (ref), u458 (val)
                -- upvalues: u465 (val), u472 (val), u479 (val), u486 (val), u1072 (val), u441 (ref), u446 (ref)
                -- upvalues: TrackUtils (upval), u68 (upval), u442 (ref), isLocal (val), u447 (ref), u67 (upval)
                -- upvalues: u500 (val), u445 (val), u1023 (val), u429 (val), FrontWheel (ref), u521 (ref)
                -- upvalues: Position (ref), u535 (ref), u1057 (ref), u7 (upval), v (upval), a1 (upval), u1060 (val)
                -- upvalues: u1051 (val), u560 (val), u367 (val), u567 (val), u574 (val), u581 (val), Value_8 (val)
                -- upvalues: Value_9 (val), u9 (upval), Value (upval), Value_2 (upval), Value_5 (upval), pyTh (upval)
                -- upvalues: u602 (ref), revPyTh (upval), u609 (ref), clamp (upval), acos (upval), u616 (ref)
                -- upvalues: cos (upval), sin (upval), u623 (val), u630 (val), u637 (val), u644 (ref), u1037 (val)
                -- upvalues: u658 (val), u665 (ref), u672 (val), u679 (ref), asin (upval), u686 (val), u693 (ref)
                -- upvalues: u1069 (val), u1042 (val), u714 (val), u721 (val), u728 (val), u735 (val), u742 (val)
                -- upvalues: Value_6 (upval), floor (upval), max (upval), abs (upval), u749 (val), u432 (val)
                -- upvalues: u436 (val), u756 (val), u763 (val), u770 (val), u777 (val), u784 (val), u1066 (val)
                -- upvalues: Value_3 (upval), u798 (val), Value_4 (upval), u1076 (val), Value_7 (upval), u31_2 (upval)
                -- upvalues: u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23, v24, v25, v26, v27, v28

                if not HullNode.Parent then
                    for k5, i17 in next, u15 do
                        i17:Disconnect()
                    end

                    u448:Disconnect()

                    return
                end

                if not u50.active then
                    if active then
                        local v29
                        u458.Rate = 0
                        u465.Rate = 0
                        u472.Rate = 0
                        u479.Rate = 0

                        for k4, i15 in next, u486 do
                            i15.Rate = 0
                        end

                        v2 = #u1072

                        for i16 = 1, v2 do
                            v29 = u1072[i16]
                            v29.Transparency = 1
                        end

                        u441 = -1
                        active = false
                        u446 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u448:Disconnect()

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
                    if u442 then
                        v9 = #u1072

                        for j = 1, v9 do
                            v25 = u1072[j]
                            v25.Transparency = 1
                        end

                        u441 = -1
                        u442 = false
                    end

                    TrackUtils.OffScreen(u458, u465, u472, u479, u486, u1072, u567)

                    u446 = false

                    return
                end

                u442 = true

                if not u50.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u458, u465, u472, u479, u486, u31_2, u37, v)

                    u446 = false

                    return
                end

                v2 = not isLocal and 1000 < u68.camDist
                v9 = #u1072

                if v2 and u446 and u447 == v9 and (u68.frame + u67) % 3 ~= 0 then
                    for k2 = 1, v9 do
                        u500[k2] = u68.hullCF * u445[k2]
                    end

                    TrackUtils.queueBulkMove(u1072, u500)

                    return
                end

                table.clear(u500)

                local hullCF_2 = u68.hullCF
                local hullCFInv = u68.hullCFInv
                local hullUp = u68.hullUp
                local v30 = u1023[1]
                local v31 = u1023[u429]
                local v32 = hullCFInv * FrontWheel.Position
                local v33 = hullCFInv * v30.Position
                v30 = hullCFInv * v31.Position
                u521 = Vector3.new(v33.X, v32.Y, v32.Z)
                Position = v33
                u535 = Vector3.new(v33.X, v30.Y, v30.Z)
                local orientZ = u68.orientZ
                u1057 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1060, v33.X, u1051, u448, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u68.angBottom
                local angTop = u68.angTop
                local angZ = u68.angZ
                local angNegZ = u68.angNegZ

                if not u7 then
                    local Name, wheelPosUpdate
                    v3 = 0
                    v4 = #u560

                    for n = 1, v4 do
                        v6 = u367[n]
                        v3 = v3
                            + v6.CFrame:vectorToObjectSpace(v6.AssemblyAngularVelocity).X
                                * v6.Size.Y
                                / 2
                    end

                    v3 = v3 / #u560

                    for k3, m in next, u567 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v12 = HullNode
                        Name = v.Name
                        v15 = u574[k3]
                        u574[k3] = (wheelPosUpdate(k3, m, v12, Name, u581, v3, a1_2, v15, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                v3 = v32 - v33
                v4 = pyTh(v3.Y, v3.Z)
                u602 = revPyTh(v4, u609)
                v6 = v3.Y / v4

                if v6 == v6 then
                    v7 = clamp(v6, -1, 1)
                    v5 = acos(v7)
                else
                    v5 = 0
                end

                local v34 = u609 / v4

                if v34 == v34 then
                    v8 = clamp(v34, -1, 1)
                    v6 = acos(v8)
                else
                    v6 = 0
                end

                local v35 = v5 - v6
                v5 = if not (v35 < 0) then
                    Position + Vector3.new(0, u616 * cos(v35), -u616 * (sin(v35)))
                else
                    Position
                        + Vector3.new(0, 2 * u616 - u616 * cos(v35), u616 * (sin(v35)))
                u623[u630] = v5
                u637[u630] = hullCF_2 * v5
                v8 = v3.Y / v4

                if v8 == v8 then
                    v11 = clamp(v8, -1, 1)
                    v7 = acos(v11)
                else
                    v7 = 0
                end

                v34 = 3.141592653589793 - v7
                v8 = u609 / v4

                if v8 == v8 then
                    v11 = clamp(v8, -1, 1)
                    v7 = acos(v11)
                else
                    v7 = 0
                end

                u644 = v34 - v7
                v5 = Position + Vector3.new(0, u1037 * cos(u644), u1037 * (sin(u644)))
                u623[u658] = v5
                u637[u658] = hullCF_2 * v5
                v5 = Vector3.new(v33.X, v32.Y - u665 * cos(u644), v32.Z - u665 * (sin(u644)))
                u623[u672] = v5
                u637[u672] = hullCF_2 * v5
                v5 = pyTh(v33.Y + u616 - v32.Y, v3.Z)
                v4 = revPyTh(v5, u665)
                v34 = (v3.Y - u616 + u665) / v4

                if v34 == v34 then
                    v8 = clamp(v34, -1, 1)
                    v6 = asin(v8)
                else
                    v6 = 0
                end

                u679 = v6
                v5 = Vector3.new(v33.X, v32.Y + u665 * cos(u679), v32.Z + u665 * (sin(u679)))
                u623[u686] = v5
                u637[u686] = hullCF_2 * v5
                u693.Position = v5

                for i5 = 1, u429 do
                    v5 = hullCFInv * u1023[i5].Position
                        + Vector3.new(u1069[i5], u1037, 0)
                    u623[i5] = v5
                    u637[i5] = hullCF_2 * v5
                    u1042[i5].Position = v5
                end

                for i6 = u714, u721 do
                    v4 = u429 * 2 + 1 - i6
                    v3 = hullCFInv * u1023[v4].Position
                        + Vector3.new(u1069[v4], -u1037, 0)
                    u623[i6] = v3
                    u637[i6] = hullCF_2 * v3
                end

                v6 = u1042[u714]
                v6.Position = u623[u714]
                v32 = hullCF_2 * u728
                v6 = hullCF_2 * u735
                v34 = hullCF_2 * u742

                if Value_6 ~= 1 then
                    v1 = a1_2
                else
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v11 = -u1057
                        v10 = floor(v11)
                        u458.Rate = clamp(v10, 0, 20)
                        v11 = -u1057
                        v10 = floor(v11)
                        u465.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1057)
                        u472.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1057)
                        u479.Rate = clamp(v10, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v11 = (max(u1057, Attribute.Magnitude)) / 6
                        v10 = abs(v11)
                        v8 = floor(v10)
                        v7 = clamp(v8, 0, 6)

                        if v7 ~= 0 then
                            v8 = -hullUp
                            v1 = a1_2

                            for i7 = 1, u429 do
                                v13 = u486[i7]
                                v14 = workspace:Raycast(u637[i7], v8, u749)

                                if not v14 then
                                    v13.Rate = 0
                                else
                                    Instance_2 = v14.Instance
                                    Material = v14.Material
                                    v13.Rate = v7

                                    if Instance_2 ~= u432[i7] or Material ~= u436[i7] then
                                        u432[i7] = Instance_2
                                        u436[i7] = Material
                                        v15 = u756[Material]
                                        v13.Size = v15 and v15.Size or u763
                                        v13.Transparency = v15 and v15.Transparency or u770
                                        v13.Lifetime = v15 and v15.Lifetime or u777
                                        v13.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u429 do
                                v12 = u486[i8]
                                v12.Rate = 0
                            end

                            v1 = a1_2
                        end
                    elseif (u68.frame + u67) % 3 ~= 0 then
                        v1 = a1_2
                    else
                        v11 = -u1057
                        v10 = floor(v11)
                        u458.Rate = clamp(v10, 0, 20)
                        v11 = -u1057
                        v10 = floor(v11)
                        u465.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1057)
                        u472.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1057)
                        u479.Rate = clamp(v10, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v11 = (max(u1057, Attribute.Magnitude)) / 6
                        v10 = abs(v11)
                        v8 = floor(v10)
                        v7 = clamp(v8, 0, 6)

                        if v7 ~= 0 then
                            v8 = -hullUp
                            v1 = a1_2

                            for i9 = 1, u429 do
                                v13 = u486[i9]
                                v14 = workspace:Raycast(u637[i9], v8, u749)

                                if not v14 then
                                    v13.Rate = 0
                                else
                                    Instance_2 = v14.Instance
                                    Material = v14.Material
                                    v13.Rate = v7

                                    if Instance_2 ~= u432[i9] or Material ~= u436[i9] then
                                        u432[i9] = Instance_2
                                        u436[i9] = Material
                                        v15 = u756[Material]
                                        v13.Size = v15 and v15.Size or u763
                                        v13.Transparency = v15 and v15.Transparency or u770
                                        v13.Lifetime = v15 and v15.Lifetime or u777
                                        v13.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u429 do
                                v12 = u486[i10]
                                v12.Rate = 0
                            end

                            v1 = a1_2
                        end
                    end
                end

                v25 = 0

                for i11 = 1, u784 do
                    if i11 <= u429 then
                        v12 = i11 - 1
                        v11 = clamp(v12, 1, u784)
                        v25 = v25 + (u637[i11] - u637[v11]).Magnitude
                    elseif i11 == u429 + 1 then
                        v25 = v25 + u616 * 3.141592653589793
                    elseif not (u429 + 1 < i11) then
                        if i11 == u429 * 2 + 2 then
                            v25 = v25 + (u637[i11 - 1] - u637[i11]).Magnitude
                        elseif i11 == u429 * 2 + 1 then
                            v25 = v25 + u616 * abs(v35)
                        elseif i11 == u429 * 2 + 3 then
                            v25 = v25 + u665 * (u679 + 3.141592653589793 - u644)
                        elseif i11 == u429 * 2 + 4 then
                            v25 = v25 + u602
                        end
                    elseif i11 <= u429 * 2 or i11 == u429 * 2 + 2 then
                        v25 = v25 + (u637[i11 - 1] - u637[i11]).Magnitude
                    elseif i11 == u429 * 2 + 1 then
                        v25 = v25 + u616 * abs(v35)
                    elseif i11 == u429 * 2 + 3 then
                        v25 = v25 + u665 * (u679 + 3.141592653589793 - u644)
                    elseif i11 == u429 * 2 + 4 then
                        v25 = v25 + u602
                    end

                    u1066[i11] = v25
                end

                v25 = v25 + u616 * u644
                u1066[u429 * 2 + 5] = v25
                v25 = u1066[#u1066]
                v7 = v25 / Value_3
                local leftBroken = if v.Name ~= "Left" then u50.rightBroken else u50.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v11 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v11 ~= u441 then
                    for i12 = 1, v9 do
                        u1072[i12].Transparency = v11
                    end

                    u441 = v11
                end

                v11 = angBottom * u798
                v10 = angTop * u798
                v13 = u1057 / 2 + 0.5
                v8 = clamp(v13, 0, 1)
                v31 = 1 - v8
                v14 = abs(u1057) / 2
                v31 = -(1 - clamp(v14, 0, 1))
                v30 = hullCF_2 * u535
                v12 = hullCF_2 * u521
                v13 = hullCF_2 * v33

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 425; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v36 = (u1076[1] - v1 * u1057) % v25
                u1076[1] = v36
                v14 = 1
                local v37 = #u1066 - 1
                local v38 = (-1 / 0)
                v15 = -1
                local v39 = 0
                local v40 = 0
                local v41 = 0
                local v42 = nil
                local LookVector = nil
                local UpVector = nil
                local v43 = 0
                local v44 = nil

                for i13 = 1, v9 do
                    v16 = if i13 ~= 1 then (v36 + v7 * (i13 - 1)) % v25 else v36
                    u1076[i13] = v16

                    if v16 < v38 then
                        v14 = 1
                    end

                    v38 = v16

                    while v14 < v37 do
                        if not (u1066[v14 + 1] <= v16) then
                            break
                        end

                        v14 = v14 + 1
                    end

                    v17 = 1

                    if v14 <= v37 and u1066[v14] <= v16 then
                        v17 = v14
                    end

                    if v17 ~= v15 then
                        v15 = v17
                        v18 = v17 + 1

                        if u784 < v18 then
                            v18 = 1
                        end

                        v40 = u1066[v17]
                        v41 = u1066[v17 + 1] - v40

                        if v17 == u429 then
                            v39 = 2
                            v44 = CFrame.new(v30, v32) * angZ
                        elseif v17 == u721 then
                            v39 = 3
                            v44 = CFrame.new(v13, v6) * angNegZ
                        elseif v17 == u686 then
                            v39 = 4
                            v44 = CFrame.new(v12, v34) * angNegZ
                        elseif v17 ~= u658 then
                            if not (u429 < v17) then
                                v19 = v17 == u630
                            else
                                v19 = true

                                if not (v17 < u721) then
                                    v19 = v17 == u630
                                end
                            end

                            v39 = if not v19 then 0 else 1
                            v20 = CFrame.new(u637[v17], u637[v18])
                            LookVector = v20.LookVector
                            v42 = v20 * (if not v19 then v11 else v10)
                            UpVector = v42.UpVector
                            v43 = if not v19 then if v17 ~= u672 then 0 else v8 else v31
                        else
                            v39 = 5
                            v44 = CFrame.new(v13, v34) * angNegZ
                        end
                    end

                    v17 = v16 - v40

                    if not (v39 <= 1) then
                        v18 = if not (v41 > 0) then 0 else v17 / v41

                        if v39 == 2 then
                            v19 = 3.141592653589793 * v18
                            v21 = -Value_7
                            v22 = -u616 * cos(v19)
                            v23 = u616 * sin(v19)
                            v26 = CFrame.Angles(-v19, 0, 3.141592653589793)
                            v28 = Vector3.new(v21, v22, v23)
                            u500[i13] = v44 * (v26 + (v28 + v26.UpVector * Value_4))
                        elseif v39 == 3 then
                            v19 = v35 * v18

                            if not (v35 < 0) then
                                v21 = Value_7
                                v22 = u616 * cos(v19)
                                v23 = u616 * sin(v19)
                            else
                                v21 = Value_7
                                v22 = 2 * u616 - u616 * cos(v19)
                                v23 = -u616 * sin(v19)
                            end

                            v24 = CFrame.Angles(v19, 0, 0)
                            v27 = Vector3.new(v21, v22, v23)
                            u500[i13] = v44 * (v24 + (v27 + v24.UpVector * Value_4))
                        elseif v39 ~= 4 then
                            v19 = u644 * (1 - v18)
                            v21 = Value_7
                            v22 = -u616 * cos(v19)
                            v23 = u616 * sin(v19)
                            v26 = CFrame.Angles(3.141592653589793 - v19, 0, 0)
                            v28 = Vector3.new(v21, v22, v23)
                            u500[i13] = v44 * (v26 + (v28 + v26.UpVector * Value_4))
                        else
                            v19 = -u679 + (3.141592653589793 - u644 + u679) * v18
                            v21 = Value_7
                            v22 = u665 * cos(v19)
                            v23 = u665 * sin(v19)
                            v24 = CFrame.Angles(v19, 0, 0)
                            v27 = Vector3.new(v21, v22, v23)
                            u500[i13] = v44 * (v24 + (v27 + v24.UpVector * Value_4))
                        end
                    else
                        v16 = v42 + LookVector * v17

                        if v43 ~= 0 and v41 > 0 then
                            v18 = v17 / v41
                            v16 = v16 + UpVector * (v41 * 0.2 * v18 * (1 - v18) * v43)
                        end

                        u500[i13] = v16
                    end
                end

                if not v2 then
                    u446 = false
                else
                    for i14 = 1, v9 do
                        u445[i14] = hullCFInv * u500[i14]
                    end

                    u446 = true
                    u447 = v9
                end

                TrackUtils.queueBulkMove(u1072, u500)
            end))

            return nil
        end)
    end

    return nil
end

return v1
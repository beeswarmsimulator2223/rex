-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.Babadoo
-- Decompile time: 61.43 ms

local v1 = {}
local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
local TrackUtils = require(script.Parent.TrackUtils)
local TrackEffects = require(script.Parent.TrackEffects)

function v1.createBaba(a1)
    -- Line: 8
    -- upvalues: TrackUtils (val), TrackEffects (val), RunService (val), LocalPlayer (val)
    local u7 = workspace:GetAttribute("UseQhassisV5") == true
    local u9 = RaycastParams.new()
    u9.ExcludeInstances = {a1}
    u9.RespectCanCollide = true
    u9.IgnoreWater = true
    local u15 = {}
    local u16 = nil
    local HullNode = a1.HullNode
    local Config = a1.Hull[a1.HullStr.Value].Config
    local Value = Config.SpringLength.Value
    local Value_2 = Config.SpringLengthOffset.Value
    local u32 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u38 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks.Value
    local Value_4 = Config.TracksOffsetAbs.Value
    local Value_5 = Config.TrackThickness.Value
    local u45 = true
    local _next = next
    local Children, Children_2 = a1.WheelsFolder:GetChildren()

    for k, v in _next, Children, Children_2 do
        local Value_6 = Config.TracksOffset.Value

        if v.Name == "Right" then
            Value_6 = -Value_6
        end

        task.defer(function()
            -- Line: 31
            -- upvalues: TrackUtils (upval), v (val), u7 (val), Config (val), a1 (val), Value_3 (val), u15 (val)
            -- upvalues: HullNode (val), Value_5 (val), TrackEffects (upval), u16 (ref), RunService (upval), k (val)
            -- upvalues: u45 (ref), LocalPlayer (upval), u9 (val), Value (val), Value_2 (val), u32 (val), u38 (val)
            -- upvalues: Value_6 (ref), Value_4 (val)
            local v1, v2
            local u525 = 0
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u528 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u491 = {}
            local u519 = {}
            local u510 = {}
            local u534 = {}
            local u537 = {}
            local u540 = {}
            local u544 = {}
            local u505 = -u528 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u540, u544, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u519, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u491, i)

                        v2 = Instance.new("Attachment", HullNode)
                        v2.Position = Vector3.new(0, u505, 0)

                        table.insert(u510, v2)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u519, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u491, i)

                    v2 = Instance.new("Attachment", HullNode)
                    v2.Position = Vector3.new(0, u505, 0)

                    table.insert(u510, v2)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u519, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u491, i)

                    v2 = Instance.new("Attachment", HullNode)
                    v2.Position = Vector3.new(0, u505, 0)

                    table.insert(u510, v2)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u519, i)
                end
            end

            table.sort(
                u491,
                function(a1_2, a2) -- Line: 56; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u491 do
                if v.Name ~= "Right" then
                    table.insert(u537, (u491[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u537, -(u491[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u510,
                function(a1_2, a2) -- Line: 72; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.WorldCFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            for k4, k5 in next, u491 do
                v1 = Instance.new("Attachment", u510[#u491 - (k4 - 1)].Parent)
                v1.Position = Vector3.new(0, -u505, 0)

                table.insert(u510, v1)
            end

            local Position = HullNode.CFrame:ToObjectSpace(u491[1].CFrame).Position
            local u379 = Vector3.new(HullNode.CFrame:ToObjectSpace(u491[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u491[#u491].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u491[#u491].CFrame)).Position.Z)
            local u381 = Instance.new("Attachment", HullNode)
            u381.Name = "haha"
            u381.Position = u379 + Vector3.new(0, 0, -50)
            local u383 = Instance.new("Attachment", HullNode)
            u383.Name = "haha"
            u383.Position = Position + Vector3.new(0, 0, 50)
            local u385 = u528 - Value_5 / 2
            local u390, u392, u394, u396 = TrackEffects.ParticleDirt(u510[#u491], u510[#u510], u510[#u491 + 1], u510[1])
            local u388 = {}

            for k6, n in next, u510 do
                if k6 <= #u491 then
                    table.insert(u388, (TrackEffects.ParticleDust(n)))
                end
            end

            local u386 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u325 = {}
            local u331 = {}
            local u341 = {}
            local u241 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, m in _next_5, Children_3, Children_4 do
                if u7 or m.Name ~= "Wheel" then
                    table.insert(u325, m)
                    table.insert(u331, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u341, 0)

                    if not u7 and m:GetAttribute("WheelFollow") then
                        table.insert(u241, m)
                    end
                end
            end

            local Value_9 = nil

            if not u7 then
                for k8, i5 in next, u241 do
                    if i5:FindFirstChild("ObjVal") then
                        Value_9 = i5.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 128
                -- upvalues: a1 (upval), k (upval), u45 (upval), TrackUtils (upval), HullNode (upval), u325 (val)
                -- upvalues: u7 (upval), v (upval), u241 (val), Value_9 (ref), LocalPlayer (upval), u341 (val)
                -- upvalues: u331 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), Position (ref), u491 (val), u379 (ref), u525 (ref), u528 (val), u519 (val)
                -- upvalues: u16 (upval), u390 (val), u392 (val), u394 (val), u396 (val), u388 (val), u386 (val)
                -- upvalues: u510 (val), u537 (val), u505 (val), u385 (ref), u534 (val), u540 (val), u32 (upval)
                -- upvalues: u38 (upval), Value_3 (upval), u544 (val), Value_6 (upval), Value_4 (upval), u381 (ref)
                -- upvalues: Config (upval), u383 (ref), u15 (upval)
                local Instance_2, Lifetime, Name, Parent, Position_5, Position_6, Position_7, Position_8, Size,
                    Transparency, _next_4, _next_6, _next_7, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
                    v14, v15, wheelPosUpdate

                if not a1:FindFirstChild("HullNode") then
                    for k2, i in next, u15 do
                        i:Disconnect()
                    end

                    u16:Disconnect()

                    return
                end

                if k == 1 then
                    u45 = TrackUtils.onScreen(HullNode)
                end

                if not u45 then
                    TrackUtils.OffScreen(u390, u392, u394, u396, u388, u540, u325)
                    return
                end

                if u325[1].Transparency == 1 then
                    for k3, j in next, u325 do
                        if j:GetAttribute("OrigTransp") ~= 1 then
                            j.Transparency = 0
                        end
                    end
                end

                if not u7 then
                    local Value_10
                    v2 = 0
                    local _next_2 = next
                    local v16 = nil
                    v1 = a1_2

                    for k4, k5 in _next_2, u241, v16 do
                        Value_10 = k5:FindFirstChild("ObjVal") and k5.ObjVal.Value or Value_9
                        v2 = v2
                            + Value_10.CFrame:vectorToObjectSpace(Value_10.AssemblyAngularVelocity).X
                                * Value_10.Size.Y
                                / 2
                    end

                    v2 = v2 / #u241
                else
                    v2 = TrackUtils.rotSpeedV5(HullNode, v.Name)
                    v1 = a1_2
                end

                if shared.RenderTracks.Value and shared.HQTracks.Value == true then
                    if not u7 then
                        for k6, n in next, u325 do
                            wheelPosUpdate = TrackUtils.wheelPosUpdate
                            v3 = HullNode
                            Name = v.Name
                            v8 = u341[k6]
                            u341[k6] = (wheelPosUpdate(k6, n, v3, Name, u331, v2, v1, v8, Value_7, Value_8, u9, Value, Value_2, Value_5))
                        end
                    end

                    v10 = {}
                    Position = HullNode.CFrame:ToObjectSpace(u491[1].CFrame).Position
                    u379 = Vector3.new((HullNode.CFrame:ToObjectSpace(u491[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u491[#u491].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u491[#u491].CFrame)).Position.Z)
                    _, _, v12 = HullNode.CFrame:ToOrientation()
                    u525 = if not u7 then
                        TrackUtils.rotSpeed(a1, u528, HullNode.CFrame:ToObjectSpace(u491[1].CFrame).X, u519, u16, v)
                    else
                        TrackUtils.rotSpeedV5(HullNode, v.Name)

                    if shared.TrackParticles.Value == 1 then
                        u390.Rate = math.clamp(math.floor(-u525), 0, 20)
                        u392.Rate = math.clamp(math.floor(-u525), 0, 20)
                        u394.Rate = math.clamp(math.floor(u525), 0, 20)
                        u396.Rate = math.clamp(math.floor(u525), 0, 20)
                        _next_4 = next
                        v14 = nil

                        for k7, m in _next_4, u388, v14 do
                            Parent = m.Parent
                            v11 = RaycastParams.new()
                            v11.CollisionGroup = "2MAP"
                            v11.IgnoreWater = false
                            v3 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v11)

                            if not v3 then
                                m.Rate = 0
                            else
                                Size = u386[v3.Material] and u386[v3.Material].Size
                                    or NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 2.5),
                                        (NumberSequenceKeypoint.new(1, 4)),
                                    })
                                Transparency = u386[v3.Material]
                                    and u386[v3.Material].Transparency
                                    or NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.1, 0.9),
                                        (NumberSequenceKeypoint.new(1, 1)),
                                    })
                                Lifetime = u386[v3.Material] and u386[v3.Material].Lifetime
                                    or NumberRange.new(1, 1)
                                Instance_2 = v3.Instance
                                v6 = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Instance_2.Color),
                                    (ColorSequenceKeypoint.new(1, Instance_2.Color)),
                                })
                                v8 = math.floor((math.abs((math.max(u525, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                m.Rate = math.clamp(v8, 0, 6)
                                m.Size = Size
                                m.Transparency = Transparency
                                m.Color = v6
                                m.Lifetime = Lifetime
                            end
                        end
                    end

                    for k8, i5 in next, u491 do
                        if k8 ~= #u491 then
                            Position_8 = u510[k8].WorldCFrame:ToObjectSpace(u510[k8 + 1].WorldCFrame).Position
                        end
                    end

                    v13 = 0
                    _next_6 = next
                    v15 = nil

                    for k9, i6 in _next_6, u510, v15 do
                        if k9 <= #u491 then
                            i6.WorldPosition = u491[k9].Position
                            Position_5 = i6.Position
                            v6 = u537[k9]
                            i6.Position = Position_5 + Vector3.new(v6, u505, 0)
                            v13 = v13
                                + (i6.WorldPosition - u510[math.clamp(k9 - 1, 1, #u510)].WorldPosition).Magnitude
                        elseif k9 == #u491 + 1 then
                            i6.WorldPosition = u491[#u491].Position
                            Position_6 = i6.Position
                            v6 = u537[#u491]
                            i6.Position = Position_6 - Vector3.new(v6, u505, 0)
                            v13 = v13 + u385 * 3.141592653589793
                        elseif #u491 + 1 < k9 and k9 <= #u491 * 2 then
                            i6.WorldPosition = u491[#u491 * 2 + 1 - k9].Position
                            Position_7 = i6.Position
                            v6 = u537[#u491 * 2 + 1 - k9]
                            i6.Position = Position_7 - Vector3.new(v6, u505, 0)
                            v13 = v13
                                + (u510[k9 - 1].WorldPosition - i6.WorldPosition).Magnitude
                        end

                        u534[k9] = v13
                    end

                    v13 = v13 + u385 * 3.141592653589793
                    u534[#u491 * 2 + 1] = v13
                    _next_7 = next
                    v15 = nil

                    for k10, i7 in _next_7, u540, v15 do
                        if v.Name ~= "Left" then
                            if v.Name == "Right" then
                                if (u38:GetAttribute("Health")) <= 0 then
                                    i7.Transparency = 1
                                elseif not shared.zoomed
                                    or not shared.zoomed.Value
                                    or a1.Name ~= "Chassis" .. LocalPlayer.Name then
                                    i7.Transparency = 0
                                else
                                    i7.Transparency = 1
                                end
                            end
                        elseif (u32:GetAttribute("Health")) <= 0 then
                            i7.Transparency = 1
                        elseif not shared.zoomed
                            or not shared.zoomed.Value
                            or a1.Name ~= "Chassis" .. LocalPlayer.Name then
                            i7.Transparency = 0
                        else
                            i7.Transparency = 1
                        end

                        v13 = u534[#u534] / Value_3 * (k10 - 1)
                        v4 = 1

                        if k10 ~= 1 then
                            u544[k10] = u544[1] + v13
                        else
                            u544[k10] = u544[k10] + -v1 * u525
                        end

                        v6 = u544[k10]

                        if u534[#u534] < v6 then
                            u544[k10] = u544[k10] - u534[#u534]
                        end

                        if u544[k10] < 0 then
                            u544[k10] = u544[k10] + u534[#u534]
                        end

                        v6 = #u510

                        for i8 = 1, v6 do
                            v9 = u544[k10]

                            if u534[i8] < v9 and u544[k10] < u534[i8 + 1] then
                                v4 = i8
                            end
                        end

                        v5 = v4 + 1

                        if #u510 < v5 then
                            v5 = 1
                        end

                        if v4 < #u491 then
                            table.insert(v10, (CFrame.new(u510[v4].WorldPosition, u510[v5].WorldPosition)) * CFrame.new(0, 0, -u544[k10] + u534[v4]) * CFrame.Angles(3.141592653589793, 0, v12) * CFrame.new(Value_6, Value_4, 0))
                        elseif v4 == #u491 then
                            v6 = (u544[k10] - u534[#u491])
                                / (u534[#u491 + 1] - u534[#u491])
                            table.insert(v10, (CFrame.new(HullNode.CFrame * CFrame.new(u379).Position, u381.WorldPosition)) * CFrame.Angles(0, 0, v12) * CFrame.new(-Value_6, -u385 * math.cos(3.141592653589793 * v6), u385 * math.sin(3.141592653589793 * v6)) * CFrame.Angles(-3.141592653589793 * v6, 0, 3.141592653589793) * CFrame.new(0, Value_4, 0))
                        elseif not (#u491 < v4) then
                            if v4 == #u491 * 2 then
                                v6 = 1
                                    - (u544[k10] - u534[#u491 * 2])
                                        / (u534[#u491 * 2 + 1] - u534[#u491 * 2])
                                table.insert(v10, (CFrame.new(u491[1].Position, u383.WorldPosition)) * CFrame.Angles(0, 0, -v12) * CFrame.new(Value_6, u385 * math.sin(3.141592653589793 * v6 - 1.5707963267948966), u385 * math.cos(3.141592653589793 * v6 - 1.5707963267948966)) * CFrame.Angles(3.141592653589793 - 3.141592653589793 * v6, 0, 0) * CFrame.new(0, Value_4, 0))
                            end
                        elseif v4 < #u491 * 2 then
                            v6 = TrackUtils.trackSag(u534, v4, v5, u544, k10, Config)
                            v7 = 1 - (math.clamp(math.abs(u525) / 2, 0, 1))

                            table.insert(v10, (CFrame.new(u510[v4].WorldPosition, u510[v5].WorldPosition)) * CFrame.new(0, 0, -u544[k10] + u534[v4]) * CFrame.Angles(0, 3.141592653589793, -v12) * CFrame.new(Value_6, Value_4 - v6 * v7, 0))
                        elseif v4 == #u491 * 2 then
                            v6 = 1
                                - (u544[k10] - u534[#u491 * 2])
                                    / (u534[#u491 * 2 + 1] - u534[#u491 * 2])
                            table.insert(v10, (CFrame.new(u491[1].Position, u383.WorldPosition)) * CFrame.Angles(0, 0, -v12) * CFrame.new(Value_6, u385 * math.sin(3.141592653589793 * v6 - 1.5707963267948966), u385 * math.cos(3.141592653589793 * v6 - 1.5707963267948966)) * CFrame.Angles(3.141592653589793 - 3.141592653589793 * v6, 0, 0) * CFrame.new(0, Value_4, 0))
                        end
                    end

                    workspace:BulkMoveTo(u540, v10, Enum.BulkMoveMode.FireCFrameChanged)

                    return
                end

                if a1.Name == "Chassis" .. LocalPlayer.Name
                    and shared.HQTracks.Value == true then
                    if not u7 then
                        for k11, i9 in next, u325 do
                            wheelPosUpdate = TrackUtils.wheelPosUpdate
                            v3 = HullNode
                            Name = v.Name
                            v8 = u341[k11]
                            u341[k11] = (wheelPosUpdate(k11, i9, v3, Name, u331, v2, v1, v8, Value_7, Value_8, u9, Value, Value_2, Value_5))
                        end
                    end

                    v10 = {}
                    Position = HullNode.CFrame:ToObjectSpace(u491[1].CFrame).Position
                    u379 = Vector3.new((HullNode.CFrame:ToObjectSpace(u491[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u491[#u491].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u491[#u491].CFrame)).Position.Z)
                    _, _, v12 = HullNode.CFrame:ToOrientation()
                    u525 = if not u7 then
                        TrackUtils.rotSpeed(a1, u528, HullNode.CFrame:ToObjectSpace(u491[1].CFrame).X, u519, u16, v)
                    else
                        TrackUtils.rotSpeedV5(HullNode, v.Name)

                    if shared.TrackParticles.Value == 1 then
                        u390.Rate = math.clamp(math.floor(-u525), 0, 20)
                        u392.Rate = math.clamp(math.floor(-u525), 0, 20)
                        u394.Rate = math.clamp(math.floor(u525), 0, 20)
                        u396.Rate = math.clamp(math.floor(u525), 0, 20)
                        _next_4 = next
                        v14 = nil

                        for k12, i10 in _next_4, u388, v14 do
                            Parent = i10.Parent
                            v11 = RaycastParams.new()
                            v11.CollisionGroup = "2MAP"
                            v11.IgnoreWater = false
                            v3 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v11)

                            if not v3 then
                                i10.Rate = 0
                            else
                                Size = u386[v3.Material] and u386[v3.Material].Size
                                    or NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 2.5),
                                        (NumberSequenceKeypoint.new(1, 4)),
                                    })
                                Transparency = u386[v3.Material]
                                    and u386[v3.Material].Transparency
                                    or NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.1, 0.9),
                                        (NumberSequenceKeypoint.new(1, 1)),
                                    })
                                Lifetime = u386[v3.Material] and u386[v3.Material].Lifetime
                                    or NumberRange.new(1, 1)
                                Instance_2 = v3.Instance
                                v6 = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Instance_2.Color),
                                    (ColorSequenceKeypoint.new(1, Instance_2.Color)),
                                })
                                v8 = math.floor((math.abs((math.max(u525, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                i10.Rate = math.clamp(v8, 0, 6)
                                i10.Size = Size
                                i10.Transparency = Transparency
                                i10.Color = v6
                                i10.Lifetime = Lifetime
                            end
                        end
                    end

                    for k13, i11 in next, u491 do
                        if k13 ~= #u491 then
                            Position_8 = u510[k13].WorldCFrame:ToObjectSpace(u510[k13 + 1].WorldCFrame).Position
                        end
                    end

                    v13 = 0
                    _next_6 = next
                    v15 = nil

                    for k14, i12 in _next_6, u510, v15 do
                        if k14 <= #u491 then
                            i12.WorldPosition = u491[k14].Position
                            Position_5 = i12.Position
                            v6 = u537[k14]
                            i12.Position = Position_5 + Vector3.new(v6, u505, 0)
                            v13 = v13
                                + (i12.WorldPosition - u510[math.clamp(k14 - 1, 1, #u510)].WorldPosition).Magnitude
                        elseif k14 == #u491 + 1 then
                            i12.WorldPosition = u491[#u491].Position
                            Position_6 = i12.Position
                            v6 = u537[#u491]
                            i12.Position = Position_6 - Vector3.new(v6, u505, 0)
                            v13 = v13 + u385 * 3.141592653589793
                        elseif #u491 + 1 < k14 and k14 <= #u491 * 2 then
                            i12.WorldPosition = u491[#u491 * 2 + 1 - k14].Position
                            Position_7 = i12.Position
                            v6 = u537[#u491 * 2 + 1 - k14]
                            i12.Position = Position_7 - Vector3.new(v6, u505, 0)
                            v13 = v13
                                + (u510[k14 - 1].WorldPosition - i12.WorldPosition).Magnitude
                        end

                        u534[k14] = v13
                    end

                    v13 = v13 + u385 * 3.141592653589793
                    u534[#u491 * 2 + 1] = v13
                    _next_7 = next
                    v15 = nil

                    for k15, i13 in _next_7, u540, v15 do
                        if v.Name ~= "Left" then
                            if v.Name == "Right" then
                                if (u38:GetAttribute("Health")) <= 0 then
                                    i13.Transparency = 1
                                elseif not shared.zoomed
                                    or not shared.zoomed.Value
                                    or a1.Name ~= "Chassis" .. LocalPlayer.Name then
                                    i13.Transparency = 0
                                else
                                    i13.Transparency = 1
                                end
                            end
                        elseif (u32:GetAttribute("Health")) <= 0 then
                            i13.Transparency = 1
                        elseif not shared.zoomed
                            or not shared.zoomed.Value
                            or a1.Name ~= "Chassis" .. LocalPlayer.Name then
                            i13.Transparency = 0
                        else
                            i13.Transparency = 1
                        end

                        v13 = u534[#u534] / Value_3 * (k15 - 1)
                        v4 = 1

                        if k15 ~= 1 then
                            u544[k15] = u544[1] + v13
                        else
                            u544[k15] = u544[k15] + -v1 * u525
                        end

                        v6 = u544[k15]

                        if u534[#u534] < v6 then
                            u544[k15] = u544[k15] - u534[#u534]
                        end

                        if u544[k15] < 0 then
                            u544[k15] = u544[k15] + u534[#u534]
                        end

                        v6 = #u510

                        for i14 = 1, v6 do
                            v9 = u544[k15]

                            if u534[i14] < v9 and u544[k15] < u534[i14 + 1] then
                                v4 = i14
                            end
                        end

                        v5 = v4 + 1

                        if #u510 < v5 then
                            v5 = 1
                        end

                        if v4 < #u491 then
                            table.insert(v10, (CFrame.new(u510[v4].WorldPosition, u510[v5].WorldPosition)) * CFrame.new(0, 0, -u544[k15] + u534[v4]) * CFrame.Angles(3.141592653589793, 0, v12) * CFrame.new(Value_6, Value_4, 0))
                        elseif v4 == #u491 then
                            v6 = (u544[k15] - u534[#u491])
                                / (u534[#u491 + 1] - u534[#u491])
                            table.insert(v10, (CFrame.new(HullNode.CFrame * CFrame.new(u379).Position, u381.WorldPosition)) * CFrame.Angles(0, 0, v12) * CFrame.new(-Value_6, -u385 * math.cos(3.141592653589793 * v6), u385 * math.sin(3.141592653589793 * v6)) * CFrame.Angles(-3.141592653589793 * v6, 0, 3.141592653589793) * CFrame.new(0, Value_4, 0))
                        elseif not (#u491 < v4) then
                            if v4 == #u491 * 2 then
                                v6 = 1
                                    - (u544[k15] - u534[#u491 * 2])
                                        / (u534[#u491 * 2 + 1] - u534[#u491 * 2])
                                table.insert(v10, (CFrame.new(u491[1].Position, u383.WorldPosition)) * CFrame.Angles(0, 0, -v12) * CFrame.new(Value_6, u385 * math.sin(3.141592653589793 * v6 - 1.5707963267948966), u385 * math.cos(3.141592653589793 * v6 - 1.5707963267948966)) * CFrame.Angles(3.141592653589793 - 3.141592653589793 * v6, 0, 0) * CFrame.new(0, Value_4, 0))
                            end
                        elseif v4 < #u491 * 2 then
                            v6 = TrackUtils.trackSag(u534, v4, v5, u544, k15, Config)
                            v7 = 1 - (math.clamp(math.abs(u525) / 2, 0, 1))

                            table.insert(v10, (CFrame.new(u510[v4].WorldPosition, u510[v5].WorldPosition)) * CFrame.new(0, 0, -u544[k15] + u534[v4]) * CFrame.Angles(0, 3.141592653589793, -v12) * CFrame.new(Value_6, Value_4 - v6 * v7, 0))
                        elseif v4 == #u491 * 2 then
                            v6 = 1
                                - (u544[k15] - u534[#u491 * 2])
                                    / (u534[#u491 * 2 + 1] - u534[#u491 * 2])
                            table.insert(v10, (CFrame.new(u491[1].Position, u383.WorldPosition)) * CFrame.Angles(0, 0, -v12) * CFrame.new(Value_6, u385 * math.sin(3.141592653589793 * v6 - 1.5707963267948966), u385 * math.cos(3.141592653589793 * v6 - 1.5707963267948966)) * CFrame.Angles(3.141592653589793 - 3.141592653589793 * v6, 0, 0) * CFrame.new(0, Value_4, 0))
                        end
                    end

                    workspace:BulkMoveTo(u540, v10, Enum.BulkMoveMode.FireCFrameChanged)

                    return
                end

                TrackUtils.LQorDestroyed(u390, u392, u394, u396, u388, u32, u38, v)
            end)

            return nil
        end)
    end

    return nil
end

return v1
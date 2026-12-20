-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooReturnRoller
-- Decompile time: 126.63 ms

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
            local u950 = 0
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u954 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u957 = {}
            local u959 = {}
            local u961 = {}
            local u964 = {}
            local u968 = {}
            local u972 = {}
            local u980 = {}
            local u942 = {}
            local u976 = -u954 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u972, u980, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u959, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u957, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Name = "QOLOOOOPATTACH"
                        v1.Position = Vector3.new(0, -i.Size.Y / 2 - Config.TrackThickness.Value / 2, 0)

                        table.insert(u961, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u959, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u957, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Name = "QOLOOOOPATTACH"
                    v1.Position = Vector3.new(0, -i.Size.Y / 2 - Config.TrackThickness.Value / 2, 0)

                    table.insert(u961, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u959, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u957, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Name = "QOLOOOOPATTACH"
                    v1.Position = Vector3.new(0, -i.Size.Y / 2 - Config.TrackThickness.Value / 2, 0)

                    table.insert(u961, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u959, i)
                end

                if i.Name == "WheelRoller" then
                    table.insert(u942, i)
                end
            end

            table.sort(
                u957,
                function(a1, a2) -- Line: 61; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u957 do
                if v.Name ~= "Right" then
                    table.insert(u968, (u957[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u968, -(u957[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local u669 = Instance.new("Attachment", HullNode)
            u669.Name = "testtest"

            table.insert(u961, u669)

            table.sort(
                u942,
                function(a1, a2) -- Line: 81; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            table.sort(
                u961,
                function(a1, a2) -- Line: 86; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.WorldCFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            local FrontWheel = v.FrontWheel
            local u693 = Vector3.new(HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position
            local u697 = Vector3.new(HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u957[#u957].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u957[#u957].CFrame)).Position.Z)

            for k4, k5 in next, u942 do
                v2 = Instance.new("Attachment", HullNode)
                v2.Position = (Vector3.new(HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(k5.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(k5.CFrame)).Position.Z))
                    + Vector3.new(0, k5.Size.Y / 2 + Value_5 / 2, 0)

                table.insert(u961, v2)
            end

            local u661 = #u961 - #u942 + 1
            local u699 = {}
            local v4 = #u961

            for n = u661, v4 do
                u699[n] = u961[n].Position.Y
            end

            local u701 = table.create(#u942, 0)
            local u703 = table.create(#u942, 0)
            local u705 = table.create(#u942, 0)
            local u707 = table.create(#u942, 0)
            local u709 = table.create(#u957, 0)
            local u711 = table.create(#u957, 0)
            local u713 = 0
            local u715 = 0
            local u717 = table.create(#u957, 0)
            local u719 = table.create(#u957, 0)
            local u671 = Instance.new("Attachment", HullNode)
            local u665 = Instance.new("Attachment", HullNode)
            local u673 = Instance.new("Attachment", HullNode)

            table.insert(u961, u673)
            table.insert(u961, u665)
            table.insert(u961, u671)

            u671.Name = "lastAttach"
            local u721 = u957[#u957].Size.Y / 2 + Value_5 / 2
            local u723 = Instance.new("Attachment", HullNode)
            u723.Name = "haha"
            local X_3 = HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position.X
            local Y_3 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y
            local v5 = (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50
            u723.Position = Vector3.new(X_3, Y_3, v5)
            local u725 = Instance.new("Attachment", HullNode)
            u725.Name = "haha"
            u725.Position = u697 + Vector3.new(0, 0, -50)
            local v6 = Instance.new("Attachment", HullNode)
            v6.Name = "haha"
            v6.Position = Position + Vector3.new(0, 0, 50)
            local u727 = nil
            local u730 = nil
            local u734 = nil
            local u736 = nil
            local u740 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u732 = u954 - Value_5 / 2
            local u738 = (u942[1].Size.Y + Value_5) / 2
            local v7 = u732 - u738
            local ParticleDirt = TrackEffects.ParticleDirt
            local v8 = u961[#u957]
            local v9 = u961[#u957 + 1]
            local u744, u746, u748, u750 = ParticleDirt(v8, u673, v9, u961[1])
            local u742 = {}

            for k6, m in next, u961 do
                if k6 <= #u957 then
                    table.insert(u742, (TrackEffects.ParticleDust(m)))
                end
            end

            local u728 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u463 = {}
            local u633 = {}
            local u643 = {}
            local u465 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, i5 in _next_5, Children_3, Children_4 do
                if u7 or i5.Name ~= "Wheel" then
                    table.insert(u463, i5)
                    table.insert(u633, (HullNode.CFrame:ToObjectSpace(i5.CFrame)))
                    table.insert(u643, 0)

                    if not u7 and i5:GetAttribute("WheelFollow") then
                        table.insert(u465, i5)
                    end
                end
            end

            local X_4 = HullNode.CFrame:ToObjectSpace(u463[2].CFrame).Position.X
            local Value_9 = nil

            if not u7 then
                for k8, i6 in next, u465 do
                    if i6:FindFirstChild("ObjVal") then
                        Value_9 = i6.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 177
                -- upvalues: a1 (upval), k (upval), u45 (upval), TrackUtils (upval), HullNode (upval), u463 (val)
                -- upvalues: u7 (upval), v (upval), u465 (val), Value_9 (ref), LocalPlayer (upval), u643 (val)
                -- upvalues: u633 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u713 (ref), u715 (ref), u957 (val), u717 (val), u719 (val), u954 (val)
                -- upvalues: u942 (val), u701 (val), u703 (val), u707 (val), u705 (val), u661 (val), u961 (val)
                -- upvalues: u699 (val), u709 (val), u711 (val), u693 (ref), FrontWheel (ref), Position (ref)
                -- upvalues: u697 (ref), u950 (ref), u959 (val), u16 (upval), u744 (val), u746 (val), u748 (val)
                -- upvalues: u750 (val), u742 (val), u728 (val), u738 (val), u732 (ref), u734 (ref), u669 (ref)
                -- upvalues: u721 (val), u740 (ref), u730 (ref), u727 (ref), u671 (ref), u976 (val), u665 (ref)
                -- upvalues: u736 (ref), u673 (ref), u968 (val), Config (upval), u964 (val), u972 (val), u32 (upval)
                -- upvalues: u38 (upval), Value_3 (upval), u980 (val), Value_6 (upval), Value_4 (upval), u725 (ref)
                -- upvalues: u723 (ref), u15 (upval)
                local CFrame_2, Instance_2, Lifetime, Name, Parent, Position_10, Position_11, Position_12,
                    Position_13, Position_14, Position_15, Position_16, Size, Transparency, UpVector, Value_10, Y_6,
                    _next, _next_2, _next_3, _next_4, _next_5, _next_6, _next_7, _next_8, new_5, v1, v2, v3, v4, v5,
                    v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25,
                    v26, v27, v28, v29, v30, v31, v32, v33, wheelPosUpdate
                local dispatch = 0

                while true do
                    if dispatch < 26 then
                        if dispatch < 11 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    dispatch = if dispatch < 1 then
                                        if not a1:FindFirstChild("HullNode") then 142 else 1
                                    else
                                        if k ~= 1 then 3 else 2
                                elseif dispatch < 3 then
                                    u45 = TrackUtils.onScreen(HullNode)
                                    dispatch = 3
                                else
                                    dispatch = if not u45 then 141 else 4
                                end
                            elseif dispatch < 9 then
                                if dispatch < 5 then
                                    dispatch = if u463[1].Transparency ~= 1 then 9 else 5
                                else
                                    _next = next
                                    v12 = u463
                                    v22 = nil
                                    local dispatchExit = nil

                                    for k18, i20 in _next, v12, v22 do
                                        local dispatch2 = 6

                                        while true do
                                            if not (dispatch2 < 7) then
                                                i20.Transparency = 0
                                                break
                                            end

                                            if i20:GetAttribute("OrigTransp") == 1 then
                                                break
                                            else
                                                dispatch2 = 7
                                            end
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    dispatch = 9
                                end
                            elseif dispatch < 10 then
                                dispatch = if not u7 then 11 else 10
                            else
                                v2 = TrackUtils.rotSpeedV5(HullNode, v.Name)
                                v1 = a1_2
                                dispatch = 18
                            end
                        elseif dispatch < 20 then
                            if not (dispatch < 18) then
                                dispatch = if dispatch < 19 then
                                    if not shared.RenderTracks.Value then 20 else 19
                                else
                                    if shared.HQTracks.Value == true then 22 else 20
                            elseif dispatch < 17 then
                                v2 = 0
                                _next_2 = next
                                v22 = u465
                                v28 = nil
                                local dispatchExit2 = nil
                                v1 = a1_2

                                for k19, i21 in _next_2, v22, v28 do
                                    local dispatch3 = 12

                                    while true do
                                        if not (dispatch3 < 14) then
                                            if not (dispatch3 < 15) then
                                                v2 = v2
                                                    + Value_10.CFrame:vectorToObjectSpace(Value_10.AssemblyAngularVelocity).X
                                                        * Value_10.Size.Y
                                                        / 2
                                                break
                                            end

                                            Value_10 = Value_9
                                            dispatch3 = 15
                                        elseif dispatch3 < 13 then
                                            dispatch3 = if not i21:FindFirstChild("ObjVal") then 14 else 13
                                        else
                                            Value_10 = i21.ObjVal.Value
                                            dispatch3 = if Value_10 then 15 else 14
                                        end
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 17
                            else
                                v2 = v2 / #u465
                                dispatch = 18
                            end
                        elseif dispatch < 22 then
                            dispatch = if dispatch < 21 then
                                if a1.Name ~= "Chassis" .. LocalPlayer.Name then 140 else 21
                            else
                                if shared.HQTracks.Value ~= true then 140 else 22
                        elseif dispatch < 23 then
                            dispatch = if u7 then 26 else 23
                        else
                            _next_3 = next
                            v22 = u463
                            v28 = nil
                            local dispatchExit3 = nil

                            for k20, i22 in _next_3, v22, v28 do
                                local dispatch4 = 24

                                while true do
                                    wheelPosUpdate = TrackUtils.wheelPosUpdate
                                    v4 = HullNode
                                    Name = v.Name
                                    v9 = u643[k20]
                                    u643[k20] = (wheelPosUpdate(k20, i22, v4, Name, u633, v2, v1, v9, Value_7, Value_8, u9, Value, Value_2, Value_5))
                                    break
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            if not dispatchExit3 then end

                            dispatch = 26
                        end
                    elseif dispatch < 60 then
                        if dispatch < 43 then
                            if dispatch < 37 then
                                if dispatch < 29 then
                                    v12 = {}
                                    CFrame_2 = HullNode.CFrame
                                    UpVector = CFrame_2.UpVector
                                    v30 = HullNode.AssemblyLinearVelocity:Dot(UpVector)
                                    v29 = math.max(v1, 0.004166666666666667)
                                    v28 = (v30 - u713) / v29
                                    v31 = (v28 - u715) / v29
                                    u713 = v30
                                    u715 = v28
                                    v30 = 0
                                    _next_4 = next
                                    v33 = u957
                                    v3 = nil
                                    local dispatchExit4 = nil

                                    for k21, i23 in _next_4, v33, v3 do
                                        local dispatch5 = 27

                                        while true do
                                            Y_6 = CFrame_2:PointToObjectSpace(i23.Position).Y
                                            v7 = (Y_6 - u717[k21]) / v29
                                            v10 = u719[k21] * 0.6
                                            u719[k21] = v10 + v7 * 0.4
                                            u717[k21] = Y_6
                                            v30 = v30 + math.abs(u719[k21])
                                            break
                                        end

                                        if dispatchExit4 then
                                            break
                                        end
                                    end

                                    dispatch = 29
                                else
                                    v30 = v30 / math.max(#u957, 1)
                                    v29 = u954 * 0.6
                                    v32 = #u942
                                    local dispatchExit5 = nil

                                    for i24 = 1, v32 do
                                        local dispatch6 = 30

                                        while true do
                                            if dispatch6 < 33 then
                                                if dispatch6 < 31 then
                                                    v22 = (i24 - 1) / math.max(#u942 - 1, 1)
                                                    v22 = ((math.clamp(-(v28 * 0.018 + v31 * 0.0008) * (math.sin(v22 * 3.141592653589793) * 0.3 + 0.7), -v29, v29))
                                                        + (math.sin((tick() * 6 + v22 * 4) * (v30 * 0.05 + 1)))
                                                            * math.min(v30, 8)
                                                            * 0.04
                                                        - u701[i24])
                                                        * 90
                                                        - u703[i24] * 11
                                                    u703[i24] = u703[i24] + v22 * v1
                                                    u701[i24] = u701[i24] + u703[i24] * v1
                                                    dispatch6 = if not (u701[i24] < 0) then 33 else 31
                                                elseif dispatch6 < 32 then
                                                    u701[i24] = 0
                                                    dispatch6 = if not (u703[i24] < 0) then 33 else 32
                                                else
                                                    u707[i24] = u707[i24] + -u703[i24] * 0.6
                                                    u703[i24] = 0
                                                    dispatch6 = 33
                                                end
                                            elseif dispatch6 < 34 then
                                                v4 = -u705[i24] * 55 - u707[i24] * 9
                                                u707[i24] = u707[i24] + v4 * v1
                                                u705[i24] = u705[i24] + u707[i24] * v1

                                                if not (u705[i24] < 0) then
                                                    break
                                                else
                                                    dispatch6 = 34
                                                end
                                            else
                                                if not (dispatch6 < 35) then
                                                    u707[i24] = 0
                                                    break
                                                end

                                                u705[i24] = 0

                                                if not (u707[i24] < 0) then
                                                    break
                                                else
                                                    dispatch6 = 35
                                                end
                                            end
                                        end

                                        if dispatchExit5 then
                                            break
                                        end

                                        v4 = u661 + i24 - 1
                                        v22 = u961[v4]
                                        v22.Position = Vector3.new(v22.Position.X, u699[v4] + u701[i24], v22.Position.Z)
                                    end

                                    if not dispatchExit5 then end

                                    dispatch = 37
                                end
                            elseif dispatch < 42 then
                                v32 = #u957 - 1
                                local dispatchExit6 = nil

                                for i25 = 1, v32 do
                                    local dispatch7 = 38

                                    while true do
                                        if dispatch7 < 39 then
                                            v31 = (math.clamp((u719[i25 + 1] - u719[i25]) * 0.05, -u954 * 0.4, u954 * 0.4)
                                                - u709[i25])
                                                * 140
                                                - u711[i25] * 13
                                            u711[i25] = u711[i25] + v31 * v1
                                            u709[i25] = u709[i25] + u711[i25] * v1

                                            if not (u709[i25] < 0) then
                                                break
                                            else
                                                dispatch7 = 39
                                            end
                                        else
                                            if not (dispatch7 < 40) then
                                                u711[i25] = 0
                                                break
                                            end

                                            u709[i25] = 0

                                            if not (u711[i25] < 0) then
                                                break
                                            else
                                                dispatch7 = 40
                                            end
                                        end
                                    end

                                    if dispatchExit6 then
                                        break
                                    end
                                end

                                dispatch = 42
                            else
                                u693 = Vector3.new((HullNode.CFrame:ToObjectSpace(u957[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
                                Position = HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position
                                u697 = Vector3.new((HullNode.CFrame:ToObjectSpace(u957[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u957[#u957].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u957[#u957].CFrame)).Position.Z)
                                _, _, v3 = HullNode.CFrame:ToOrientation()
                                dispatch = if not u7 then 44 else 43
                            end
                        elseif dispatch < 45 then
                            v4 = if dispatch < 44 then
                                TrackUtils.rotSpeedV5(HullNode, v.Name)
                            else
                                TrackUtils.rotSpeed(a1, u954, HullNode.CFrame:ToObjectSpace(u957[1].CFrame).X, u959, u16, v)
                            dispatch = 45
                        elseif dispatch < 46 then
                            u950 = v4
                            dispatch = if shared.TrackParticles.Value ~= 1 then 60 else 46
                        else
                            u744.Rate = math.clamp(math.floor(-u950), 0, 20)
                            u746.Rate = math.clamp(math.floor(-u950), 0, 20)
                            u748.Rate = math.clamp(math.floor(u950), 0, 20)
                            u750.Rate = math.clamp(math.floor(u950), 0, 20)
                            _next_5 = next
                            v5 = u742
                            v6 = nil
                            local dispatchExit7 = nil

                            for k22, i26 in _next_5, v5, v6 do
                                local dispatch8 = 47

                                while true do
                                    if dispatch8 < 53 then
                                        if dispatch8 < 50 then
                                            if dispatch8 < 48 then
                                                Parent = i26.Parent
                                                v32 = RaycastParams.new()
                                                v32.CollisionGroup = "2MAP"
                                                v32.IgnoreWater = false
                                                v29 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v32)
                                                dispatch8 = if not v29 then 58 else 48
                                            elseif dispatch8 < 49 then
                                                dispatch8 = if not u728[v29.Material] then 50 else 49
                                            else
                                                Size = u728[v29.Material].Size
                                                dispatch8 = if Size then 51 else 50
                                            end
                                        elseif dispatch8 < 51 then
                                            Size = NumberSequence.new({
                                                NumberSequenceKeypoint.new(0, 2.5),
                                                (NumberSequenceKeypoint.new(1, 4)),
                                            })
                                            dispatch8 = 51
                                        elseif dispatch8 < 52 then
                                            dispatch8 = if not u728[v29.Material] then 53 else 52
                                        else
                                            Transparency = u728[v29.Material].Transparency
                                            dispatch8 = if Transparency then 54 else 53
                                        end
                                    elseif not (dispatch8 < 56) then
                                        if not (dispatch8 < 57) then
                                            if not (dispatch8 < 58) then
                                                i26.Rate = 0
                                                break
                                            end

                                            Instance_2 = v29.Instance
                                            v10 = ColorSequence.new({
                                                ColorSequenceKeypoint.new(0, Instance_2.Color),
                                                (ColorSequenceKeypoint.new(1, Instance_2.Color)),
                                            })
                                            v11 = math.floor((math.abs((math.max(u950, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                            i26.Rate = math.clamp(v11, 0, 6)
                                            i26.Size = Size
                                            i26.Transparency = Transparency
                                            i26.Color = v10
                                            i26.Lifetime = Lifetime
                                            break
                                        end

                                        Lifetime = NumberRange.new(1, 1)
                                        dispatch8 = 57
                                    elseif dispatch8 < 54 then
                                        Transparency = NumberSequence.new({
                                            NumberSequenceKeypoint.new(0, 1),
                                            NumberSequenceKeypoint.new(0.1, 0.9),
                                            (NumberSequenceKeypoint.new(1, 1)),
                                        })
                                        dispatch8 = 54
                                    elseif dispatch8 < 55 then
                                        dispatch8 = if not u728[v29.Material] then 56 else 55
                                    else
                                        Lifetime = u728[v29.Material].Lifetime
                                        dispatch8 = if Lifetime then 57 else 56
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch = 60
                        end
                    elseif dispatch < 140 then
                        if not (dispatch < 78) then
                            if not (dispatch < 139) then
                                workspace:BulkMoveTo(u972, v12, Enum.BulkMoveMode.FireCFrameChanged)
                                return
                            end

                            v10 = v10 + u732 * u727
                            v14 = #u957
                            u964[v14 + #u942 + 5] = v10
                            _next_8 = next
                            v11 = u972
                            v13 = nil
                            local dispatchExit10 = nil

                            for k25, i29 in _next_8, v11, v13 do
                                local dispatch11 = 79

                                while true do
                                    if dispatch11 < 110 then
                                        if dispatch11 < 92 then
                                            if dispatch11 < 85 then
                                                if dispatch11 < 82 then
                                                    dispatch11 = if dispatch11 < 80 then
                                                        if v.Name ~= "Left" then 86 else 80
                                                    else
                                                        if dispatch11 < 81 then
                                                            if (u32:GetAttribute("Health")) <= 0 then 84 else 81
                                                        else
                                                            if not shared.zoomed then 85 else 82
                                                elseif dispatch11 < 83 then
                                                    dispatch11 = if not shared.zoomed.Value then
                                                        85
                                                    else
                                                        83
                                                elseif dispatch11 < 84 then
                                                    dispatch11 = if a1.Name
                                                        ~= "Chassis" .. LocalPlayer.Name then
                                                        85
                                                    else
                                                        84
                                                else
                                                    i29.Transparency = 1
                                                    dispatch11 = 93
                                                end
                                            elseif dispatch11 < 88 then
                                                if dispatch11 < 86 then
                                                    i29.Transparency = 0
                                                    dispatch11 = 93
                                                else
                                                    dispatch11 = if dispatch11 < 87 then
                                                        if v.Name ~= "Right" then 93 else 87
                                                    else
                                                        if (u38:GetAttribute("Health")) <= 0 then 91 else 88
                                                end
                                            elseif dispatch11 < 90 then
                                                dispatch11 = if dispatch11 < 89 then
                                                    if not shared.zoomed then 92 else 89
                                                else
                                                    if not shared.zoomed.Value then 92 else 90
                                            elseif dispatch11 < 91 then
                                                dispatch11 = if a1.Name
                                                    ~= "Chassis" .. LocalPlayer.Name then
                                                    92
                                                else
                                                    91
                                            else
                                                i29.Transparency = 1
                                                dispatch11 = 93
                                            end
                                        elseif dispatch11 < 99 then
                                            if dispatch11 < 95 then
                                                if dispatch11 < 93 then
                                                    i29.Transparency = 0
                                                    dispatch11 = 93
                                                elseif dispatch11 < 94 then
                                                    v10 = u964[#u964] / Value_3 * (k25 - 1)
                                                    v15 = 1
                                                    dispatch11 = if k25 ~= 1 then 95 else 94
                                                else
                                                    u980[k25] = u980[k25] + -v1 * u950
                                                    dispatch11 = 96
                                                end
                                            elseif dispatch11 < 97 then
                                                if dispatch11 < 96 then
                                                    u980[k25] = u980[1] + v10
                                                    dispatch11 = 96
                                                else
                                                    v17 = u980[k25]
                                                    dispatch11 = if not (u964[#u964] < v17) then 98 else 97
                                                end
                                            elseif dispatch11 < 98 then
                                                u980[k25] = u980[k25] - u964[#u964]
                                                dispatch11 = 98
                                            else
                                                dispatch11 = if not (u980[k25] < 0) then 100 else 99
                                            end
                                        elseif dispatch11 < 106 then
                                            if dispatch11 < 100 then
                                                u980[k25] = u980[k25] + u964[#u964]
                                                dispatch11 = 100
                                            elseif dispatch11 < 105 then
                                                v17 = #u961
                                                local dispatchExit11 = nil

                                                for i30 = 1, v17 do
                                                    local dispatch12 = 101

                                                    while true do
                                                        if dispatch12 < 102 then
                                                            v20 = u980[k25]

                                                            if not (u964[i30] < v20) then
                                                                break
                                                            else
                                                                dispatch12 = 102
                                                            end
                                                        else
                                                            if not (dispatch12 < 103) then
                                                                v15 = i30
                                                                break
                                                            end

                                                            if not (u980[k25] < u964[i30 + 1]) then
                                                                break
                                                            else
                                                                dispatch12 = 103
                                                            end
                                                        end
                                                    end

                                                    if dispatchExit11 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit11 then end

                                                dispatch11 = 105
                                            else
                                                v16 = v15 + 1
                                                dispatch11 = if not (#u961 < v16) then 107 else 106
                                            end
                                        elseif dispatch11 < 108 then
                                            if dispatch11 < 107 then
                                                v16 = 1
                                                dispatch11 = 107
                                            else
                                                dispatch11 = if not (v15 <= #u957) then 109 else 108
                                            end
                                        else
                                            dispatch11 = if dispatch11 < 109 then
                                                if v15 ~= #u957 then 110 else 109
                                            else
                                                if v15 ~= #u957 + #u942 + 3 then 125 else 110
                                        end
                                    elseif dispatch11 < 124 then
                                        if dispatch11 < 117 then
                                            if dispatch11 < 113 then
                                                if dispatch11 < 111 then
                                                    v10 = TrackUtils.trackSag(u964, v15, v16, u980, k25, Config)
                                                    v9 = true
                                                    dispatch11 = if v15 == #u957 + #u942 + 3 then
                                                        114
                                                    else
                                                        111
                                                elseif dispatch11 < 112 then
                                                    dispatch11 = if v15 == #u957 then 113 else 112
                                                else
                                                    v9 = false
                                                    dispatch11 = 114
                                                end
                                            elseif dispatch11 < 115 then
                                                if dispatch11 < 114 then
                                                    v9 = true
                                                    dispatch11 = 114
                                                else
                                                    v8 = math.clamp(u950 / 2 + 0.5, 0, 1)
                                                    v7 = 0
                                                    dispatch11 = if not (v15 >= 1) then 118 else 115
                                                end
                                            elseif dispatch11 < 116 then
                                                dispatch11 = if not (v15 <= #u957 - 1) then 118 else 116
                                            else
                                                v6 = u964[v16] - u964[v15]
                                                dispatch11 = if not (v6 > 0.0001) then 118 else 117
                                            end
                                        elseif dispatch11 < 120 then
                                            if dispatch11 < 118 then
                                                v5 = (u980[k25] - u964[v15]) / v6
                                                v7 = u709[v15] * 4 * v5 * (1 - v5)
                                                dispatch11 = 118
                                            elseif dispatch11 < 119 then
                                                v20 = (CFrame.new(u961[v15].WorldPosition, u961[v16].WorldPosition))
                                                    * CFrame.new(0, 0, -u980[k25] + u964[v15])
                                                    * CFrame.Angles(3.141592653589793, 0, v3)
                                                new_5 = CFrame.new
                                                v23 = Value_6
                                                v24 = Value_4 + v7
                                                dispatch11 = if not v9 then 123 else 119
                                            else
                                                v26 = -v10
                                                dispatch11 = if v15 ~= #u957 + 1 then 121 else 120
                                            end
                                        elseif dispatch11 < 122 then
                                            if dispatch11 < 121 then
                                                v27 = 1 - v8
                                                dispatch11 = if v27 then 122 else 121
                                            else
                                                v27 = v8
                                                dispatch11 = 122
                                            end
                                        elseif dispatch11 < 123 then
                                            v25 = v26 * v27
                                            dispatch11 = if v25 then 124 else 123
                                        else
                                            v25 = 0
                                            dispatch11 = 124
                                        end
                                    elseif dispatch11 < 131 then
                                        if dispatch11 < 127 then
                                            if dispatch11 < 125 then
                                                table.insert(v12, v20 * (new_5(v23, v24 - v25, 0)))
                                                break
                                            else
                                                if not (dispatch11 < 126) then
                                                    v4 = (u980[k25] - u964[#u957])
                                                        / (u964[#u957 + 1] - u964[#u957])
                                                    table.insert(v12, (CFrame.new(HullNode.CFrame * CFrame.new(u697).Position, u725.WorldPosition)) * CFrame.Angles(0, 0, v3) * CFrame.new(-Value_6, -u721 * math.cos((3.141592653589793 + u734) * v4), u721 * math.sin((3.141592653589793 + u734) * v4)) * CFrame.Angles(-(3.141592653589793 + u734) * v4, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                    break
                                                end

                                                dispatch11 = if v15 ~= #u957 then 127 else 126
                                            end
                                        elseif dispatch11 < 129 then
                                            dispatch11 = if dispatch11 < 128 then
                                                if not (#u957 + 1 <= v15) then 134 else 128
                                            else
                                                if not (v15 < #u957 + #u942 + 2) then 134 else 129
                                        elseif dispatch11 < 130 then
                                            v17 = TrackUtils.trackSag(u964, v15, v16, u980, k25, Config)
                                            v18 = 1 - math.clamp(math.abs(u950) / 2, 0, 1)
                                            v19 = v15 - #u957
                                            v20 = 0
                                            dispatch11 = if not (v19 >= 1) then 133 else 130
                                        else
                                            dispatch11 = if not (v19 <= #u942 - 1) then 133 else 131
                                        end
                                    elseif dispatch11 < 134 then
                                        if dispatch11 < 132 then
                                            v21 = u964[v16] - u964[v15]
                                            dispatch11 = if not (v21 > 0.0001) then 133 else 132
                                        else
                                            if not (dispatch11 < 133) then
                                                table.insert(v12, (CFrame.new(u961[v15].WorldPosition, u961[v16].WorldPosition)) * CFrame.new(0, 0, -u980[k25] + u964[v15]) * CFrame.Angles(0, 3.141592653589793, -v3) * (CFrame.new(Value_6, Value_4 - v17 * v18 - v20, 0)))
                                                break
                                            end

                                            v23 = (u980[k25] - u964[v15]) / v21
                                            v20 = (u705[v19] + u705[v19 + 1]) * 0.5 * 4 * v23
                                                * (1 - v23)
                                            dispatch11 = 133
                                        end
                                    elseif dispatch11 < 136 then
                                        if not (dispatch11 < 135) then
                                            v17 = (u980[k25] - u964[#u957 + #u942 + 2])
                                                / (u964[#u957 + #u942 + 3]
                                                    - u964[#u957 + #u942 + 2])
                                            table.insert(v12, (CFrame.new((HullNode.CFrame * CFrame.new(u693)).Position, u723.WorldPosition)) * CFrame.Angles(0, 0, -v3) * CFrame.new(Value_6, u740 * math.cos(-u736 + (3.141592653589793 - u727 + u736) * v17), u740 * math.sin(-u736 + (3.141592653589793 - u727 + u736) * v17)) * CFrame.Angles(-u736 + (3.141592653589793 + u736 - u727) * v17, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        dispatch11 = if v15 ~= #u957 + #u942 + 2 then 136 else 135
                                    else
                                        if not (dispatch11 < 137) then
                                            v17 = 1
                                                - (u980[k25] - u964[#u957 + #u942 + 4])
                                                    / (u964[#u957 + #u942 + 5]
                                                        - u964[#u957 + #u942 + 4])
                                            table.insert(v12, (CFrame.new(u957[1].Position, u723.WorldPosition)) * CFrame.Angles(0, 0, -v3) * CFrame.new(Value_6, -u732 * math.cos(u727 * v17), u732 * math.sin(u727 * v17)) * CFrame.Angles(3.141592653589793 - u727 * v17, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v15 ~= #u957 + #u942 + 4 then
                                            break
                                        else
                                            dispatch11 = 137
                                        end
                                    end
                                end

                                if dispatchExit10 then
                                    break
                                end
                            end

                            dispatch = 139
                        elseif dispatch < 64 then
                            _next_6 = next
                            v5 = u957
                            v6 = nil
                            local dispatchExit8 = nil

                            for k23, i27 in _next_6, v5, v6 do
                                local dispatch9 = 61

                                while true do
                                    if not (dispatch9 < 62) then
                                        Position_16 = u961[k23].WorldCFrame:ToObjectSpace(u961[k23 + 1].WorldCFrame).Position
                                        break
                                    end

                                    if k23 == #u957 then
                                        break
                                    else
                                        dispatch9 = 62
                                    end
                                end

                                if dispatchExit8 then
                                    break
                                end
                            end

                            dispatch = 64
                        else
                            Position_10 = HullNode.CFrame:ToObjectSpace(u957[#u957].CFrame).Position
                            Position_11 = HullNode.CFrame:ToObjectSpace(u942[1].CFrame).Position
                            v6 = Position_10 - Position_11

                            TrackUtils.pyTh(v6.Y, v6.Z)

                            v7 = TrackUtils.pyTh(Position_11.Y + u738 - Position_10.Y, v6.Z)
                            v5 = TrackUtils.revPyTh(v7, u732)
                            u734 = math.asin((v6.Y - u738 + u732) / v5)
                            u669.Position = u697
                                + Vector3.new(0, u721 * math.cos(u734), -u721 * (math.sin(u734)))
                            Position_12 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position
                            Position_13 = HullNode.CFrame:ToObjectSpace(u957[1].CFrame).Position
                            Position_14 = HullNode.CFrame:ToObjectSpace(u942[#u942].CFrame).Position
                            v4 = Position_12 - Position_13
                            v8 = Position_12 - Position_14
                            v9 = u732 - u740
                            v10 = TrackUtils.pyTh(v4.Y, v4.Z)
                            u730 = TrackUtils.revPyTh(v10, v9)
                            u727 = 3.141592653589793 - math.acos(v4.Y / v10)
                                - math.acos(v9 / v10)
                            u671.Position = Position
                                + Vector3.new(0, u976 * math.cos(u727), u976 * (math.sin(u727)))
                            u665.Position = Vector3.new(Position_13.X, Position_12.Y - u740 * math.cos(u727), Position_12.Z - u740 * (math.sin(u727)))
                            v10 = TrackUtils.pyTh(Position_14.Y + u738 - Position_12.Y, v8.Z)
                            v9 = TrackUtils.revPyTh(v10, u740)
                            u736 = math.asin((v8.Y - u738 + u740) / v9)
                            u673.Position = Vector3.new(Position_13.X, Position_12.Y + u740 * math.cos(u736), Position_12.Z + u740 * (math.sin(u736)))
                            v10 = 0
                            _next_7 = next
                            v11 = u961
                            v13 = nil
                            local dispatchExit9 = nil

                            for k24, i28 in _next_7, v11, v13 do
                                local dispatch10 = 65

                                while true do
                                    if dispatch10 < 71 then
                                        if dispatch10 < 68 then
                                            if dispatch10 < 66 then
                                                dispatch10 = if not (k24 <= #u957) then 67 else 66
                                            elseif dispatch10 < 67 then
                                                i28.WorldPosition = u957[k24].Position
                                                Position_15 = i28.Position
                                                v17 = u968[k24]
                                                v18 = -u957[k24].Size.Y / 2
                                                    - Config.TrackThickness.Value / 2
                                                i28.Position = Position_15 + Vector3.new(v17, v18, 0)
                                                v10 = v10
                                                    + (i28.WorldPosition - u961[math.clamp(k24 - 1, 1, #u961)].WorldPosition).Magnitude
                                                dispatch10 = 76
                                            else
                                                dispatch10 = if k24 ~= #u957 + 1 then 69 else 68
                                            end
                                        elseif dispatch10 < 69 then
                                            v10 = v10 + (u721 * 3.141592653589793 + u734)
                                            dispatch10 = 76
                                        elseif dispatch10 < 70 then
                                            dispatch10 = if not (#u957 + 2 <= k24) then 72 else 70
                                        else
                                            v17 = #u957
                                            dispatch10 = if not (k24 <= v17 + #u942 + 2) then 72 else 71
                                        end
                                    elseif dispatch10 < 74 then
                                        if dispatch10 < 72 then
                                            v10 = v10
                                                + (i28.WorldPosition - u961[k24 - 1].WorldPosition).Magnitude
                                            dispatch10 = 76
                                        elseif dispatch10 < 73 then
                                            v17 = #u957
                                            dispatch10 = if k24 ~= v17 + #u942 + 3 then 74 else 73
                                        else
                                            v10 = v10 + u740 * (u736 + 3.141592653589793 - u727)
                                            dispatch10 = 76
                                        end
                                    elseif dispatch10 < 75 then
                                        v17 = #u957
                                        dispatch10 = if k24 ~= v17 + #u942 + 4 then 76 else 75
                                    else
                                        if not (dispatch10 < 76) then
                                            u964[k24] = v10
                                            break
                                        end

                                        v10 = v10 + u730
                                        dispatch10 = 76
                                    end
                                end

                                if dispatchExit9 then
                                    break
                                end
                            end

                            dispatch = 78
                        end
                    elseif dispatch < 142 then
                        if not (dispatch < 141) then
                            TrackUtils.OffScreen(u744, u746, u748, u750, u742, u972, u463)
                            return
                        end

                        TrackUtils.LQorDestroyed(u744, u746, u748, u750, u742, u32, u38, v)

                        return
                    else
                        if not (dispatch < 145) then
                            u16:Disconnect()
                            return
                        end

                        v2 = next
                        v12 = u15
                        v22 = nil
                        local dispatchExit12 = nil

                        for k26, i31 in v2, v12, v22 do
                            local dispatch13 = 143

                            while true do
                                i31:Disconnect()
                                break
                            end

                            if dispatchExit12 then
                                break
                            end
                        end

                        dispatch = 145
                    end
                end
            end)

            return nil
        end)
    end

    return nil
end

return v1
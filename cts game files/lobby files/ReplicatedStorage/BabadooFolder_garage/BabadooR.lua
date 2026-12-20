-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooR
-- Decompile time: 91.65 ms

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
            local u722 = 0
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u725 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u688 = {}
            local u716 = {}
            local u707 = {}
            local u731 = {}
            local u734 = {}
            local u737 = {}
            local u740 = {}
            local u702 = -u725 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u737, u740, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u716, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u688, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u702, 0)

                        table.insert(u707, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u716, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u688, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u702, 0)

                    table.insert(u707, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u716, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u688, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u702, 0)

                    table.insert(u707, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u716, i)
                end
            end

            table.sort(
                u688,
                function(a1, a2) -- Line: 56; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u688 do
                if v.Name ~= "Right" then
                    table.insert(u734, (u688[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u734, -(u688[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u707,
                function(a1, a2) -- Line: 72; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.WorldCFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            local RearWheel = v.RearWheel
            local u555 = Vector3.new(HullNode.CFrame:ToObjectSpace(u688[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u688[1].CFrame).Position
            local u559 = Vector3.new(HullNode.CFrame:ToObjectSpace(u688[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u688[#u688].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u688[#u688].CFrame)).Position.Z)
            local u531 = Instance.new("Attachment", HullNode)
            local u529 = Instance.new("Attachment", HullNode)

            table.insert(u707, u531)
            table.insert(u707, u529)

            local u533 = Instance.new("Attachment", HullNode)
            u533.Name = "testtest"

            table.insert(u707, u533)

            local u543 = Instance.new("Attachment", HullNode)
            table.insert(u707, u543)

            for k4, k5 in next, u688 do
                v2 = Instance.new("Attachment", u707[#u688 - (k4 - 1)].Parent)
                v2.Position = Vector3.new(0, -u702, 0)
                v2.Name = "TopAttach"

                table.insert(u707, v2)
            end

            local u561 = Instance.new("Attachment", HullNode)
            u561.Name = "haha"
            local X_3 = (HullNode.CFrame:ToObjectSpace(u688[1].CFrame)).Position.X
            local Y_3 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position.Y
            local v4 = (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z - 50
            u561.Position = Vector3.new(X_3, Y_3, v4)
            local u565 = Instance.new("Attachment", HullNode)
            u565.Name = "haha"
            u565.Position = u559 + Vector3.new(0, 0, -50)
            local u563 = Instance.new("Attachment", HullNode)
            u563.Name = "haha"
            u563.Position = Position + Vector3.new(0, 0, 50)
            local u567 = nil
            local u569 = nil
            local u573 = nil
            local u576 = (RearWheel.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u571 = u725 - Value_5 / 2
            local u580 = u571 - u576
            local u582, u584, u586, u588 = TrackEffects.ParticleDirt(u707[#u688], u707[#u707], u533, u707[1])
            local u578 = {}

            for k6, n in next, u707 do
                if k6 <= #u688 then
                    table.insert(u578, (TrackEffects.ParticleDust(n)))
                end
            end

            local u574 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u371 = {}
            local u499 = {}
            local u509 = {}
            local u373 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, m in _next_5, Children_3, Children_4 do
                if u7 or m.Name ~= "Wheel" then
                    table.insert(u371, m)
                    table.insert(u499, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u509, 0)

                    if not u7 and m:GetAttribute("WheelFollow") then
                        table.insert(u373, m)
                    end
                end
            end

            local X_4 = HullNode.CFrame:ToObjectSpace(u371[2].CFrame).Position.X
            local Value_9 = nil

            if not u7 then
                for k8, i5 in next, u373 do
                    if i5:FindFirstChild("ObjVal") then
                        Value_9 = i5.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 147
                -- upvalues: a1 (upval), k (upval), u45 (upval), TrackUtils (upval), HullNode (upval), u371 (val)
                -- upvalues: u7 (upval), v (upval), u373 (val), Value_9 (ref), LocalPlayer (upval), u509 (val)
                -- upvalues: u499 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u555 (ref), u688 (val), RearWheel (ref), Position (ref), u559 (ref)
                -- upvalues: u722 (ref), u725 (val), u716 (val), u16 (upval), u582 (val), u584 (val), u586 (val)
                -- upvalues: u588 (val), u578 (val), u574 (val), u707 (val), u569 (ref), u580 (ref), u543 (val)
                -- upvalues: u571 (ref), u567 (ref), u531 (ref), u702 (val), u529 (ref), u576 (ref), u573 (ref)
                -- upvalues: u533 (ref), u734 (val), u731 (val), u737 (val), u32 (upval), u38 (upval), Value_3 (upval)
                -- upvalues: u740 (val), Config (upval), Value_6 (upval), Value_4 (upval), u561 (ref), u565 (ref)
                -- upvalues: u563 (ref), u15 (upval)
                local Instance_2, Lifetime, Name, Parent, Position_10, Position_11, Position_12, Position_13,
                    Position_14, Position_8, Position_9, Size, Transparency, Value_10, _next, _next_2, _next_3,
                    _next_4, _next_5, _next_6, _next_7, _next_8, new_5, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
                    v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, wheelPosUpdate
                local dispatch = 0

                while true do
                    if dispatch < 26 then
                        if dispatch < 11 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    dispatch = if dispatch < 1 then
                                        if not a1:FindFirstChild("HullNode") then 129 else 1
                                    else
                                        if k ~= 1 then 3 else 2
                                elseif dispatch < 3 then
                                    u45 = TrackUtils.onScreen(HullNode)
                                    dispatch = 3
                                else
                                    dispatch = if not u45 then 128 else 4
                                end
                            elseif dispatch < 9 then
                                if dispatch < 5 then
                                    dispatch = if u371[1].Transparency ~= 1 then 9 else 5
                                else
                                    _next = next
                                    v11 = u371
                                    v19 = nil
                                    local dispatchExit = nil

                                    for k16, i15 in _next, v11, v19 do
                                        local dispatch2 = 6

                                        while true do
                                            if not (dispatch2 < 7) then
                                                i15.Transparency = 0
                                                break
                                            end

                                            if i15:GetAttribute("OrigTransp") == 1 then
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
                                v19 = u373
                                v20 = nil
                                local dispatchExit2 = nil
                                v1 = a1_2

                                for k17, i16 in _next_2, v19, v20 do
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
                                            dispatch3 = if not i16:FindFirstChild("ObjVal") then 14 else 13
                                        else
                                            Value_10 = i16.ObjVal.Value
                                            dispatch3 = if Value_10 then 15 else 14
                                        end
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 17
                            else
                                v2 = v2 / #u373
                                dispatch = 18
                            end
                        elseif dispatch < 22 then
                            dispatch = if dispatch < 21 then
                                if a1.Name ~= "Chassis" .. LocalPlayer.Name then 127 else 21
                            else
                                if shared.HQTracks.Value ~= true then 127 else 22
                        elseif dispatch < 23 then
                            dispatch = if u7 then 26 else 23
                        else
                            _next_3 = next
                            v19 = u371
                            v20 = nil
                            local dispatchExit3 = nil

                            for k18, i17 in _next_3, v19, v20 do
                                local dispatch4 = 24

                                while true do
                                    wheelPosUpdate = TrackUtils.wheelPosUpdate
                                    v4 = HullNode
                                    Name = v.Name
                                    v7 = u509[k18]
                                    u509[k18] = (wheelPosUpdate(k18, i17, v4, Name, u499, v2, v1, v7, Value_7, Value_8, u9, Value, Value_2, Value_5))
                                    break
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch = 26
                        end
                    elseif dispatch < 50 then
                        if dispatch < 30 then
                            if dispatch < 28 then
                                if dispatch < 27 then
                                    v11 = {}
                                    u555 = Vector3.new((HullNode.CFrame:ToObjectSpace(u688[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z)
                                    Position = HullNode.CFrame:ToObjectSpace(u688[1].CFrame).Position
                                    u559 = Vector3.new((HullNode.CFrame:ToObjectSpace(u688[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u688[#u688].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u688[#u688].CFrame)).Position.Z)
                                    _, _, v21 = HullNode.CFrame:ToOrientation()
                                    dispatch = if not u7 then 28 else 27
                                else
                                    v22 = TrackUtils.rotSpeedV5(HullNode, v.Name)
                                    dispatch = 29
                                end
                            elseif dispatch < 29 then
                                v22 = TrackUtils.rotSpeed(a1, u725, HullNode.CFrame:ToObjectSpace(u688[1].CFrame).X, u716, u16, v)
                                dispatch = 29
                            else
                                u722 = v22
                                dispatch = if shared.TrackParticles.Value ~= 1 then 44 else 30
                            end
                        elseif dispatch < 48 then
                            if dispatch < 44 then
                                u582.Rate = math.clamp(math.floor(-u722), 0, 20)
                                u584.Rate = math.clamp(math.floor(-u722), 0, 20)
                                u586.Rate = math.clamp(math.floor(u722), 0, 20)
                                u588.Rate = math.clamp(math.floor(u722), 0, 20)
                                _next_4 = next
                                v23 = u578
                                v24 = nil
                                local dispatchExit4 = nil

                                for k19, i18 in _next_4, v23, v24 do
                                    local dispatch5 = 31

                                    while true do
                                        if dispatch5 < 37 then
                                            if dispatch5 < 34 then
                                                if dispatch5 < 32 then
                                                    Parent = i18.Parent
                                                    v19 = RaycastParams.new()
                                                    v19.CollisionGroup = "2MAP"
                                                    v19.IgnoreWater = false
                                                    v4 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v19)
                                                    dispatch5 = if not v4 then 42 else 32
                                                elseif dispatch5 < 33 then
                                                    dispatch5 = if not u574[v4.Material] then 34 else 33
                                                else
                                                    Size = u574[v4.Material].Size
                                                    dispatch5 = if Size then 35 else 34
                                                end
                                            elseif dispatch5 < 35 then
                                                Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
                                                dispatch5 = 35
                                            elseif dispatch5 < 36 then
                                                dispatch5 = if not u574[v4.Material] then 37 else 36
                                            else
                                                Transparency = u574[v4.Material].Transparency
                                                dispatch5 = if Transparency then 38 else 37
                                            end
                                        elseif not (dispatch5 < 40) then
                                            if not (dispatch5 < 41) then
                                                if not (dispatch5 < 42) then
                                                    i18.Rate = 0
                                                    break
                                                end

                                                Instance_2 = v4.Instance
                                                v6 = ColorSequence.new({ColorSequenceKeypoint.new(0, Instance_2.Color), (ColorSequenceKeypoint.new(1, Instance_2.Color))})
                                                v7 = math.floor((math.abs((math.max(u722, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                                i18.Rate = math.clamp(v7, 0, 6)
                                                i18.Size = Size
                                                i18.Transparency = Transparency
                                                i18.Color = v6
                                                i18.Lifetime = Lifetime
                                                break
                                            end

                                            Lifetime = NumberRange.new(1, 1)
                                            dispatch5 = 41
                                        elseif dispatch5 < 38 then
                                            Transparency = NumberSequence.new({
                                                NumberSequenceKeypoint.new(0, 1),
                                                NumberSequenceKeypoint.new(0.1, 0.9),
                                                (NumberSequenceKeypoint.new(1, 1)),
                                            })
                                            dispatch5 = 38
                                        elseif dispatch5 < 39 then
                                            dispatch5 = if not u574[v4.Material] then 40 else 39
                                        else
                                            Lifetime = u574[v4.Material].Lifetime
                                            dispatch5 = if Lifetime then 41 else 40
                                        end
                                    end

                                    if dispatchExit4 then
                                        break
                                    end
                                end

                                dispatch = 44
                            else
                                _next_5 = next
                                v23 = u688
                                v24 = nil
                                local dispatchExit5 = nil

                                for k20, i19 in _next_5, v23, v24 do
                                    local dispatch6 = 45

                                    while true do
                                        if not (dispatch6 < 46) then
                                            Position_14 = u707[k20].WorldCFrame:ToObjectSpace(u707[k20 + 1].WorldCFrame).Position
                                            break
                                        end

                                        if k20 == #u688 then
                                            break
                                        else
                                            dispatch6 = 46
                                        end
                                    end

                                    if dispatchExit5 then
                                        break
                                    end
                                end

                                dispatch = 48
                            end
                        elseif dispatch < 49 then
                            Position_8 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position
                            Position_9 = HullNode.CFrame:ToObjectSpace(u688[1].CFrame).Position
                            Position_10 = HullNode.CFrame:ToObjectSpace(u688[#u688].CFrame).Position
                            v25 = Position_8 - Position_10
                            v3 = TrackUtils.pyTh(v25.Y, v25.Z)
                            u569 = TrackUtils.revPyTh(v3, u580)
                            v4 = (math.acos(v25.Y / v3)) - math.acos(u580 / v3)
                            dispatch = if not (v4 < 0) then 50 else 49
                        else
                            u543.Position = u559
                                + Vector3.new(0, 2 * u571 - u571 * math.cos(v4), -u571 * (math.sin(v4)))
                            dispatch = 51
                        end
                    elseif dispatch < 127 then
                        if not (dispatch < 69) then
                            if not (dispatch < 126) then
                                workspace:BulkMoveTo(u737, v11, Enum.BulkMoveMode.FireCFrameChanged)
                                return
                            end

                            v3 = v3 + u571 * 3.141592653589793
                            u731[#u688 * 2 + 5] = v3
                            _next_7 = next
                            v5 = u737
                            v6 = nil
                            local dispatchExit7 = nil

                            for k22, i21 in _next_7, v5, v6 do
                                local dispatch8 = 70

                                while true do
                                    if dispatch8 < 99 then
                                        if dispatch8 < 82 then
                                            if dispatch8 < 76 then
                                                if dispatch8 < 73 then
                                                    dispatch8 = if dispatch8 < 71 then
                                                        if v.Name ~= "Left" then 77 else 71
                                                    else
                                                        if dispatch8 < 72 then
                                                            if (u32:GetAttribute("Health")) <= 0 then 75 else 72
                                                        else
                                                            if not shared.zoomed then 76 else 73
                                                elseif dispatch8 < 74 then
                                                    dispatch8 = if not shared.zoomed.Value then
                                                        76
                                                    else
                                                        74
                                                elseif dispatch8 < 75 then
                                                    dispatch8 = if a1.Name
                                                        ~= "Chassis" .. LocalPlayer.Name then
                                                        76
                                                    else
                                                        75
                                                else
                                                    i21.Transparency = 1
                                                    dispatch8 = 84
                                                end
                                            elseif not (dispatch8 < 79) then
                                                dispatch8 = if dispatch8 < 80 then
                                                    if not shared.zoomed then 83 else 80
                                                else
                                                    if dispatch8 < 81 then
                                                        if not shared.zoomed.Value then 83 else 81
                                                    else
                                                        if a1.Name
                                                            ~= "Chassis" .. LocalPlayer.Name then
                                                            83
                                                        else
                                                            82
                                            elseif dispatch8 < 77 then
                                                i21.Transparency = 0
                                                dispatch8 = 84
                                            else
                                                dispatch8 = if dispatch8 < 78 then
                                                    if v.Name ~= "Right" then 84 else 78
                                                else
                                                    if (u38:GetAttribute("Health")) <= 0 then 82 else 79
                                            end
                                        elseif dispatch8 < 88 then
                                            if dispatch8 < 85 then
                                                if dispatch8 < 83 then
                                                    i21.Transparency = 1
                                                    dispatch8 = 84
                                                elseif dispatch8 < 84 then
                                                    i21.Transparency = 0
                                                    dispatch8 = 84
                                                else
                                                    v3 = u731[#u731] / Value_3 * (k22 - 1)
                                                    v8 = 1
                                                    dispatch8 = if k22 ~= 1 then 86 else 85
                                                end
                                            elseif dispatch8 < 86 then
                                                u740[k22] = u740[k22] + -v1 * u722
                                                dispatch8 = 87
                                            elseif dispatch8 < 87 then
                                                u740[k22] = u740[1] + v3
                                                dispatch8 = 87
                                            else
                                                v10 = u740[k22]
                                                dispatch8 = if not (u731[#u731] < v10) then 89 else 88
                                            end
                                        elseif dispatch8 < 91 then
                                            if dispatch8 < 89 then
                                                u740[k22] = u740[k22] - u731[#u731]
                                                dispatch8 = 89
                                            elseif dispatch8 < 90 then
                                                dispatch8 = if not (u740[k22] < 0) then 91 else 90
                                            else
                                                u740[k22] = u740[k22] + u731[#u731]
                                                dispatch8 = 91
                                            end
                                        elseif dispatch8 < 97 then
                                            if dispatch8 < 96 then
                                                v10 = #u707
                                                local dispatchExit8 = nil

                                                for i22 = 1, v10 do
                                                    local dispatch9 = 92

                                                    while true do
                                                        if dispatch9 < 93 then
                                                            v13 = u740[k22]

                                                            if not (u731[i22] < v13) then
                                                                break
                                                            else
                                                                dispatch9 = 93
                                                            end
                                                        else
                                                            if not (dispatch9 < 94) then
                                                                v8 = i22
                                                                break
                                                            end

                                                            if not (u740[k22] < u731[i22 + 1]) then
                                                                break
                                                            else
                                                                dispatch9 = 94
                                                            end
                                                        end
                                                    end

                                                    if dispatchExit8 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit8 then end

                                                dispatch8 = 96
                                            else
                                                v9 = v8 + 1
                                                dispatch8 = if not (#u707 < v9) then 98 else 97
                                            end
                                        elseif dispatch8 < 98 then
                                            v9 = 1
                                            dispatch8 = 98
                                        else
                                            dispatch8 = if not (v8 <= #u688 + 1) then 110 else 99
                                        end
                                    elseif dispatch8 < 112 then
                                        if dispatch8 < 105 then
                                            if dispatch8 < 102 then
                                                if dispatch8 < 100 then
                                                    dispatch8 = if v8 == #u688 then 110 else 100
                                                elseif dispatch8 < 101 then
                                                    v3 = TrackUtils.trackSag(u731, v8, v9, u740, k22, Config)
                                                    dispatch8 = if v8 == #u688 + 1 then 102 else 101
                                                else
                                                    v25 = false
                                                    dispatch8 = 103
                                                end
                                            elseif dispatch8 < 103 then
                                                v25 = true
                                                dispatch8 = 103
                                            elseif dispatch8 < 104 then
                                                v24 = math.clamp(u722 / 2 + 0.5, 0, 1)
                                                v13 = (CFrame.new(u707[v8].WorldPosition, u707[v9].WorldPosition))
                                                    * CFrame.new(0, 0, -u740[k22] + u731[v8])
                                                    * CFrame.Angles(3.141592653589793, 0, v21)
                                                new_5 = CFrame.new
                                                v14 = Value_6
                                                v15 = Value_4
                                                dispatch8 = if not v25 then 108 else 104
                                            else
                                                v17 = -v3
                                                dispatch8 = if v8 ~= #u688 + 1 then 106 else 105
                                            end
                                        elseif dispatch8 < 108 then
                                            if dispatch8 < 106 then
                                                v18 = 1 - v24
                                                dispatch8 = if v18 then 107 else 106
                                            elseif dispatch8 < 107 then
                                                v18 = v24
                                                dispatch8 = 107
                                            else
                                                v16 = v17 * v18
                                                dispatch8 = if v16 then 109 else 108
                                            end
                                        elseif dispatch8 < 110 then
                                            if not (dispatch8 < 109) then
                                                table.insert(v11, v13 * (new_5(v14, v15 - v16, 0)))
                                                break
                                            end

                                            v16 = 0
                                            dispatch8 = 109
                                        else
                                            if not (dispatch8 < 111) then
                                                v23 = (u740[k22] - u731[#u688])
                                                    / (u731[#u688 + 1] - u731[#u688])
                                                table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u559).Position, u561.WorldPosition)) * CFrame.Angles(0, 0, v21) * CFrame.new(-Value_6, -u571 * math.cos(u567 * v23), u571 * math.sin(u567 * v23)) * CFrame.Angles(-u567 * v23, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            end

                                            dispatch8 = if v8 ~= #u688 then 112 else 111
                                        end
                                    elseif dispatch8 < 118 then
                                        if dispatch8 < 115 then
                                            if dispatch8 < 113 then
                                                dispatch8 = if v8 ~= #u688 + 2 then 114 else 113
                                            elseif dispatch8 < 114 then
                                                v22 = (u740[k22] - u731[#u688 + 2])
                                                    / (u731[#u688 + 3] - u731[#u688 + 2])
                                                table.insert(v11, (CFrame.new((HullNode.CFrame * CFrame.new(u555)).Position, u561.WorldPosition)) * CFrame.Angles(0, 0, v21) * CFrame.new(-Value_6, -u576 * math.cos(u567 + (3.141592653589793 - u567 + u573) * v22), u576 * math.sin(u567 + (3.141592653589793 - u567 + u573) * v22)) * CFrame.Angles(-u567 - (3.141592653589793 - u567 + u573) * v22, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch8 = if v8 ~= #u688 + 3 then 116 else 115
                                            end
                                        elseif dispatch8 < 116 then
                                            table.insert(v11, (CFrame.new(u707[v8].WorldPosition, u707[v9].WorldPosition)) * CFrame.new(0, 0, -u740[k22] + u731[v8]) * CFrame.Angles(0, 3.141592653589793, -v21) * (CFrame.new(Value_6, Value_4, 0)))
                                            break
                                        elseif dispatch8 < 117 then
                                            dispatch8 = if v8 ~= #u688 + 4 then 120 else 117
                                        else
                                            v10 = 1
                                                - (u740[k22] - u731[#u688 + 4])
                                                    / (u731[#u688 + 5] - u731[#u688 + 4])
                                            dispatch8 = if not (v4 < 0) then 119 else 118
                                        end
                                    elseif dispatch8 < 121 then
                                        if dispatch8 < 119 then
                                            table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u559).Position, u565.WorldPosition)) * CFrame.Angles(0, 0, v21) * CFrame.new(-Value_6, 2 * u571 - u571 * math.cos(v4 * v10), -u571 * math.sin(v4 * v10)) * CFrame.Angles(v4 * v10, 3.141592653589793, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        elseif dispatch8 < 120 then
                                            table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u559).Position, u565.WorldPosition)) * CFrame.Angles(0, 0, v21) * CFrame.new(-Value_6, u571 * math.cos(v4 * v10), u571 * math.sin(v4 * v10)) * CFrame.Angles(v4 * v10, 3.141592653589793, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        else
                                            dispatch8 = if not (#u688 + 4 < v8) then 123 else 121
                                        end
                                    elseif dispatch8 < 123 then
                                        if not (dispatch8 < 122) then
                                            v10 = TrackUtils.trackSag(u731, v8, v9, u740, k22, Config)
                                            v12 = 1 - (math.clamp(math.abs(u722) / 2, 0, 1))

                                            table.insert(v11, (CFrame.new(u707[v8].WorldPosition, u707[v9].WorldPosition)) * CFrame.new(0, 0, -u740[k22] + u731[v8]) * CFrame.Angles(0, 3.141592653589793, -v21) * (CFrame.new(Value_6, Value_4 - v10 * v12, 0)))
                                            break
                                        end

                                        dispatch8 = if not (v8 < #u688 * 2 + 4) then 123 else 122
                                    else
                                        if not (dispatch8 < 124) then
                                            v10 = 1
                                                - (u740[k22] - u731[#u688 * 2 + 4])
                                                    / (u731[#u688 * 2 + 5]
                                                        - u731[#u688 * 2 + 4])
                                            table.insert(v11, (CFrame.new(u688[1].Position, u563.WorldPosition)) * CFrame.Angles(0, 0, -v21) * CFrame.new(Value_6, u571 * math.sin(3.141592653589793 * v10 - 1.5707963267948966), u571 * math.cos(3.141592653589793 * v10 - 1.5707963267948966)) * CFrame.Angles(3.141592653589793 - 3.141592653589793 * v10, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v8 ~= #u688 * 2 + 4 then
                                            break
                                        else
                                            dispatch8 = 124
                                        end
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch = 126
                        elseif dispatch < 51 then
                            u543.Position = u559
                                + Vector3.new(0, u571 * math.cos(v4), u571 * (math.sin(v4)))
                            dispatch = 51
                        else
                            u567 = 3.141592653589793 - math.acos(v25.Y / v3)
                                - math.acos(u580 / v3)
                            u531.Position = u559
                                + Vector3.new(0, u702 * math.cos(u567), -u702 * (math.sin(u567)))
                            u529.Position = Vector3.new(Position_9.X, Position_8.Y - u576 * math.cos(u567), Position_8.Z + u576 * (math.sin(u567)))
                            v3 = TrackUtils.pyTh(Position_10.Y + u571 - Position_8.Y, v25.Z)
                            v24 = TrackUtils.revPyTh(v3, u576)
                            u573 = math.asin((v25.Y - u571 + u576) / v24)
                            u533.Position = Vector3.new(Position_9.X, Position_8.Y + u576 * math.cos(u573), Position_8.Z - u576 * (math.sin(u573)))
                            v3 = 0
                            _next_6 = next
                            v5 = u707
                            v6 = nil
                            local dispatchExit6 = nil

                            for k21, i20 in _next_6, v5, v6 do
                                local dispatch7 = 52

                                while true do
                                    if dispatch7 < 60 then
                                        if dispatch7 < 56 then
                                            if dispatch7 < 54 then
                                                if dispatch7 < 53 then
                                                    dispatch7 = if not (k21 <= #u688) then 54 else 53
                                                else
                                                    i20.WorldPosition = u688[k21].Position
                                                    Position_11 = i20.Position
                                                    v10 = u734[k21]
                                                    i20.Position = Position_11
                                                        + Vector3.new(v10, u702, 0)
                                                    v3 = v3
                                                        + (i20.WorldPosition - u707[math.clamp(k21 - 1, 1, #u707)].WorldPosition).Magnitude
                                                    dispatch7 = 67
                                                end
                                            elseif dispatch7 < 55 then
                                                dispatch7 = if k21 ~= #u688 + 1 then 56 else 55
                                            else
                                                v3 = v3 + u571 * u567
                                                dispatch7 = 67
                                            end
                                        elseif dispatch7 < 58 then
                                            if dispatch7 < 57 then
                                                dispatch7 = if k21 ~= #u688 + 2 then 58 else 57
                                            else
                                                v3 = v3 + u569
                                                dispatch7 = 67
                                            end
                                        elseif dispatch7 < 59 then
                                            dispatch7 = if k21 ~= #u688 + 3 then 60 else 59
                                        else
                                            v3 = v3 + u576 * (u573 + 3.141592653589793 - u567)
                                            dispatch7 = 67
                                        end
                                    elseif dispatch7 < 64 then
                                        if dispatch7 < 62 then
                                            if dispatch7 < 61 then
                                                dispatch7 = if k21 ~= #u688 + 4 then 62 else 61
                                            else
                                                v3 = v3
                                                    + (u707[k21 - 1].WorldPosition - i20.WorldPosition).Magnitude
                                                dispatch7 = 67
                                            end
                                        elseif dispatch7 < 63 then
                                            dispatch7 = if k21 ~= #u688 + 5 then 64 else 63
                                        else
                                            i20.WorldPosition = u688[#u688].Position
                                            Position_12 = i20.Position
                                            v10 = u734[#u688]
                                            v12 = -u702
                                            i20.Position = Position_12 + Vector3.new(v10, v12, 0)
                                            v3 = v3 + u571 * math.abs(v4)
                                            dispatch7 = 67
                                        end
                                    elseif dispatch7 < 66 then
                                        dispatch7 = if dispatch7 < 65 then
                                            if not (#u688 + 6 <= k21) then 67 else 65
                                        else
                                            if not (k21 <= #u688 * 2 + 4) then 67 else 66
                                    else
                                        if not (dispatch7 < 67) then
                                            u731[k21] = v3
                                            break
                                        end

                                        i20.WorldPosition = u688[#u688 * 2 + 5 - k21].Position
                                        Position_13 = i20.Position
                                        v10 = u734[#u688 * 2 + 5 - k21]
                                        v12 = -u702
                                        i20.Position = Position_13 + Vector3.new(v10, v12, 0)
                                        v3 = v3
                                            + (i20.WorldPosition - u707[k21 - 1].WorldPosition).Magnitude
                                        dispatch7 = 67
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch = 69
                        end
                    elseif dispatch < 129 then
                        if not (dispatch < 128) then
                            TrackUtils.OffScreen(u582, u584, u586, u588, u578, u737, u371)
                            return
                        end

                        TrackUtils.LQorDestroyed(u582, u584, u586, u588, u578, u32, u38, v)

                        return
                    else
                        if not (dispatch < 132) then
                            u16:Disconnect()
                            return
                        end

                        _next_8 = next
                        v11 = u15
                        v19 = nil
                        local dispatchExit9 = nil

                        for k23, i23 in _next_8, v11, v19 do
                            local dispatch10 = 130

                            while true do
                                i23:Disconnect()
                                break
                            end

                            if dispatchExit9 then
                                break
                            end
                        end

                        dispatch = 132
                    end
                end
            end)

            return nil
        end)
    end

    return nil
end

return v1
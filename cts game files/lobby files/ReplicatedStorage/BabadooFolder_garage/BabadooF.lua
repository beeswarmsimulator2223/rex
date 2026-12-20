-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooF
-- Decompile time: 98.90 ms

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
            local u714 = 0
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u717 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u680 = {}
            local u708 = {}
            local u699 = {}
            local u723 = {}
            local u726 = {}
            local u729 = {}
            local u733 = {}
            local u694 = -u717 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u729, u733, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u708, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u680, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u694, 0)

                        table.insert(u699, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u708, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u680, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u694, 0)

                    table.insert(u699, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u708, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u680, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u694, 0)

                    table.insert(u699, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u708, i)
                end
            end

            table.sort(
                u680,
                function(a1_2, a2) -- Line: 56; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u680 do
                if v.Name ~= "Right" then
                    table.insert(u726, (u680[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u726, -(u680[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u699,
                function(a1_2, a2) -- Line: 72; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.WorldCFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            for k4, k5 in next, u680 do
                v2 = Instance.new("Attachment", u699[#u680 - (k4 - 1)].Parent)
                v2.Position = Vector3.new(0, -u694, 0)

                table.insert(u699, v2)
            end

            local u526 = Instance.new("Attachment", HullNode)
            table.insert(u699, u526)

            local FrontWheel = v.FrontWheel
            local u552 = Vector3.new(HullNode.CFrame:ToObjectSpace(u680[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u680[1].CFrame).Position
            local u556 = Vector3.new(HullNode.CFrame:ToObjectSpace(u680[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u680[#u680].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u680[#u680].CFrame)).Position.Z)
            local u532 = Instance.new("Attachment", HullNode)
            local u528 = Instance.new("Attachment", HullNode)
            local u534 = Instance.new("Attachment", HullNode)

            table.insert(u699, u534)
            table.insert(u699, u528)
            table.insert(u699, u532)

            u532.Name = "lastAttach"
            local u558 = Instance.new("Attachment", HullNode)
            u558.Name = "haha"
            u558.Position = u556 + Vector3.new(0, 0, -50)
            local u562 = Instance.new("Attachment", HullNode)
            u562.Name = "haha"
            u562.Position = Position + Vector3.new(0, 0, 50)
            local u560 = Instance.new("Attachment", HullNode)
            u560.Name = "haha"
            local X_3 = HullNode.CFrame:ToObjectSpace(u680[1].CFrame).Position.X
            local Y_3 = (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Y
            local v4 = (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50
            u560.Position = Vector3.new(X_3, Y_3, v4)
            local u564 = nil
            local u566 = nil
            local u571 = nil
            local u575 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u568 = u717 - Value_5 / 2
            local u577 = u568 - u575
            local ParticleDirt = TrackEffects.ParticleDirt
            local v5 = u699[#u680]
            local v6 = u699[#u680 + 1]
            local u579, u581, u583, u585 = ParticleDirt(v5, u534, v6, u699[1])
            local u573 = {}

            for k6, n in next, u699 do
                if k6 <= #u680 then
                    table.insert(u573, (TrackEffects.ParticleDust(n)))
                end
            end

            local u569 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u368 = {}
            local u496 = {}
            local u506 = {}
            local u370 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, m in _next_5, Children_3, Children_4 do
                if u7 or m.Name ~= "Wheel" then
                    table.insert(u368, m)
                    table.insert(u496, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u506, 0)

                    if not u7 and m:GetAttribute("WheelFollow") then
                        table.insert(u370, m)
                    end
                end
            end

            local X_4 = HullNode.CFrame:ToObjectSpace(u368[2].CFrame).Position.X
            local Value_9 = nil

            if not u7 then
                for k8, i5 in next, u370 do
                    if i5:FindFirstChild("ObjVal") then
                        Value_9 = i5.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 146
                -- upvalues: a1 (upval), k (upval), u45 (upval), TrackUtils (upval), HullNode (upval), u368 (val)
                -- upvalues: u7 (upval), v (upval), u370 (val), Value_9 (ref), LocalPlayer (upval), u506 (val)
                -- upvalues: u496 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u552 (ref), u680 (val), FrontWheel (ref), Position (ref), u556 (ref)
                -- upvalues: u714 (ref), u717 (val), u708 (val), u16 (upval), u579 (val), u581 (val), u583 (val)
                -- upvalues: u585 (val), u573 (val), u569 (val), u699 (val), u566 (ref), u577 (ref), u526 (val)
                -- upvalues: u568 (ref), u564 (ref), u532 (ref), u694 (val), u528 (ref), u575 (ref), u571 (ref)
                -- upvalues: u534 (ref), u726 (val), u723 (val), u729 (val), u32 (upval), u38 (upval), Value_3 (upval)
                -- upvalues: u733 (val), Config (upval), Value_6 (upval), Value_4 (upval), u558 (ref), u562 (ref)
                -- upvalues: u560 (ref), u15 (upval)
                local Instance_2, Lifetime, Name, Parent, Position_10, Position_11, Position_12, Position_13,
                    Position_8, Position_9, Size, Transparency, Value_10, _next, _next_2, _next_3, _next_4, _next_5,
                    _next_6, _next_7, _next_8, new_18, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
                    v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, wheelPosUpdate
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
                                    dispatch = if u368[1].Transparency ~= 1 then 9 else 5
                                else
                                    _next = next
                                    v11 = u368
                                    v19 = nil
                                    local dispatchExit = nil

                                    for k16, i14 in _next, v11, v19 do
                                        local dispatch2 = 6

                                        while true do
                                            if not (dispatch2 < 7) then
                                                i14.Transparency = 0
                                                break
                                            end

                                            if i14:GetAttribute("OrigTransp") == 1 then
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
                                v19 = u370
                                v20 = nil
                                local dispatchExit2 = nil
                                v1 = a1_2

                                for k17, i15 in _next_2, v19, v20 do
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
                                            dispatch3 = if not i15:FindFirstChild("ObjVal") then 14 else 13
                                        else
                                            Value_10 = i15.ObjVal.Value
                                            dispatch3 = if Value_10 then 15 else 14
                                        end
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 17
                            else
                                v2 = v2 / #u370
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
                            v19 = u368
                            v20 = nil
                            local dispatchExit3 = nil

                            for k18, i16 in _next_3, v19, v20 do
                                local dispatch4 = 24

                                while true do
                                    wheelPosUpdate = TrackUtils.wheelPosUpdate
                                    v4 = HullNode
                                    Name = v.Name
                                    v7 = u506[k18]
                                    u506[k18] = (wheelPosUpdate(k18, i16, v4, Name, u496, v2, v1, v7, Value_7, Value_8, u9, Value, Value_2, Value_5))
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
                                    u552 = Vector3.new((HullNode.CFrame:ToObjectSpace(u680[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
                                    Position = HullNode.CFrame:ToObjectSpace(u680[1].CFrame).Position
                                    u556 = Vector3.new((HullNode.CFrame:ToObjectSpace(u680[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u680[#u680].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u680[#u680].CFrame)).Position.Z)
                                    _, _, v21 = HullNode.CFrame:ToOrientation()
                                    dispatch = if not u7 then 28 else 27
                                else
                                    v22 = TrackUtils.rotSpeedV5(HullNode, v.Name)
                                    dispatch = 29
                                end
                            elseif dispatch < 29 then
                                v22 = TrackUtils.rotSpeed(a1, u717, HullNode.CFrame:ToObjectSpace(u680[1].CFrame).X, u708, u16, v)
                                dispatch = 29
                            else
                                u714 = v22
                                dispatch = if shared.TrackParticles.Value ~= 1 then 44 else 30
                            end
                        elseif dispatch < 48 then
                            if dispatch < 44 then
                                u579.Rate = math.clamp(math.floor(-u714), 0, 20)
                                u581.Rate = math.clamp(math.floor(-u714), 0, 20)
                                u583.Rate = math.clamp(math.floor(u714), 0, 20)
                                u585.Rate = math.clamp(math.floor(u714), 0, 20)
                                _next_4 = next
                                v23 = u573
                                v24 = nil
                                local dispatchExit4 = nil

                                for k19, i17 in _next_4, v23, v24 do
                                    local dispatch5 = 31

                                    while true do
                                        if dispatch5 < 37 then
                                            if dispatch5 < 34 then
                                                if dispatch5 < 32 then
                                                    Parent = i17.Parent
                                                    v19 = RaycastParams.new()
                                                    v19.CollisionGroup = "2MAP"
                                                    v19.IgnoreWater = false
                                                    v4 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v19)
                                                    dispatch5 = if not v4 then 42 else 32
                                                elseif dispatch5 < 33 then
                                                    dispatch5 = if not u569[v4.Material] then 34 else 33
                                                else
                                                    Size = u569[v4.Material].Size
                                                    dispatch5 = if Size then 35 else 34
                                                end
                                            elseif dispatch5 < 35 then
                                                Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
                                                dispatch5 = 35
                                            elseif dispatch5 < 36 then
                                                dispatch5 = if not u569[v4.Material] then 37 else 36
                                            else
                                                Transparency = u569[v4.Material].Transparency
                                                dispatch5 = if Transparency then 38 else 37
                                            end
                                        elseif not (dispatch5 < 40) then
                                            if not (dispatch5 < 41) then
                                                if not (dispatch5 < 42) then
                                                    i17.Rate = 0
                                                    break
                                                end

                                                Instance_2 = v4.Instance
                                                v6 = ColorSequence.new({ColorSequenceKeypoint.new(0, Instance_2.Color), (ColorSequenceKeypoint.new(1, Instance_2.Color))})
                                                v7 = math.floor((math.abs((math.max(u714, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                                i17.Rate = math.clamp(v7, 0, 6)
                                                i17.Size = Size
                                                i17.Transparency = Transparency
                                                i17.Color = v6
                                                i17.Lifetime = Lifetime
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
                                            dispatch5 = if not u569[v4.Material] then 40 else 39
                                        else
                                            Lifetime = u569[v4.Material].Lifetime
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
                                v23 = u680
                                v24 = nil
                                local dispatchExit5 = nil

                                for k20, i18 in _next_5, v23, v24 do
                                    local dispatch6 = 45

                                    while true do
                                        if not (dispatch6 < 46) then
                                            Position_13 = u699[k20].WorldCFrame:ToObjectSpace(u699[k20 + 1].WorldCFrame).Position
                                            break
                                        end

                                        if k20 == #u680 then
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
                            Position_8 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position
                            Position_9 = HullNode.CFrame:ToObjectSpace(u680[1].CFrame).Position
                            v24 = Position_8 - Position_9
                            v25 = TrackUtils.pyTh(v24.Y, v24.Z)
                            u566 = TrackUtils.revPyTh(v25, u577)
                            v3 = (math.acos(v24.Y / v25)) - math.acos(u577 / v25)
                            dispatch = if not (v3 < 0) then 50 else 49
                        else
                            u526.Position = Position
                                + Vector3.new(0, 2 * u568 - u568 * math.cos(v3), u568 * (math.sin(v3)))
                            dispatch = 51
                        end
                    elseif dispatch < 127 then
                        if not (dispatch < 70) then
                            if not (dispatch < 126) then
                                workspace:BulkMoveTo(u729, v11, Enum.BulkMoveMode.FireCFrameChanged)
                                return
                            end

                            v4 = v4 + u568 * u564
                            u723[#u680 * 2 + 5] = v4
                            _next_7 = next
                            v5 = u729
                            v6 = nil
                            local dispatchExit7 = nil

                            for k22, i20 in _next_7, v5, v6 do
                                local dispatch8 = 71

                                while true do
                                    if dispatch8 < 100 then
                                        if dispatch8 < 83 then
                                            if dispatch8 < 77 then
                                                if dispatch8 < 74 then
                                                    dispatch8 = if dispatch8 < 72 then
                                                        if v.Name ~= "Left" then 78 else 72
                                                    else
                                                        if dispatch8 < 73 then
                                                            if (u32:GetAttribute("Health")) <= 0 then 76 else 73
                                                        else
                                                            if not shared.zoomed then 77 else 74
                                                elseif dispatch8 < 75 then
                                                    dispatch8 = if not shared.zoomed.Value then
                                                        77
                                                    else
                                                        75
                                                elseif dispatch8 < 76 then
                                                    dispatch8 = if a1.Name
                                                        ~= "Chassis" .. LocalPlayer.Name then
                                                        77
                                                    else
                                                        76
                                                else
                                                    i20.Transparency = 1
                                                    dispatch8 = 85
                                                end
                                            elseif not (dispatch8 < 80) then
                                                dispatch8 = if dispatch8 < 81 then
                                                    if not shared.zoomed then 84 else 81
                                                else
                                                    if dispatch8 < 82 then
                                                        if not shared.zoomed.Value then 84 else 82
                                                    else
                                                        if a1.Name
                                                            ~= "Chassis" .. LocalPlayer.Name then
                                                            84
                                                        else
                                                            83
                                            elseif dispatch8 < 78 then
                                                i20.Transparency = 0
                                                dispatch8 = 85
                                            else
                                                dispatch8 = if dispatch8 < 79 then
                                                    if v.Name ~= "Right" then 85 else 79
                                                else
                                                    if (u38:GetAttribute("Health")) <= 0 then 83 else 80
                                            end
                                        elseif dispatch8 < 89 then
                                            if dispatch8 < 86 then
                                                if dispatch8 < 84 then
                                                    i20.Transparency = 1
                                                    dispatch8 = 85
                                                elseif dispatch8 < 85 then
                                                    i20.Transparency = 0
                                                    dispatch8 = 85
                                                else
                                                    v4 = u723[#u723] / Value_3 * (k22 - 1)
                                                    v8 = 1
                                                    dispatch8 = if k22 ~= 1 then 87 else 86
                                                end
                                            elseif dispatch8 < 87 then
                                                u733[k22] = u733[k22] + -v1 * u714
                                                dispatch8 = 88
                                            elseif dispatch8 < 88 then
                                                u733[k22] = u733[1] + v4
                                                dispatch8 = 88
                                            else
                                                v10 = u733[k22]
                                                dispatch8 = if not (u723[#u723] < v10) then 90 else 89
                                            end
                                        elseif dispatch8 < 92 then
                                            if dispatch8 < 90 then
                                                u733[k22] = u733[k22] - u723[#u723]
                                                dispatch8 = 90
                                            elseif dispatch8 < 91 then
                                                dispatch8 = if not (u733[k22] < 0) then 92 else 91
                                            else
                                                u733[k22] = u733[k22] + u723[#u723]
                                                dispatch8 = 92
                                            end
                                        elseif dispatch8 < 98 then
                                            if dispatch8 < 97 then
                                                v10 = #u699
                                                local dispatchExit8 = nil

                                                for i21 = 1, v10 do
                                                    local dispatch9 = 93

                                                    while true do
                                                        if dispatch9 < 94 then
                                                            v13 = u733[k22]

                                                            if not (u723[i21] < v13) then
                                                                break
                                                            else
                                                                dispatch9 = 94
                                                            end
                                                        else
                                                            if not (dispatch9 < 95) then
                                                                v8 = i21
                                                                break
                                                            end

                                                            if not (u733[k22] < u723[i21 + 1]) then
                                                                break
                                                            else
                                                                dispatch9 = 95
                                                            end
                                                        end
                                                    end

                                                    if dispatchExit8 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit8 then end

                                                dispatch8 = 97
                                            else
                                                v9 = v8 + 1
                                                dispatch8 = if not (#u699 < v9) then 99 else 98
                                            end
                                        elseif dispatch8 < 99 then
                                            v9 = 1
                                            dispatch8 = 99
                                        else
                                            dispatch8 = if v8 < #u680 then 101 else 100
                                        end
                                    elseif dispatch8 < 112 then
                                        if dispatch8 < 106 then
                                            if dispatch8 < 103 then
                                                if dispatch8 < 101 then
                                                    dispatch8 = if v8 ~= #u680 * 2 + 3 then 111 else 101
                                                elseif dispatch8 < 102 then
                                                    v4 = TrackUtils.trackSag(u723, v8, v9, u733, k22, Config)
                                                    dispatch8 = if v8 == #u680 * 2 + 3 then 103 else 102
                                                else
                                                    v25 = false
                                                    dispatch8 = 104
                                                end
                                            elseif dispatch8 < 104 then
                                                v25 = true
                                                dispatch8 = 104
                                            elseif dispatch8 < 105 then
                                                v24 = math.clamp(u714 / 2 + 0.5, 0, 1)
                                                v13 = (CFrame.new(u699[v8].WorldPosition, u699[v9].WorldPosition))
                                                    * CFrame.new(0, 0, -u733[k22] + u723[v8])
                                                    * CFrame.Angles(3.141592653589793, 0, v21)
                                                new_18 = CFrame.new
                                                v14 = Value_6
                                                v15 = Value_4
                                                dispatch8 = if not v25 then 109 else 105
                                            else
                                                v17 = -v4
                                                dispatch8 = if v8 ~= #u680 + 1 then 107 else 106
                                            end
                                        elseif dispatch8 < 109 then
                                            if dispatch8 < 107 then
                                                v18 = 1 - v24
                                                dispatch8 = if v18 then 108 else 107
                                            elseif dispatch8 < 108 then
                                                v18 = v24
                                                dispatch8 = 108
                                            else
                                                v16 = v17 * v18
                                                dispatch8 = if v16 then 110 else 109
                                            end
                                        elseif dispatch8 < 110 then
                                            v16 = 0
                                            dispatch8 = 110
                                        elseif dispatch8 < 111 then
                                            table.insert(v11, v13 * (new_18(v14, v15 - v16, 0)))
                                            break
                                        else
                                            dispatch8 = if v8 ~= #u680 then 113 else 112
                                        end
                                    elseif dispatch8 < 118 then
                                        if dispatch8 < 115 then
                                            if dispatch8 < 113 then
                                                v23 = (u733[k22] - u723[#u680])
                                                    / (u723[#u680 + 1] - u723[#u680])
                                                table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u556).Position, u558.WorldPosition)) * CFrame.Angles(0, 0, v21) * CFrame.new(-Value_6, -u568 * math.cos(3.141592653589793 * v23), u568 * math.sin(3.141592653589793 * v23)) * CFrame.Angles(-3.141592653589793 * v23, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch8 = if dispatch8 < 114 then
                                                    if not (#u680 < v8) then 115 else 114
                                                else
                                                    if v8 <= #u680 * 2 - 1 then 116 else 115
                                            end
                                        elseif dispatch8 < 116 then
                                            dispatch8 = if v8 ~= #u680 * 2 + 1 then 117 else 116
                                        elseif dispatch8 < 117 then
                                            v22 = TrackUtils.trackSag(u723, v8, v9, u733, k22, Config)
                                            v10 = 1 - (math.clamp(math.abs(u714) / 2, 0, 1))

                                            table.insert(v11, (CFrame.new(u699[v8].WorldPosition, u699[v9].WorldPosition)) * CFrame.new(0, 0, -u733[k22] + u723[v8]) * CFrame.Angles(0, 3.141592653589793, -v21) * (CFrame.new(Value_6, Value_4 - v22 * v10, 0)))
                                            break
                                        else
                                            dispatch8 = if v8 ~= #u680 * 2 then 121 else 118
                                        end
                                    elseif dispatch8 < 121 then
                                        if not (dispatch8 < 119) then
                                            if not (dispatch8 < 120) then
                                                table.insert(v11, (CFrame.new(u680[1].Position, u562.WorldPosition)) * CFrame.Angles(0, 0, -v21) * CFrame.new(Value_6, u568 * math.cos(v3 * v10), u568 * math.sin(v3 * v10)) * CFrame.Angles(v3 * v10, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            end

                                            table.insert(v11, (CFrame.new(u680[1].Position, u562.WorldPosition)) * CFrame.Angles(0, 0, -v21) * CFrame.new(Value_6, 2 * u568 - u568 * math.cos(v3 * v10), -u568 * math.sin(v3 * v10)) * CFrame.Angles(v3 * v10, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        v10 = (u733[k22] - u723[#u680 * 2])
                                            / (u723[#u680 * 2 + 1] - u723[#u680 * 2])
                                        dispatch8 = if not (v3 < 0) then 120 else 119
                                    elseif dispatch8 < 123 then
                                        if not (dispatch8 < 122) then
                                            v10 = (u733[k22] - u723[#u680 * 2 + 2])
                                                / (u723[#u680 * 2 + 3] - u723[#u680 * 2 + 2])
                                            table.insert(v11, (CFrame.new((HullNode.CFrame * CFrame.new(u552)).Position, u560.WorldPosition)) * CFrame.Angles(0, 0, -v21) * CFrame.new(Value_6, u575 * math.cos(-u571 + (3.141592653589793 - u564 + u571) * v10), u575 * math.sin(-u571 + (3.141592653589793 - u564 + u571) * v10)) * CFrame.Angles(-u571 + (3.141592653589793 + u571 - u564) * v10, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        dispatch8 = if v8 ~= #u680 * 2 + 2 then 123 else 122
                                    else
                                        if not (dispatch8 < 124) then
                                            v10 = 1
                                                - (u733[k22] - u723[#u680 * 2 + 4])
                                                    / (u723[#u680 * 2 + 5]
                                                        - u723[#u680 * 2 + 4])
                                            table.insert(v11, (CFrame.new(u680[1].Position, u560.WorldPosition)) * CFrame.Angles(0, 0, -v21) * CFrame.new(Value_6, -u568 * math.cos(u564 * v10), u568 * math.sin(u564 * v10)) * CFrame.Angles(3.141592653589793 - u564 * v10, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v8 ~= #u680 * 2 + 4 then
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
                            u526.Position = Position
                                + Vector3.new(0, u568 * math.cos(v3), -u568 * (math.sin(v3)))
                            dispatch = 51
                        else
                            u564 = 3.141592653589793 - math.acos(v24.Y / v25)
                                - math.acos(u577 / v25)
                            u532.Position = Position
                                + Vector3.new(0, u694 * math.cos(u564), u694 * (math.sin(u564)))
                            u528.Position = Vector3.new(Position_9.X, Position_8.Y - u575 * math.cos(u564), Position_8.Z - u575 * (math.sin(u564)))
                            v25 = TrackUtils.pyTh(Position_9.Y + u568 - Position_8.Y, v24.Z)
                            v4 = TrackUtils.revPyTh(v25, u575)
                            u571 = math.asin((v24.Y - u568 + u575) / v4)
                            u534.Position = Vector3.new(Position_9.X, Position_8.Y + u575 * math.cos(u571), Position_8.Z + u575 * (math.sin(u571)))
                            v4 = 0
                            _next_6 = next
                            v5 = u699
                            v6 = nil
                            local dispatchExit6 = nil

                            for k21, i19 in _next_6, v5, v6 do
                                local dispatch7 = 52

                                while true do
                                    if dispatch7 < 60 then
                                        if not (dispatch7 < 56) then
                                            dispatch7 = if dispatch7 < 58 then
                                                if dispatch7 < 57 then
                                                    if not (#u680 + 1 < k21) then 58 else 57
                                                else
                                                    if k21 <= #u680 * 2 then 59 else 58
                                            else
                                                if dispatch7 < 59 then
                                                    if k21 ~= #u680 * 2 + 2 then 62 else 59
                                                else
                                                    if k21 == #u680 * 2 + 2 then 61 else 60
                                        elseif dispatch7 < 54 then
                                            if dispatch7 < 53 then
                                                dispatch7 = if not (k21 <= #u680) then 54 else 53
                                            else
                                                i19.WorldPosition = u680[k21].Position
                                                Position_10 = i19.Position
                                                v10 = u726[k21]
                                                i19.Position = Position_10 + Vector3.new(v10, u694, 0)
                                                v4 = v4
                                                    + (i19.WorldPosition - u699[math.clamp(k21 - 1, 1, #u699)].WorldPosition).Magnitude
                                                dispatch7 = 68
                                            end
                                        elseif dispatch7 < 55 then
                                            dispatch7 = if k21 ~= #u680 + 1 then 56 else 55
                                        else
                                            i19.WorldPosition = u680[#u680].Position
                                            Position_11 = i19.Position
                                            v10 = u726[#u680]
                                            v12 = -u694
                                            i19.Position = Position_11 + Vector3.new(v10, v12, 0)
                                            v4 = v4 + u568 * 3.141592653589793
                                            dispatch7 = 68
                                        end
                                    elseif dispatch7 < 64 then
                                        if dispatch7 < 62 then
                                            if dispatch7 < 61 then
                                                i19.WorldPosition = u680[#u680 * 2 + 1 - k21].Position
                                                Position_12 = i19.Position
                                                v10 = u726[#u680 * 2 + 1 - k21]
                                                v12 = -u694
                                                i19.Position = Position_12 + Vector3.new(v10, v12, 0)
                                                dispatch7 = 61
                                            else
                                                v4 = v4
                                                    + (u699[k21 - 1].WorldPosition - i19.WorldPosition).Magnitude
                                                dispatch7 = 68
                                            end
                                        elseif dispatch7 < 63 then
                                            dispatch7 = if k21 ~= #u680 * 2 + 1 then 64 else 63
                                        else
                                            v4 = v4 + u568 * math.abs(v3)
                                            dispatch7 = 68
                                        end
                                    elseif dispatch7 < 66 then
                                        if dispatch7 < 65 then
                                            dispatch7 = if k21 ~= #u680 * 2 + 3 then 66 else 65
                                        else
                                            v4 = v4 + u575 * (u571 + 3.141592653589793 - u564)
                                            dispatch7 = 68
                                        end
                                    elseif dispatch7 < 67 then
                                        dispatch7 = if k21 ~= #u680 * 2 + 4 then 68 else 67
                                    else
                                        if not (dispatch7 < 68) then
                                            u723[k21] = v4
                                            break
                                        end

                                        v4 = v4 + u566
                                        dispatch7 = 68
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch = 70
                        end
                    elseif dispatch < 129 then
                        if not (dispatch < 128) then
                            TrackUtils.OffScreen(u579, u581, u583, u585, u573, u729, u368)
                            return
                        end

                        TrackUtils.LQorDestroyed(u579, u581, u583, u585, u573, u32, u38, v)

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

                        for k23, i22 in _next_8, v11, v19 do
                            local dispatch10 = 130

                            while true do
                                i22:Disconnect()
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
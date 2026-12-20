-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooFR
-- Decompile time: 138.06 ms

local v1 = {}
local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
local TrackUtils = require(script.Parent.TrackUtils)
local TrackEffects = require(script.Parent.TrackEffects)

function v1.createBaba(a1)
    -- Line: 8
    -- upvalues: TrackUtils (val), RunService (val), TrackEffects (val), LocalPlayer (val)
    local u7 = workspace:GetAttribute("UseQhassisV5") == true
    local u9 = RaycastParams.new()
    u9.ExcludeInstances = {a1}
    u9.RespectCanCollide = true
    u9.IgnoreWater = true
    local u15 = {}
    local u16 = nil

    if not a1 then
        return
    end

    local HullNode = a1:WaitForChild("HullNode")
    local Config = a1.Hull[a1.HullStr.Value].Config
    local Value = Config.SpringLength.Value
    local Value_2 = Config.SpringLengthOffset.Value
    local u35 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u41 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks.Value
    local Value_4 = Config.TracksOffsetAbs.Value
    local Value_5 = Config.TrackThickness.Value
    local u48 = true
    local u49 = 0
    local u50 = 0
    local IdealTrackLength = Config:FindFirstChild("IdealTrackLength")
    local _next = next
    local Children, Children_2 = a1.WheelsFolder:GetChildren()

    for k, v in _next, Children, Children_2 do
        local Value_6 = Config.TracksOffset.Value

        if v.Name == "Right" then
            Value_6 = -Value_6
        end

        task.defer(function()
            -- Line: 41
            -- upvalues: TrackUtils (upval), v (val), u7 (val), Config (val), IdealTrackLength (ref), u15 (val)
            -- upvalues: RunService (upval), u48 (ref), a1 (val), Value_3 (val), HullNode (val), Value_5 (val)
            -- upvalues: TrackEffects (upval), u16 (ref), k (val), LocalPlayer (upval), u9 (val), Value (val)
            -- upvalues: Value_2 (val), u50 (ref), u35 (val), u41 (val), Value_6 (ref), Value_4 (val), u49 (ref)
            local v1, v2
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u895 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u860 = {}
            local u888 = {}
            local u879 = {}
            local u905 = {}
            local u909 = {}
            local u912 = {}
            local u917 = {}
            local u874 = -u895 + Config.TrackThickness.Value / 2

            if not IdealTrackLength then
                IdealTrackLength = Instance.new("NumberValue")
                IdealTrackLength.Name = "IdealTrackLength"
                IdealTrackLength.Parent = Config
                local u44 = false

                table.insert(
                    u15,
                    (RunService.Heartbeat:Connect(function()
                        -- Line: 58
                        -- upvalues: u44 (ref), u48 (upval), u905 (val), IdealTrackLength (upval)
                        if not u44 and u48 and u905 and #u905 > 0 then
                            IdealTrackLength.Value = u905[#u905]
                            u44 = true
                        end
                    end))
                )
            end

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u912, u917, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u888, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u860, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u874, 0)

                        table.insert(u879, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u888, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u860, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u874, 0)

                    table.insert(u879, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u888, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u860, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u874, 0)

                    table.insert(u879, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u888, i)
                end
            end

            table.sort(
                u860,
                function(a1_2, a2) -- Line: 81; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u860 do
                if v.Name ~= "Right" then
                    table.insert(u909, (u860[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u909, -(u860[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u879,
                function(a1_2, a2) -- Line: 97; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.WorldCFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            local RearWheel = v.RearWheel
            local FrontWheel = v.FrontWheel
            local u717 = Vector3.new(HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local u719 = Vector3.new(HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position
            local u723 = Vector3.new(HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u860[#u860].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u860[#u860].CFrame)).Position.Z)
            local u689 = Instance.new("Attachment", HullNode)
            local u685 = Instance.new("Attachment", HullNode)

            table.insert(u879, u689)
            table.insert(u879, u685)

            local u691 = Instance.new("Attachment", HullNode)
            u691.Name = "testtest"

            table.insert(u879, u691)

            local u699 = Instance.new("Attachment", HullNode)
            table.insert(u879, u699)

            for k4, k5 in next, u860 do
                v2 = Instance.new("Attachment", u879[#u860 - (k4 - 1)].Parent)
                v2.Position = Vector3.new(0, -u874, 0)

                table.insert(u879, v2)
            end

            local u725 = Instance.new("Attachment", HullNode)
            table.insert(u879, u725)

            local u693 = Instance.new("Attachment", HullNode)
            local u687 = Instance.new("Attachment", HullNode)
            local u695 = Instance.new("Attachment", HullNode)

            table.insert(u879, u695)
            table.insert(u879, u687)
            table.insert(u879, u693)

            u693.Name = "lastAttach"
            local u727 = Instance.new("Attachment", HullNode)
            u727.Name = "haha"
            local X_4 = HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position.X
            local Y_4 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position.Y
            local v4 = (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z - 50
            u727.Position = Vector3.new(X_4, Y_4, v4)
            local u729 = Instance.new("Attachment", HullNode)
            u729.Name = "haha"
            local X_5 = HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position.X
            local Y_5 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y
            v4 = (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50
            u729.Position = Vector3.new(X_5, Y_5, v4)
            local u731 = Instance.new("Attachment", HullNode)
            u731.Name = "haha"
            u731.Position = u723 + Vector3.new(0, 0, -50)
            local u733 = Instance.new("Attachment", HullNode)
            u733.Name = "haha"
            u733.Position = Position + Vector3.new(0, 0, 50)
            local u735 = nil
            local u737 = nil
            local u739 = nil
            local u741 = nil
            local u745 = nil
            local u747 = nil
            local u751 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u743 = u895 - Value_5 / 2
            local u749 = (RearWheel.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u753 = u743 - u749
            local u755, u757, u759, u761 = TrackEffects.ParticleDirt(u879[#u860], u695, u691, u879[1])
            local u763 = {}

            for k6, n in next, u879 do
                if k6 <= #u860 then
                    table.insert(u763, (TrackEffects.ParticleDust(n)))
                end
            end

            local u764 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u497 = {}
            local u655 = {}
            local u665 = {}
            local u499 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, m in _next_5, Children_3, Children_4 do
                if u7 or m.Name ~= "Wheel" then
                    table.insert(u497, m)
                    table.insert(u655, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u665, 0)

                    if not u7 and m:GetAttribute("WheelFollow") then
                        table.insert(u499, m)
                    end
                end
            end

            local X_6 = HullNode.CFrame:ToObjectSpace(u497[2].CFrame).Position.X
            local Value_9 = nil

            if not u7 then
                for k8, i5 in next, u499 do
                    if i5:FindFirstChild("ObjVal") then
                        Value_9 = i5.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 189
                -- upvalues: a1 (upval), k (upval), u48 (upval), TrackUtils (upval), HullNode (upval), u497 (val)
                -- upvalues: u7 (upval), v (upval), u499 (val), Value_9 (ref), LocalPlayer (upval), u665 (val)
                -- upvalues: u655 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u717 (ref), u860 (val), FrontWheel (ref), u719 (ref), RearWheel (ref)
                -- upvalues: Position (ref), u723 (ref), u50 (upval), u895 (val), u888 (val), u16 (upval), u755 (val)
                -- upvalues: u757 (val), u759 (val), u761 (val), u763 (val), u764 (val), u879 (val), u739 (ref)
                -- upvalues: u753 (ref), u699 (val), u743 (ref), u735 (ref), u689 (ref), u874 (val), u685 (ref)
                -- upvalues: u749 (ref), u745 (ref), u691 (ref), u751 (ref), u741 (ref), u725 (val), u737 (ref)
                -- upvalues: u693 (ref), u687 (ref), u747 (ref), u695 (ref), u909 (val), u905 (val), u912 (val)
                -- upvalues: u35 (upval), u41 (upval), Value_3 (upval), u917 (val), Config (upval), Value_6 (upval)
                -- upvalues: Value_4 (upval), u727 (ref), u731 (ref), u733 (ref), u729 (ref), u49 (upval), u15 (upval)
                local Instance_2, Lifetime, Name, Parent, Position_11, Position_12, Position_13, Position_14, Size,
                    Transparency, _next, _next_2, _next_3, _next_4, _next_5, _next_6, _next_7, new_5, v1, v2, v3, v4,
                    v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24,
                    v25, v26, wheelPosUpdate
                local dispatch = 0

                while true do
                    if dispatch < 28 then
                        if dispatch < 17 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    dispatch = if dispatch < 1 then
                                        if not a1:FindFirstChild("HullNode") then 150 else 1
                                    else
                                        if k ~= 1 then 3 else 2
                                elseif dispatch < 3 then
                                    u48 = TrackUtils.onScreen(HullNode)
                                    dispatch = 3
                                else
                                    dispatch = if not u48 then 148 else 4
                                end
                            elseif dispatch < 9 then
                                if dispatch < 5 then
                                    dispatch = if u497[1].Transparency ~= 1 then 9 else 5
                                else
                                    _next = next
                                    v11 = u497
                                    v19 = nil
                                    local dispatchExit = nil

                                    for k15, i13 in _next, v11, v19 do
                                        local dispatch2 = 6

                                        while true do
                                            if not (dispatch2 < 7) then
                                                i13.Transparency = 0
                                                break
                                            end

                                            if i13:GetAttribute("OrigTransp") == 1 then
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
                            elseif dispatch < 11 then
                                v2 = TrackUtils.rotSpeedV5(HullNode, v.Name)
                                v1 = a1_2
                                dispatch = 18
                            else
                                v2 = 0
                                _next_2 = next
                                v19 = u499
                                v21 = nil
                                local dispatchExit2 = nil
                                v1 = a1_2

                                for k16, i14 in _next_2, v19, v21 do
                                    local dispatch3 = 12

                                    while true do
                                        if not (dispatch3 < 14) then
                                            if not (dispatch3 < 15) then
                                                v2 = v2
                                                    + v24.CFrame:vectorToObjectSpace(v24.AssemblyAngularVelocity).X
                                                        * v24.Size.Y
                                                        / 2
                                                break
                                            end

                                            v24 = Value_9
                                            dispatch3 = 15
                                        elseif dispatch3 < 13 then
                                            dispatch3 = if not i14:FindFirstChild("ObjVal") then 14 else 13
                                        else
                                            v24 = i14.ObjVal.Value
                                            dispatch3 = if v24 then 15 else 14
                                        end
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 17
                            end
                        elseif dispatch < 21 then
                            if not (dispatch < 19) then
                                dispatch = if dispatch < 20 then
                                    if shared.HQTracks.Value == true then 22 else 20
                                else
                                    if a1.Name ~= "Chassis" .. LocalPlayer.Name then 147 else 21
                            elseif dispatch < 18 then
                                v2 = v2 / #u499
                                dispatch = 18
                            else
                                dispatch = if not shared.RenderTracks.Value then 20 else 19
                            end
                        elseif dispatch < 23 then
                            dispatch = if dispatch < 22 then
                                if shared.HQTracks.Value ~= true then 147 else 22
                            else
                                if u7 then 26 else 23
                        elseif dispatch < 26 then
                            _next_3 = next
                            v19 = u497
                            v21 = nil
                            local dispatchExit3 = nil

                            for k17, i15 in _next_3, v19, v21 do
                                local dispatch4 = 24

                                while true do
                                    wheelPosUpdate = TrackUtils.wheelPosUpdate
                                    v4 = HullNode
                                    Name = v.Name
                                    v8 = u665[k17]
                                    u665[k17] = (wheelPosUpdate(k17, i15, v4, Name, u655, v2, v1, v8, Value_7, Value_8, u9, Value, Value_2, Value_5))
                                    break
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch = 26
                        elseif dispatch < 27 then
                            v11 = {}
                            u717 = Vector3.new((HullNode.CFrame:ToObjectSpace(u860[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
                            u719 = Vector3.new((HullNode.CFrame:ToObjectSpace(u860[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z)
                            Position = HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position
                            u723 = Vector3.new((HullNode.CFrame:ToObjectSpace(u860[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u860[#u860].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u860[#u860].CFrame)).Position.Z)
                            _, _, v22 = HullNode.CFrame:ToOrientation()
                            dispatch = if not u7 then 28 else 27
                        else
                            v23 = TrackUtils.rotSpeedV5(HullNode, v.Name)
                            dispatch = 29
                        end
                    elseif dispatch < 53 then
                        if dispatch < 48 then
                            if dispatch < 30 then
                                if dispatch < 29 then
                                    v23 = TrackUtils.rotSpeed(a1, u895, HullNode.CFrame:ToObjectSpace(u860[1].CFrame).X, u888, u16, v)
                                    dispatch = 29
                                else
                                    u50 = v23
                                    dispatch = if shared.TrackParticles.Value ~= 1 then 44 else 30
                                end
                            elseif dispatch < 44 then
                                u755.Rate = math.clamp(math.floor(-u50), 0, 20)
                                u757.Rate = math.clamp(math.floor(-u50), 0, 20)
                                u759.Rate = math.clamp(math.floor(u50), 0, 20)
                                u761.Rate = math.clamp(math.floor(u50), 0, 20)
                                _next_4 = next
                                v24 = u763
                                v25 = nil
                                local dispatchExit4 = nil

                                for k18, i16 in _next_4, v24, v25 do
                                    local dispatch5 = 31

                                    while true do
                                        if dispatch5 < 37 then
                                            if dispatch5 < 34 then
                                                if dispatch5 < 32 then
                                                    Parent = i16.Parent
                                                    v19 = RaycastParams.new()
                                                    v19.CollisionGroup = "2MAP"
                                                    v19.IgnoreWater = false
                                                    v4 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v19)
                                                    dispatch5 = if not v4 then 42 else 32
                                                elseif dispatch5 < 33 then
                                                    dispatch5 = if not u764[v4.Material] then 34 else 33
                                                else
                                                    Size = u764[v4.Material].Size
                                                    dispatch5 = if Size then 35 else 34
                                                end
                                            elseif dispatch5 < 35 then
                                                Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
                                                dispatch5 = 35
                                            elseif dispatch5 < 36 then
                                                dispatch5 = if not u764[v4.Material] then 37 else 36
                                            else
                                                Transparency = u764[v4.Material].Transparency
                                                dispatch5 = if Transparency then 38 else 37
                                            end
                                        elseif not (dispatch5 < 40) then
                                            if not (dispatch5 < 41) then
                                                if not (dispatch5 < 42) then
                                                    i16.Rate = 0
                                                    break
                                                end

                                                Instance_2 = v4.Instance
                                                v6 = ColorSequence.new({ColorSequenceKeypoint.new(0, Instance_2.Color), (ColorSequenceKeypoint.new(1, Instance_2.Color))})
                                                v8 = math.floor((math.abs((math.max(u50, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                                i16.Rate = math.clamp(v8, 0, 6)
                                                i16.Size = Size
                                                i16.Transparency = Transparency
                                                i16.Color = v6
                                                i16.Lifetime = Lifetime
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
                                            dispatch5 = if not u764[v4.Material] then 40 else 39
                                        else
                                            Lifetime = u764[v4.Material].Lifetime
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
                                v24 = u860
                                v25 = nil
                                local dispatchExit5 = nil

                                for k19, i17 in _next_5, v24, v25 do
                                    local dispatch6 = 45

                                    while true do
                                        if not (dispatch6 < 46) then
                                            v4 = u879[k19].WorldCFrame:ToObjectSpace(u879[k19 + 1].WorldCFrame).Position
                                            break
                                        end

                                        if k19 == #u860 then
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
                        elseif dispatch < 50 then
                            if dispatch < 49 then
                                Position_11 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position
                                Position_12 = HullNode.CFrame:ToObjectSpace(u860[1].CFrame).Position
                                Position_13 = HullNode.CFrame:ToObjectSpace(u860[#u860].CFrame).Position
                                v26 = Position_11 - Position_13
                                v3 = TrackUtils.pyTh(v26.Y, v26.Z)
                                u739 = TrackUtils.revPyTh(v3, u753)
                                v4 = (math.acos(v26.Y / v3)) - math.acos(u753 / v3)
                                dispatch = if not (v4 < 0) then 50 else 49
                            else
                                u699.Position = u723
                                    + Vector3.new(0, 2 * u743 - u743 * math.cos(v4), -u743 * (math.sin(v4)))
                                dispatch = 51
                            end
                        elseif dispatch < 51 then
                            u699.Position = u723
                                + Vector3.new(0, u743 * math.cos(v4), u743 * (math.sin(v4)))
                            dispatch = 51
                        elseif dispatch < 52 then
                            u735 = 3.141592653589793 - math.acos(v26.Y / v3)
                                - math.acos(u753 / v3)
                            u689.Position = u723
                                + Vector3.new(0, u874 * math.cos(u735), -u874 * (math.sin(u735)))
                            u685.Position = Vector3.new(Position_12.X, Position_11.Y - u749 * math.cos(u735), Position_11.Z + u749 * (math.sin(u735)))
                            v3 = TrackUtils.pyTh(Position_13.Y + u743 - Position_11.Y, v26.Z)
                            v25 = TrackUtils.revPyTh(v3, u749)
                            u745 = math.asin((v26.Y - u743 + u749) / v25)
                            u691.Position = Vector3.new(Position_12.X, Position_11.Y + u749 * math.cos(u745), Position_11.Z - u749 * (math.sin(u745)))
                            Position_14 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position
                            v26 = Position_14 - Position_12
                            v25 = u743 - u751
                            v23 = TrackUtils.pyTh(v26.Y, v26.Z)
                            u741 = TrackUtils.revPyTh(v23, v25)
                            v5 = (math.acos(v26.Y / v23)) - math.acos(v25 / v23)
                            dispatch = if not (v5 < 0) then 53 else 52
                        else
                            u725.Position = Position
                                + Vector3.new(0, 2 * u743 - u743 * math.cos(v5), u743 * (math.sin(v5)))
                            dispatch = 54
                        end
                    elseif dispatch < 147 then
                        if dispatch < 80 then
                            if dispatch < 54 then
                                u725.Position = Position
                                    + Vector3.new(0, u743 * math.cos(v5), -u743 * (math.sin(v5)))
                                dispatch = 54
                            else
                                u737 = 3.141592653589793 - math.acos(v26.Y / v23)
                                    - math.acos(v25 / v23)
                                u693.Position = Position
                                    + Vector3.new(0, u874 * math.cos(u737), u874 * (math.sin(u737)))
                                u687.Position = Vector3.new(Position_12.X, Position_14.Y - u751 * math.cos(u737), Position_14.Z - u751 * (math.sin(u737)))
                                v25 = TrackUtils.pyTh(Position_12.Y + u743 - Position_14.Y, v26.Z)
                                v23 = TrackUtils.revPyTh(v25, u751)
                                u747 = math.asin((v26.Y - u743 + u751) / v23)
                                u695.Position = Vector3.new(Position_12.X, Position_14.Y + u751 * math.cos(u747), Position_14.Z + u751 * (math.sin(u747)))
                                v3 = 0
                                _next_6 = next
                                v6 = u879
                                v7 = nil
                                local dispatchExit6 = nil

                                for k20, i18 in _next_6, v6, v7 do
                                    local dispatch7 = 55

                                    while true do
                                        if dispatch7 < 67 then
                                            if dispatch7 < 61 then
                                                if dispatch7 < 58 then
                                                    if dispatch7 < 56 then
                                                        dispatch7 = if not (k20 <= #u860) then 57 else 56
                                                    elseif dispatch7 < 57 then
                                                        i18.WorldPosition = u860[k20].Position
                                                        v9 = i18.Position
                                                        v12 = u909[k20]
                                                        i18.Position = v9 + Vector3.new(v12, u874, 0)
                                                        v3 = v3
                                                            + (i18.WorldPosition - u879[math.clamp(k20 - 1, 1, #u879)].WorldPosition).Magnitude
                                                        dispatch7 = 78
                                                    else
                                                        dispatch7 = if k20 ~= #u860 + 1 then 59 else 58
                                                    end
                                                elseif dispatch7 < 59 then
                                                    v3 = v3 + u743 * u735
                                                    dispatch7 = 78
                                                elseif dispatch7 < 60 then
                                                    dispatch7 = if k20 ~= #u860 + 2 then 61 else 60
                                                else
                                                    v3 = v3 + u739
                                                    dispatch7 = 78
                                                end
                                            elseif dispatch7 < 64 then
                                                if dispatch7 < 62 then
                                                    dispatch7 = if k20 ~= #u860 + 3 then 63 else 62
                                                elseif dispatch7 < 63 then
                                                    v3 = v3 + u749 * (u745 + 3.141592653589793 - u735)
                                                    dispatch7 = 78
                                                else
                                                    dispatch7 = if k20 ~= #u860 + 4 then 65 else 64
                                                end
                                            elseif dispatch7 < 65 then
                                                v3 = v3
                                                    + (u879[k20 - 1].WorldPosition - i18.WorldPosition).Magnitude
                                                dispatch7 = 78
                                            elseif dispatch7 < 66 then
                                                dispatch7 = if k20 ~= #u860 + 5 then 67 else 66
                                            else
                                                i18.WorldPosition = u860[#u860].Position
                                                v9 = i18.Position
                                                v12 = u909[#u860]
                                                v13 = -u874
                                                i18.Position = v9 + Vector3.new(v12, v13, 0)
                                                v3 = v3 + u743 * math.abs(v4)
                                                dispatch7 = 78
                                            end
                                        elseif dispatch7 < 73 then
                                            if dispatch7 < 70 then
                                                if dispatch7 < 68 then
                                                    dispatch7 = if not (#u860 + 6 <= k20) then 70 else 68
                                                elseif dispatch7 < 69 then
                                                    dispatch7 = if not (k20 <= #u860 * 2 + 4) then
                                                        70
                                                    else
                                                        69
                                                else
                                                    i18.WorldPosition = u860[#u860 * 2 + 5 - k20].Position
                                                    v9 = i18.Position
                                                    v12 = u909[#u860 * 2 + 5 - k20]
                                                    v13 = -u874
                                                    i18.Position = v9 + Vector3.new(v12, v13, 0)
                                                    v3 = v3
                                                        + (i18.WorldPosition - u879[k20 - 1].WorldPosition).Magnitude
                                                    dispatch7 = 78
                                                end
                                            elseif dispatch7 < 71 then
                                                dispatch7 = if k20 ~= #u860 * 2 + 5 then 72 else 71
                                            elseif dispatch7 < 72 then
                                                v3 = v3 + u743 * math.abs(v5)
                                                dispatch7 = 78
                                            else
                                                dispatch7 = if k20 ~= #u860 * 2 + 6 then 74 else 73
                                            end
                                        elseif dispatch7 < 76 then
                                            if dispatch7 < 74 then
                                                v3 = v3
                                                    + (u879[k20 - 1].WorldPosition - i18.WorldPosition).Magnitude
                                                dispatch7 = 78
                                            elseif dispatch7 < 75 then
                                                dispatch7 = if k20 ~= #u860 * 2 + 7 then 76 else 75
                                            else
                                                v3 = v3 + u751 * (u747 + 3.141592653589793 - u737)
                                                dispatch7 = 78
                                            end
                                        elseif dispatch7 < 77 then
                                            dispatch7 = if k20 ~= #u860 * 2 + 8 then 78 else 77
                                        else
                                            if not (dispatch7 < 78) then
                                                u905[k20] = v3
                                                break
                                            end

                                            v3 = v3 + u741
                                            dispatch7 = 78
                                        end
                                    end

                                    if dispatchExit6 then
                                        break
                                    end
                                end

                                dispatch = 80
                            end
                        elseif dispatch < 146 then
                            v3 = v3 + u743 * u737
                            u905[#u860 * 2 + 9] = v3
                            _next_7 = next
                            v6 = u912
                            v7 = nil
                            local dispatchExit7 = nil

                            for k21, i19 in _next_7, v6, v7 do
                                local dispatch8 = 81

                                while true do
                                    if dispatch8 < 115 then
                                        if dispatch8 < 96 then
                                            if dispatch8 < 88 then
                                                if dispatch8 < 84 then
                                                    dispatch8 = if dispatch8 < 82 then
                                                        if v.Name ~= "Left" then 88 else 82
                                                    else
                                                        if dispatch8 < 83 then
                                                            if (u35:GetAttribute("Health")) <= 0 then 86 else 83
                                                        else
                                                            if not shared.zoomed then 87 else 84
                                                elseif dispatch8 < 86 then
                                                    dispatch8 = if dispatch8 < 85 then
                                                        if not shared.zoomed.Value then 87 else 85
                                                    else
                                                        if a1.Name
                                                            ~= "Chassis" .. LocalPlayer.Name then
                                                            87
                                                        else
                                                            86
                                                else
                                                    if dispatch8 < 87 then
                                                        i19.Transparency = 1
                                                    else
                                                        i19.Transparency = 0
                                                    end

                                                    dispatch8 = 95
                                                end
                                            elseif dispatch8 < 92 then
                                                dispatch8 = if not (dispatch8 < 90) then
                                                    if dispatch8 < 91 then
                                                        if not shared.zoomed then 94 else 91
                                                    else
                                                        if not shared.zoomed.Value then 94 else 92
                                                else
                                                    if dispatch8 < 89 then
                                                        if v.Name ~= "Right" then 95 else 89
                                                    else
                                                        if (u41:GetAttribute("Health")) <= 0 then 93 else 90
                                            elseif dispatch8 < 94 then
                                                if dispatch8 < 93 then
                                                    dispatch8 = if a1.Name
                                                        ~= "Chassis" .. LocalPlayer.Name then
                                                        94
                                                    else
                                                        93
                                                else
                                                    i19.Transparency = 1
                                                    dispatch8 = 95
                                                end
                                            elseif dispatch8 < 95 then
                                                i19.Transparency = 0
                                                dispatch8 = 95
                                            else
                                                v3 = u905[#u905] / Value_3 * (k21 - 1)
                                                v9 = 1
                                                dispatch8 = if k21 ~= 1 then 97 else 96
                                            end
                                        elseif dispatch8 < 107 then
                                            if dispatch8 < 99 then
                                                if dispatch8 < 97 then
                                                    u917[k21] = u917[k21] + -v1 * u50
                                                    dispatch8 = 98
                                                elseif dispatch8 < 98 then
                                                    u917[k21] = u917[1] + v3
                                                    dispatch8 = 98
                                                else
                                                    v12 = u917[k21]
                                                    dispatch8 = if not (u905[#u905] < v12) then 100 else 99
                                                end
                                            elseif dispatch8 < 101 then
                                                if dispatch8 < 100 then
                                                    u917[k21] = u917[k21] - u905[#u905]
                                                    dispatch8 = 100
                                                else
                                                    dispatch8 = if not (u917[k21] < 0) then 102 else 101
                                                end
                                            elseif dispatch8 < 102 then
                                                u917[k21] = u917[k21] + u905[#u905]
                                                dispatch8 = 102
                                            else
                                                v12 = #u879
                                                local dispatchExit8 = nil

                                                for i20 = 1, v12 do
                                                    local dispatch9 = 103

                                                    while true do
                                                        if dispatch9 < 104 then
                                                            v14 = u917[k21]

                                                            if not (u905[i20] < v14) then
                                                                break
                                                            else
                                                                dispatch9 = 104
                                                            end
                                                        else
                                                            if not (dispatch9 < 105) then
                                                                v9 = i20
                                                                break
                                                            end

                                                            if not (u917[k21] < u905[i20 + 1]) then
                                                                break
                                                            else
                                                                dispatch9 = 105
                                                            end
                                                        end
                                                    end

                                                    if dispatchExit8 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit8 then end

                                                dispatch8 = 107
                                            end
                                        elseif dispatch8 < 111 then
                                            if not (dispatch8 < 109) then
                                                dispatch8 = if dispatch8 < 110 then
                                                    if not (v9 <= #u860 + 1) then 111 else 110
                                                else
                                                    if v9 ~= #u860 then 112 else 111
                                            elseif dispatch8 < 108 then
                                                v10 = v9 + 1
                                                dispatch8 = if not (#u879 < v10) then 109 else 108
                                            else
                                                v10 = 1
                                                dispatch8 = 109
                                            end
                                        elseif dispatch8 < 113 then
                                            if dispatch8 < 112 then
                                                dispatch8 = if v9 ~= #u860 * 2 + 7 then 123 else 112
                                            else
                                                v3 = TrackUtils.trackSag(u905, v9, v10, u917, k21, Config)
                                                v26 = true
                                                dispatch8 = if v9 == #u860 * 2 + 7 then 116 else 113
                                            end
                                        elseif dispatch8 < 114 then
                                            dispatch8 = if v9 == #u860 + 1 then 115 else 114
                                        else
                                            v26 = false
                                            dispatch8 = 116
                                        end
                                    elseif dispatch8 < 130 then
                                        if dispatch8 < 122 then
                                            if dispatch8 < 118 then
                                                if dispatch8 < 116 then
                                                    v26 = true
                                                    dispatch8 = 116
                                                elseif dispatch8 < 117 then
                                                    v25 = math.clamp(u50 / 2 + 0.5, 0, 1)
                                                    v14 = (CFrame.new(u879[v9].WorldPosition, u879[v10].WorldPosition))
                                                        * CFrame.new(0, 0, -u917[k21] + u905[v9])
                                                        * CFrame.Angles(3.141592653589793, 0, v22)
                                                    new_5 = CFrame.new
                                                    v15 = Value_6
                                                    v16 = Value_4
                                                    dispatch8 = if not v26 then 121 else 117
                                                else
                                                    v18 = -v3
                                                    dispatch8 = if v9 ~= #u860 + 1 then 119 else 118
                                                end
                                            elseif dispatch8 < 120 then
                                                if dispatch8 < 119 then
                                                    v20 = 1 - v25
                                                    dispatch8 = if v20 then 120 else 119
                                                else
                                                    v20 = v25
                                                    dispatch8 = 120
                                                end
                                            elseif dispatch8 < 121 then
                                                v17 = v18 * v20
                                                dispatch8 = if v17 then 122 else 121
                                            else
                                                v17 = 0
                                                dispatch8 = 122
                                            end
                                        elseif dispatch8 < 126 then
                                            if dispatch8 < 124 then
                                                if dispatch8 < 123 then
                                                    table.insert(v11, v14 * (new_5(v15, v16 - v17, 0)))
                                                    break
                                                else
                                                    dispatch8 = if v9 ~= #u860 then 125 else 124
                                                end
                                            elseif dispatch8 < 125 then
                                                v24 = (u917[k21] - u905[#u860])
                                                    / (u905[#u860 + 1] - u905[#u860])
                                                table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u723).Position, u727.WorldPosition)) * CFrame.Angles(0, 0, v22) * CFrame.new(-Value_6, -u743 * math.cos(u735 * v24), u743 * math.sin(u735 * v24)) * CFrame.Angles(-u735 * v24, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch8 = if v9 ~= #u860 + 2 then 127 else 126
                                            end
                                        elseif dispatch8 < 128 then
                                            if dispatch8 < 127 then
                                                v23 = (u917[k21] - u905[#u860 + 2])
                                                    / (u905[#u860 + 3] - u905[#u860 + 2])
                                                table.insert(v11, (CFrame.new((HullNode.CFrame * CFrame.new(u719)).Position, u727.WorldPosition)) * CFrame.Angles(0, 0, v22) * CFrame.new(-Value_6, -u749 * math.cos(u735 + (3.141592653589793 - u735 + u745) * v23), u749 * math.sin(u735 + (3.141592653589793 - u735 + u745) * v23)) * CFrame.Angles(-u735 - (3.141592653589793 - u735 + u745) * v23, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch8 = if v9 ~= #u860 + 3 then 129 else 128
                                            end
                                        elseif dispatch8 < 129 then
                                            v12 = TrackUtils.trackSag(u905, v9, v10, u917, k21, Config)
                                            v13 = 1 - (math.clamp(math.abs(u50) / 2, 0, 1))

                                            table.insert(v11, (CFrame.new(u879[v9].WorldPosition, u879[v10].WorldPosition)) * CFrame.new(0, 0, -u917[k21] + u905[v9]) * CFrame.Angles(0, 3.141592653589793, -v22) * (CFrame.new(Value_6, Value_4 - v12 * v13, 0)))
                                            break
                                        else
                                            dispatch8 = if v9 ~= #u860 + 4 then 133 else 130
                                        end
                                    elseif dispatch8 < 137 then
                                        if dispatch8 < 133 then
                                            if not (dispatch8 < 131) then
                                                if not (dispatch8 < 132) then
                                                    table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u723).Position, u731.WorldPosition)) * CFrame.Angles(0, 0, v22) * CFrame.new(-Value_6, u743 * math.cos(v4 * v12), u743 * math.sin(v4 * v12)) * CFrame.Angles(v4 * v12, 3.141592653589793, 0) * (CFrame.new(0, Value_4, 0)))
                                                    break
                                                end

                                                table.insert(v11, (CFrame.new(HullNode.CFrame * CFrame.new(u723).Position, u731.WorldPosition)) * CFrame.Angles(0, 0, v22) * CFrame.new(-Value_6, 2 * u743 - u743 * math.cos(v4 * v12), -u743 * math.sin(v4 * v12)) * CFrame.Angles(v4 * v12, 3.141592653589793, 0) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            end

                                            v12 = 1
                                                - (u917[k21] - u905[#u860 + 4])
                                                    / (u905[#u860 + 5] - u905[#u860 + 4])
                                            dispatch8 = if not (v4 < 0) then 132 else 131
                                        elseif dispatch8 < 135 then
                                            dispatch8 = if dispatch8 < 134 then
                                                if not (#u860 + 4 < v9) then 135 else 134
                                            else
                                                if v9 < #u860 * 2 + 4 then 136 else 135
                                        else
                                            if not (dispatch8 < 136) then
                                                v12 = TrackUtils.trackSag(u905, v9, v10, u917, k21, Config)
                                                v13 = 1 - math.clamp(math.abs(u50) / 2, 0, 1)

                                                table.insert(v11, (CFrame.new(u879[v9].WorldPosition, u879[v10].WorldPosition)) * CFrame.new(0, 0, -u917[k21] + u905[v9]) * CFrame.Angles(0, 3.141592653589793, -v22) * (CFrame.new(Value_6, Value_4 - v12 * v13, 0)))
                                                break
                                            end

                                            dispatch8 = if v9 ~= #u860 * 2 + 5 then 137 else 136
                                        end
                                    elseif dispatch8 < 141 then
                                        if not (dispatch8 < 139) then
                                            if not (dispatch8 < 140) then
                                                table.insert(v11, (CFrame.new(u860[1].Position, u733.WorldPosition)) * CFrame.Angles(0, 0, -v22) * CFrame.new(Value_6, u743 * math.cos(v5 * v12), u743 * math.sin(v5 * v12)) * CFrame.Angles(v5 * v12, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            end

                                            table.insert(v11, (CFrame.new(u860[1].Position, u733.WorldPosition)) * CFrame.Angles(0, 0, -v22) * CFrame.new(Value_6, 2 * u743 - u743 * math.cos(v5 * v12), -u743 * math.sin(v5 * v12)) * CFrame.Angles(v5 * v12, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if dispatch8 < 138 then
                                            dispatch8 = if v9 ~= #u860 * 2 + 4 then 141 else 138
                                        else
                                            v12 = (u917[k21] - u905[#u860 * 2 + 4])
                                                / (u905[#u860 * 2 + 5] - u905[#u860 * 2 + 4])
                                            dispatch8 = if not (v5 < 0) then 140 else 139
                                        end
                                    elseif dispatch8 < 143 then
                                        if not (dispatch8 < 142) then
                                            v12 = (u917[k21] - u905[#u860 * 2 + 6])
                                                / (u905[#u860 * 2 + 7] - u905[#u860 * 2 + 6])
                                            table.insert(v11, (CFrame.new((HullNode.CFrame * CFrame.new(u717)).Position, u729.WorldPosition)) * CFrame.Angles(0, 0, -v22) * CFrame.new(Value_6, u751 * math.cos(-u747 + (3.141592653589793 - u737 + u747) * v12), u751 * math.sin(-u747 + (3.141592653589793 - u737 + u747) * v12)) * CFrame.Angles(-u747 + (3.141592653589793 + u747 - u737) * v12, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        dispatch8 = if v9 ~= #u860 * 2 + 6 then 143 else 142
                                    else
                                        if not (dispatch8 < 144) then
                                            v12 = 1
                                                - (u917[k21] - u905[#u860 * 2 + 8])
                                                    / (u905[#u860 * 2 + 9]
                                                        - u905[#u860 * 2 + 8])
                                            table.insert(v11, (CFrame.new(u860[1].Position, u729.WorldPosition)) * CFrame.Angles(0, 0, -v22) * CFrame.new(Value_6, -u743 * math.cos(u737 * v12), u743 * math.sin(u737 * v12)) * CFrame.Angles(3.141592653589793 - u737 * v12, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v9 ~= #u860 * 2 + 8 then
                                            break
                                        else
                                            dispatch8 = 144
                                        end
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch = 146
                        else
                            workspace:BulkMoveTo(u912, v11, Enum.BulkMoveMode.FireCFrameChanged)

                            dispatch = 149
                        end
                    elseif dispatch < 149 then
                        if dispatch < 148 then
                            TrackUtils.LQorDestroyed(u755, u757, u759, u761, u763, u35, u41, v)
                        else
                            TrackUtils.OffScreen(u755, u757, u759, u761, u763, u912, u497)
                        end

                        dispatch = 149
                    elseif dispatch < 150 then
                        u49 = u50
                        return
                    else
                        if not (dispatch < 153) then
                            u16:Disconnect()
                            return
                        end

                        v2 = next
                        v11 = u15
                        v19 = nil
                        local dispatchExit9 = nil

                        for k22, i21 in v2, v11, v19 do
                            local dispatch10 = 151

                            while true do
                                i21:Disconnect()
                                break
                            end

                            if dispatchExit9 then
                                break
                            end
                        end

                        dispatch = 153
                    end
                end
            end)

            return nil
        end)
    end

    return nil
end

return v1
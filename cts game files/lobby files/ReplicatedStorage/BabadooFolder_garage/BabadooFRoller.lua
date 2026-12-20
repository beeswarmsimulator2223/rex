-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooFRoller
-- Decompile time: 116.51 ms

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
            local u930 = 0
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u934 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u937 = {}
            local u939 = {}
            local u941 = {}
            local u944 = {}
            local u948 = {}
            local u952 = {}
            local u958 = {}
            local u922 = {}
            local u955 = -u934 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u952, u958, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u939, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u937, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u955, 0)

                        table.insert(u941, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u939, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u937, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u955, 0)

                    table.insert(u941, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u939, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u937, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u955, 0)

                    table.insert(u941, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u939, i)
                end

                if i.Name == "WheelRoller" then
                    table.insert(u922, i)
                end
            end

            table.sort(
                u937,
                function(a1, a2) -- Line: 59; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u937 do
                if v.Name ~= "Right" then
                    table.insert(u948, (u937[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u948, -(u937[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local u658 = Instance.new("Attachment", HullNode)
            u658.Name = "testtest"

            table.insert(u941, u658)

            table.sort(
                u922,
                function(a1, a2) -- Line: 79; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            table.sort(
                u941,
                function(a1, a2) -- Line: 84; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.WorldCFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            local FrontWheel = v.FrontWheel
            local u682 = Vector3.new(HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position
            local u686 = Vector3.new(HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u937[#u937].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u937[#u937].CFrame)).Position.Z)

            for k4, k5 in next, u922 do
                v2 = Instance.new("Attachment", HullNode)
                v2.Position = (Vector3.new(HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(k5.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(k5.CFrame)).Position.Z))
                    + Vector3.new(0, k5.Size.Y / 2 + Value_5 / 2, 0)

                table.insert(u941, v2)
            end

            local u650 = #u941 - #u922 + 1
            local u688 = {}
            local v4 = #u941

            for n = u650, v4 do
                u688[n] = u941[n].Position.Y
            end

            local u690 = table.create(#u922, 0)
            local u692 = table.create(#u922, 0)
            local u694 = table.create(#u922, 0)
            local u696 = table.create(#u922, 0)
            local u698 = table.create(#u937, 0)
            local u700 = table.create(#u937, 0)
            local u702 = 0
            local u704 = 0
            local u706 = table.create(#u937, 0)
            local u708 = table.create(#u937, 0)
            local u660 = Instance.new("Attachment", HullNode)
            local u654 = Instance.new("Attachment", HullNode)
            local u662 = Instance.new("Attachment", HullNode)

            table.insert(u941, u662)
            table.insert(u941, u654)
            table.insert(u941, u660)

            u660.Name = "lastAttach"
            local u710 = Instance.new("Attachment", HullNode)
            u710.Name = "haha"
            local X_3 = HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position.X
            local Y_3 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y
            local v5 = (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50
            u710.Position = Vector3.new(X_3, Y_3, v5)
            local u712 = Instance.new("Attachment", HullNode)
            u712.Name = "haha"
            u712.Position = u686 + Vector3.new(0, 0, -50)
            local v6 = Instance.new("Attachment", HullNode)
            v6.Name = "haha"
            v6.Position = Position + Vector3.new(0, 0, 50)
            local u714 = nil
            local u717 = nil
            local u721 = nil
            local u723 = nil
            local u727 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u719 = u934 - Value_5 / 2
            local u725 = (u922[1].Size.Y + Value_5) / 2
            local v7 = u719 - u725
            local ParticleDirt = TrackEffects.ParticleDirt
            local v8 = u941[#u937]
            local v9 = u941[#u937 + 1]
            local u731, u733, u735, u737 = ParticleDirt(v8, u662, v9, u941[1])
            local u729 = {}

            for k6, m in next, u941 do
                if k6 <= #u937 then
                    table.insert(u729, (TrackEffects.ParticleDust(m)))
                end
            end

            local u715 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u455 = {}
            local u622 = {}
            local u632 = {}
            local u457 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, i5 in _next_5, Children_3, Children_4 do
                if u7 or i5.Name ~= "Wheel" then
                    table.insert(u455, i5)
                    table.insert(u622, (HullNode.CFrame:ToObjectSpace(i5.CFrame)))
                    table.insert(u632, 0)

                    if not u7 and i5:GetAttribute("WheelFollow") then
                        table.insert(u457, i5)
                    end
                end
            end

            local X_4 = HullNode.CFrame:ToObjectSpace(u455[2].CFrame).Position.X
            local Value_9 = nil

            if not u7 then
                for k8, i6 in next, u457 do
                    if i6:FindFirstChild("ObjVal") then
                        Value_9 = i6.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 174
                -- upvalues: a1 (upval), k (upval), u45 (upval), TrackUtils (upval), HullNode (upval), u455 (val)
                -- upvalues: u7 (upval), v (upval), u457 (val), Value_9 (ref), LocalPlayer (upval), u632 (val)
                -- upvalues: u622 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u702 (ref), u704 (ref), u937 (val), u706 (val), u708 (val), u934 (val)
                -- upvalues: u922 (val), u690 (val), u692 (val), u696 (val), u694 (val), u650 (val), u941 (val)
                -- upvalues: u688 (val), u698 (val), u700 (val), u682 (ref), FrontWheel (ref), Position (ref)
                -- upvalues: u686 (ref), u930 (ref), u939 (val), u16 (upval), u731 (val), u733 (val), u735 (val)
                -- upvalues: u737 (val), u729 (val), u715 (val), u725 (val), u719 (ref), u721 (ref), u658 (ref)
                -- upvalues: u727 (ref), u717 (ref), u714 (ref), u660 (ref), u955 (val), u654 (ref), u723 (ref)
                -- upvalues: u662 (ref), u948 (val), u944 (val), u952 (val), u32 (upval), u38 (upval), Value_3 (upval)
                -- upvalues: u958 (val), Config (upval), Value_6 (upval), Value_4 (upval), u712 (ref), u710 (ref)
                -- upvalues: u15 (upval)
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
                                    dispatch = if u455[1].Transparency ~= 1 then 9 else 5
                                else
                                    _next = next
                                    v12 = u455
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
                                v22 = u457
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
                                v2 = v2 / #u457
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
                            v22 = u455
                            v28 = nil
                            local dispatchExit3 = nil

                            for k20, i22 in _next_3, v22, v28 do
                                local dispatch4 = 24

                                while true do
                                    wheelPosUpdate = TrackUtils.wheelPosUpdate
                                    v4 = HullNode
                                    Name = v.Name
                                    v9 = u632[k20]
                                    u632[k20] = (wheelPosUpdate(k20, i22, v4, Name, u622, v2, v1, v9, Value_7, Value_8, u9, Value, Value_2, Value_5))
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
                                    v28 = (v30 - u702) / v29
                                    v31 = (v28 - u704) / v29
                                    u702 = v30
                                    u704 = v28
                                    v30 = 0
                                    _next_4 = next
                                    v33 = u937
                                    v3 = nil
                                    local dispatchExit4 = nil

                                    for k21, i23 in _next_4, v33, v3 do
                                        local dispatch5 = 27

                                        while true do
                                            Y_6 = CFrame_2:PointToObjectSpace(i23.Position).Y
                                            v7 = (Y_6 - u706[k21]) / v29
                                            v10 = u708[k21] * 0.6
                                            u708[k21] = v10 + v7 * 0.4
                                            u706[k21] = Y_6
                                            v30 = v30 + math.abs(u708[k21])
                                            break
                                        end

                                        if dispatchExit4 then
                                            break
                                        end
                                    end

                                    dispatch = 29
                                else
                                    v30 = v30 / math.max(#u937, 1)
                                    v29 = u934 * 0.6
                                    v32 = #u922
                                    local dispatchExit5 = nil

                                    for i24 = 1, v32 do
                                        local dispatch6 = 30

                                        while true do
                                            if dispatch6 < 33 then
                                                if dispatch6 < 31 then
                                                    v22 = (i24 - 1) / math.max(#u922 - 1, 1)
                                                    v22 = ((math.clamp(-(v28 * 0.018 + v31 * 0.0008) * (math.sin(v22 * 3.141592653589793) * 0.3 + 0.7), -v29, v29))
                                                        + (math.sin((tick() * 6 + v22 * 4) * (v30 * 0.05 + 1)))
                                                            * math.min(v30, 8)
                                                            * 0.04
                                                        - u690[i24])
                                                        * 90
                                                        - u692[i24] * 11
                                                    u692[i24] = u692[i24] + v22 * v1
                                                    u690[i24] = u690[i24] + u692[i24] * v1
                                                    dispatch6 = if not (u690[i24] < 0) then 33 else 31
                                                elseif dispatch6 < 32 then
                                                    u690[i24] = 0
                                                    dispatch6 = if not (u692[i24] < 0) then 33 else 32
                                                else
                                                    u696[i24] = u696[i24] + -u692[i24] * 0.6
                                                    u692[i24] = 0
                                                    dispatch6 = 33
                                                end
                                            elseif dispatch6 < 34 then
                                                v4 = -u694[i24] * 55 - u696[i24] * 9
                                                u696[i24] = u696[i24] + v4 * v1
                                                u694[i24] = u694[i24] + u696[i24] * v1

                                                if not (u694[i24] < 0) then
                                                    break
                                                else
                                                    dispatch6 = 34
                                                end
                                            else
                                                if not (dispatch6 < 35) then
                                                    u696[i24] = 0
                                                    break
                                                end

                                                u694[i24] = 0

                                                if not (u696[i24] < 0) then
                                                    break
                                                else
                                                    dispatch6 = 35
                                                end
                                            end
                                        end

                                        if dispatchExit5 then
                                            break
                                        end

                                        v4 = u650 + i24 - 1
                                        v22 = u941[v4]
                                        v22.Position = Vector3.new(v22.Position.X, u688[v4] + u690[i24], v22.Position.Z)
                                    end

                                    if not dispatchExit5 then end

                                    dispatch = 37
                                end
                            elseif dispatch < 42 then
                                v32 = #u937 - 1
                                local dispatchExit6 = nil

                                for i25 = 1, v32 do
                                    local dispatch7 = 38

                                    while true do
                                        if dispatch7 < 39 then
                                            v31 = (math.clamp((u708[i25 + 1] - u708[i25]) * 0.05, -u934 * 0.4, u934 * 0.4)
                                                - u698[i25])
                                                * 140
                                                - u700[i25] * 13
                                            u700[i25] = u700[i25] + v31 * v1
                                            u698[i25] = u698[i25] + u700[i25] * v1

                                            if not (u698[i25] < 0) then
                                                break
                                            else
                                                dispatch7 = 39
                                            end
                                        else
                                            if not (dispatch7 < 40) then
                                                u700[i25] = 0
                                                break
                                            end

                                            u698[i25] = 0

                                            if not (u700[i25] < 0) then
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
                                u682 = Vector3.new((HullNode.CFrame:ToObjectSpace(u937[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
                                Position = HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position
                                u686 = Vector3.new((HullNode.CFrame:ToObjectSpace(u937[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u937[#u937].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u937[#u937].CFrame)).Position.Z)
                                _, _, v3 = HullNode.CFrame:ToOrientation()
                                dispatch = if not u7 then 44 else 43
                            end
                        elseif dispatch < 45 then
                            v4 = if dispatch < 44 then
                                TrackUtils.rotSpeedV5(HullNode, v.Name)
                            else
                                TrackUtils.rotSpeed(a1, u934, HullNode.CFrame:ToObjectSpace(u937[1].CFrame).X, u939, u16, v)
                            dispatch = 45
                        elseif dispatch < 46 then
                            u930 = v4
                            dispatch = if shared.TrackParticles.Value ~= 1 then 60 else 46
                        else
                            u731.Rate = math.clamp(math.floor(-u930), 0, 20)
                            u733.Rate = math.clamp(math.floor(-u930), 0, 20)
                            u735.Rate = math.clamp(math.floor(u930), 0, 20)
                            u737.Rate = math.clamp(math.floor(u930), 0, 20)
                            _next_5 = next
                            v5 = u729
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
                                                dispatch8 = if not u715[v29.Material] then 50 else 49
                                            else
                                                Size = u715[v29.Material].Size
                                                dispatch8 = if Size then 51 else 50
                                            end
                                        elseif dispatch8 < 51 then
                                            Size = NumberSequence.new({
                                                NumberSequenceKeypoint.new(0, 2.5),
                                                (NumberSequenceKeypoint.new(1, 4)),
                                            })
                                            dispatch8 = 51
                                        elseif dispatch8 < 52 then
                                            dispatch8 = if not u715[v29.Material] then 53 else 52
                                        else
                                            Transparency = u715[v29.Material].Transparency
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
                                            v11 = math.floor((math.abs((math.max(u930, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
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
                                        dispatch8 = if not u715[v29.Material] then 56 else 55
                                    else
                                        Lifetime = u715[v29.Material].Lifetime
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
                                workspace:BulkMoveTo(u952, v12, Enum.BulkMoveMode.FireCFrameChanged)
                                return
                            end

                            v10 = v10 + u719 * u714
                            v14 = #u937
                            u944[v14 + #u922 + 5] = v10
                            _next_8 = next
                            v11 = u952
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
                                                    v10 = u944[#u944] / Value_3 * (k25 - 1)
                                                    v15 = 1
                                                    dispatch11 = if k25 ~= 1 then 95 else 94
                                                else
                                                    u958[k25] = u958[k25] + -v1 * u930
                                                    dispatch11 = 96
                                                end
                                            elseif dispatch11 < 97 then
                                                if dispatch11 < 96 then
                                                    u958[k25] = u958[1] + v10
                                                    dispatch11 = 96
                                                else
                                                    v17 = u958[k25]
                                                    dispatch11 = if not (u944[#u944] < v17) then 98 else 97
                                                end
                                            elseif dispatch11 < 98 then
                                                u958[k25] = u958[k25] - u944[#u944]
                                                dispatch11 = 98
                                            else
                                                dispatch11 = if not (u958[k25] < 0) then 100 else 99
                                            end
                                        elseif dispatch11 < 106 then
                                            if dispatch11 < 100 then
                                                u958[k25] = u958[k25] + u944[#u944]
                                                dispatch11 = 100
                                            elseif dispatch11 < 105 then
                                                v17 = #u941
                                                local dispatchExit11 = nil

                                                for i30 = 1, v17 do
                                                    local dispatch12 = 101

                                                    while true do
                                                        if dispatch12 < 102 then
                                                            v20 = u958[k25]

                                                            if not (u944[i30] < v20) then
                                                                break
                                                            else
                                                                dispatch12 = 102
                                                            end
                                                        else
                                                            if not (dispatch12 < 103) then
                                                                v15 = i30
                                                                break
                                                            end

                                                            if not (u958[k25] < u944[i30 + 1]) then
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
                                                dispatch11 = if not (#u941 < v16) then 107 else 106
                                            end
                                        elseif dispatch11 < 108 then
                                            if dispatch11 < 107 then
                                                v16 = 1
                                                dispatch11 = 107
                                            else
                                                dispatch11 = if not (v15 <= #u937) then 109 else 108
                                            end
                                        else
                                            dispatch11 = if dispatch11 < 109 then
                                                if v15 ~= #u937 then 110 else 109
                                            else
                                                if v15 ~= #u937 + #u922 + 3 then 125 else 110
                                        end
                                    elseif dispatch11 < 124 then
                                        if dispatch11 < 117 then
                                            if dispatch11 < 113 then
                                                if dispatch11 < 111 then
                                                    v10 = TrackUtils.trackSag(u944, v15, v16, u958, k25, Config)
                                                    v9 = true
                                                    dispatch11 = if v15 == #u937 + #u922 + 3 then
                                                        114
                                                    else
                                                        111
                                                elseif dispatch11 < 112 then
                                                    dispatch11 = if v15 == #u937 then 113 else 112
                                                else
                                                    v9 = false
                                                    dispatch11 = 114
                                                end
                                            elseif dispatch11 < 115 then
                                                if dispatch11 < 114 then
                                                    v9 = true
                                                    dispatch11 = 114
                                                else
                                                    v8 = math.clamp(u930 / 2 + 0.5, 0, 1)
                                                    v7 = 0
                                                    dispatch11 = if not (v15 >= 1) then 118 else 115
                                                end
                                            elseif dispatch11 < 116 then
                                                dispatch11 = if not (v15 <= #u937 - 1) then 118 else 116
                                            else
                                                v6 = u944[v16] - u944[v15]
                                                dispatch11 = if not (v6 > 0.0001) then 118 else 117
                                            end
                                        elseif dispatch11 < 120 then
                                            if dispatch11 < 118 then
                                                v5 = (u958[k25] - u944[v15]) / v6
                                                v7 = u698[v15] * 4 * v5 * (1 - v5)
                                                dispatch11 = 118
                                            elseif dispatch11 < 119 then
                                                v20 = (CFrame.new(u941[v15].WorldPosition, u941[v16].WorldPosition))
                                                    * CFrame.new(0, 0, -u958[k25] + u944[v15])
                                                    * CFrame.Angles(3.141592653589793, 0, v3)
                                                new_5 = CFrame.new
                                                v23 = Value_6
                                                v24 = Value_4 + v7
                                                dispatch11 = if not v9 then 123 else 119
                                            else
                                                v26 = -v10
                                                dispatch11 = if v15 ~= #u937 + 1 then 121 else 120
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
                                                    v4 = (u958[k25] - u944[#u937])
                                                        / (u944[#u937 + 1] - u944[#u937])
                                                    table.insert(v12, (CFrame.new(HullNode.CFrame * CFrame.new(u686).Position, u712.WorldPosition)) * CFrame.Angles(0, 0, v3) * CFrame.new(-Value_6, -u719 * math.cos((3.141592653589793 + u721) * v4), u719 * math.sin((3.141592653589793 + u721) * v4)) * CFrame.Angles(-(3.141592653589793 + u721) * v4, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                    break
                                                end

                                                dispatch11 = if v15 ~= #u937 then 127 else 126
                                            end
                                        elseif dispatch11 < 129 then
                                            dispatch11 = if dispatch11 < 128 then
                                                if not (#u937 + 1 <= v15) then 134 else 128
                                            else
                                                if not (v15 < #u937 + #u922 + 2) then 134 else 129
                                        elseif dispatch11 < 130 then
                                            v17 = TrackUtils.trackSag(u944, v15, v16, u958, k25, Config)
                                            v18 = 1 - math.clamp(math.abs(u930) / 2, 0, 1)
                                            v19 = v15 - #u937
                                            v20 = 0
                                            dispatch11 = if not (v19 >= 1) then 133 else 130
                                        else
                                            dispatch11 = if not (v19 <= #u922 - 1) then 133 else 131
                                        end
                                    elseif dispatch11 < 134 then
                                        if dispatch11 < 132 then
                                            v21 = u944[v16] - u944[v15]
                                            dispatch11 = if not (v21 > 0.0001) then 133 else 132
                                        else
                                            if not (dispatch11 < 133) then
                                                table.insert(v12, (CFrame.new(u941[v15].WorldPosition, u941[v16].WorldPosition)) * CFrame.new(0, 0, -u958[k25] + u944[v15]) * CFrame.Angles(0, 3.141592653589793, -v3) * (CFrame.new(Value_6, Value_4 - v17 * v18 - v20, 0)))
                                                break
                                            end

                                            v23 = (u958[k25] - u944[v15]) / v21
                                            v20 = (u694[v19] + u694[v19 + 1]) * 0.5 * 4 * v23
                                                * (1 - v23)
                                            dispatch11 = 133
                                        end
                                    elseif dispatch11 < 136 then
                                        if not (dispatch11 < 135) then
                                            v17 = (u958[k25] - u944[#u937 + #u922 + 2])
                                                / (u944[#u937 + #u922 + 3]
                                                    - u944[#u937 + #u922 + 2])
                                            table.insert(v12, (CFrame.new((HullNode.CFrame * CFrame.new(u682)).Position, u710.WorldPosition)) * CFrame.Angles(0, 0, -v3) * CFrame.new(Value_6, u727 * math.cos(-u723 + (3.141592653589793 - u714 + u723) * v17), u727 * math.sin(-u723 + (3.141592653589793 - u714 + u723) * v17)) * CFrame.Angles(-u723 + (3.141592653589793 + u723 - u714) * v17, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        dispatch11 = if v15 ~= #u937 + #u922 + 2 then 136 else 135
                                    else
                                        if not (dispatch11 < 137) then
                                            v17 = 1
                                                - (u958[k25] - u944[#u937 + #u922 + 4])
                                                    / (u944[#u937 + #u922 + 5]
                                                        - u944[#u937 + #u922 + 4])
                                            table.insert(v12, (CFrame.new(u937[1].Position, u710.WorldPosition)) * CFrame.Angles(0, 0, -v3) * CFrame.new(Value_6, -u719 * math.cos(u714 * v17), u719 * math.sin(u714 * v17)) * CFrame.Angles(3.141592653589793 - u714 * v17, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v15 ~= #u937 + #u922 + 4 then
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
                            v5 = u937
                            v6 = nil
                            local dispatchExit8 = nil

                            for k23, i27 in _next_6, v5, v6 do
                                local dispatch9 = 61

                                while true do
                                    if not (dispatch9 < 62) then
                                        Position_16 = u941[k23].WorldCFrame:ToObjectSpace(u941[k23 + 1].WorldCFrame).Position
                                        break
                                    end

                                    if k23 == #u937 then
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
                            Position_10 = HullNode.CFrame:ToObjectSpace(u937[#u937].CFrame).Position
                            Position_11 = HullNode.CFrame:ToObjectSpace(u922[1].CFrame).Position
                            v6 = Position_10 - Position_11

                            TrackUtils.pyTh(v6.Y, v6.Z)

                            v7 = TrackUtils.pyTh(Position_11.Y + u725 - Position_10.Y, v6.Z)
                            v5 = TrackUtils.revPyTh(v7, u719)
                            u721 = math.asin((v6.Y - u725 + u719) / v5)
                            u658.Position = u686
                                + Vector3.new(0, u719 * math.cos(u721), -u719 * (math.sin(u721)))
                            Position_12 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position
                            Position_13 = HullNode.CFrame:ToObjectSpace(u937[1].CFrame).Position
                            Position_14 = HullNode.CFrame:ToObjectSpace(u922[#u922].CFrame).Position
                            v4 = Position_12 - Position_13
                            v8 = Position_12 - Position_14
                            v9 = u719 - u727
                            v10 = TrackUtils.pyTh(v4.Y, v4.Z)
                            u717 = TrackUtils.revPyTh(v10, v9)
                            u714 = 3.141592653589793 - math.acos(v4.Y / v10)
                                - math.acos(v9 / v10)
                            u660.Position = Position
                                + Vector3.new(0, u955 * math.cos(u714), u955 * (math.sin(u714)))
                            u654.Position = Vector3.new(Position_13.X, Position_12.Y - u727 * math.cos(u714), Position_12.Z - u727 * (math.sin(u714)))
                            v10 = TrackUtils.pyTh(Position_14.Y + u725 - Position_12.Y, v8.Z)
                            v9 = TrackUtils.revPyTh(v10, u727)
                            u723 = math.asin((v8.Y - u725 + u727) / v9)
                            u662.Position = Vector3.new(Position_13.X, Position_12.Y + u727 * math.cos(u723), Position_12.Z + u727 * (math.sin(u723)))
                            v10 = 0
                            _next_7 = next
                            v11 = u941
                            v13 = nil
                            local dispatchExit9 = nil

                            for k24, i28 in _next_7, v11, v13 do
                                local dispatch10 = 65

                                while true do
                                    if dispatch10 < 71 then
                                        if dispatch10 < 68 then
                                            if dispatch10 < 66 then
                                                dispatch10 = if not (k24 <= #u937) then 67 else 66
                                            elseif dispatch10 < 67 then
                                                i28.WorldPosition = u937[k24].Position
                                                Position_15 = i28.Position
                                                v17 = u948[k24]
                                                i28.Position = Position_15 + Vector3.new(v17, u955, 0)
                                                v10 = v10
                                                    + (i28.WorldPosition - u941[math.clamp(k24 - 1, 1, #u941)].WorldPosition).Magnitude
                                                dispatch10 = 76
                                            else
                                                dispatch10 = if k24 ~= #u937 + 1 then 69 else 68
                                            end
                                        elseif dispatch10 < 69 then
                                            v10 = v10 + (u719 * 3.141592653589793 + u721)
                                            dispatch10 = 76
                                        elseif dispatch10 < 70 then
                                            dispatch10 = if not (#u937 + 2 <= k24) then 72 else 70
                                        else
                                            v17 = #u937
                                            dispatch10 = if not (k24 <= v17 + #u922 + 2) then 72 else 71
                                        end
                                    elseif dispatch10 < 74 then
                                        if dispatch10 < 72 then
                                            v10 = v10
                                                + (i28.WorldPosition - u941[k24 - 1].WorldPosition).Magnitude
                                            dispatch10 = 76
                                        elseif dispatch10 < 73 then
                                            v17 = #u937
                                            dispatch10 = if k24 ~= v17 + #u922 + 3 then 74 else 73
                                        else
                                            v10 = v10 + u727 * (u723 + 3.141592653589793 - u714)
                                            dispatch10 = 76
                                        end
                                    elseif dispatch10 < 75 then
                                        v17 = #u937
                                        dispatch10 = if k24 ~= v17 + #u922 + 4 then 76 else 75
                                    else
                                        if not (dispatch10 < 76) then
                                            u944[k24] = v10
                                            break
                                        end

                                        v10 = v10 + u717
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
                            TrackUtils.OffScreen(u731, u733, u735, u737, u729, u952, u455)
                            return
                        end

                        TrackUtils.LQorDestroyed(u731, u733, u735, u737, u729, u32, u38, v)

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
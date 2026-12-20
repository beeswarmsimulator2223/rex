-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooFRRoller
-- Decompile time: 137.63 ms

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
    u9.IgnoreWater = true
    u9.RespectCanCollide = true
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
            local u1114 = 0
            local u1118 = nil
            local u1122 = nil
            local v3 = TrackUtils.findWheelRef(v, u7)

            if not v3 then
                return
            end

            local u1126 = (v3.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u1129 = {}
            local u1131 = {}
            local u1133 = {}
            local u1136 = {}
            local u1140 = {}
            local u1144 = {}
            local u1150 = {}
            local u1106 = {}
            local u1147 = -u1126 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1144, u1150, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if not i:GetAttribute("WHAT") then
                    if not u7 or not i:IsA("BasePart") then
                        if u7 then
                            if i.Name == "Wheel" and not u7 then
                                table.insert(u1131, i)
                            end
                        elseif i:GetAttribute("WheelFollow") then
                            table.insert(u1129, i)

                            v2 = Instance.new("Attachment", HullNode)
                            v2.Position = Vector3.new(0, u1147, 0)

                            table.insert(u1133, v2)
                        elseif i.Name == "Wheel" and not u7 then
                            table.insert(u1131, i)
                        end
                    elseif i.Name == "Wheel" then
                        table.insert(u1129, i)

                        v2 = Instance.new("Attachment", HullNode)
                        v2.Position = Vector3.new(0, u1147, 0)

                        table.insert(u1133, v2)
                    elseif u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1131, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u1129, i)

                        v2 = Instance.new("Attachment", HullNode)
                        v2.Position = Vector3.new(0, u1147, 0)

                        table.insert(u1133, v2)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1131, i)
                    end

                    if i.Name == "WheelRoller" then
                        table.insert(u1106, i)
                    end
                end
            end

            table.sort(
                u1129,
                function(a1, a2) -- Line: 61; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u1129 do
                if v.Name ~= "Right" then
                    table.insert(u1140, (u1129[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1140, -(u1129[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u1106,
                function(a1, a2) -- Line: 77; upvalues: HullNode (upval)
                    local Z = (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    return HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z < Z
                end
            )

            table.sort(
                u1133,
                function(a1, a2) -- Line: 82; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.WorldCFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k4, k5 in _next_3, Children_3, Children_4 do
                if not k5:GetAttribute("WHAT") then
                    if k5.Name == "RearWheel" then
                        u1118 = k5
                    elseif k5.Name == "FrontWheel" then
                        u1122 = k5
                    end
                end
            end

            local u823 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u1122.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u1122.CFrame)).Position.Z)
            local u825 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u1118.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u1118.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position
            local u829 = Vector3.new(HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u1129[#u1129].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u1129[#u1129].CFrame)).Position.Z)
            local u795 = Instance.new("Attachment", HullNode)
            local u791 = Instance.new("Attachment", HullNode)

            table.insert(u1133, u795)
            table.insert(u1133, u791)

            local u797 = Instance.new("Attachment", HullNode)
            u797.Name = "testtest"

            table.insert(u1133, u797)

            for k6, n in next, u1106 do
                v1 = Instance.new("Attachment", HullNode)
                v1.Position = (Vector3.new(HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(n.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(n.CFrame)).Position.Z))
                    + Vector3.new(0, n.Size.Y / 2 + Value_5 / 2, 0)

                table.insert(u1133, v1)
            end

            local u831 = #u1133 - #u1106 + 1
            local u833 = {}
            local v4 = #u1133

            for m = u831, v4 do
                u833[m] = u1133[m].Position.Y
            end

            local u835 = table.create(#u1106, 0)
            local u837 = table.create(#u1106, 0)
            local u839 = table.create(#u1106, 0)
            local u841 = table.create(#u1106, 0)
            local u843 = table.create(#u1129, 0)
            local u845 = table.create(#u1129, 0)
            local u847 = 0
            local u849 = 0
            local u851 = table.create(#u1129, 0)
            local u853 = table.create(#u1129, 0)
            local u799 = Instance.new("Attachment", HullNode)
            local u793 = Instance.new("Attachment", HullNode)
            local u801 = Instance.new("Attachment", HullNode)

            table.insert(u1133, u801)
            table.insert(u1133, u793)
            table.insert(u1133, u799)

            u799.Name = "lastAttach"
            local u855 = Instance.new("Attachment", HullNode)
            u855.Name = "haha"
            local X_4 = HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position.X
            local Y_4 = HullNode.CFrame:ToObjectSpace(u1118.CFrame).Position.Y
            local v5 = (HullNode.CFrame:ToObjectSpace(u1118.CFrame)).Position.Z - 50
            u855.Position = Vector3.new(X_4, Y_4, v5)
            local u857 = Instance.new("Attachment", HullNode)
            u857.Name = "haha"
            local X_5 = HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position.X
            local v6 = HullNode.CFrame:ToObjectSpace(u1122.CFrame).Position.Y
            v5 = (HullNode.CFrame:ToObjectSpace(u1122.CFrame)).Position.Z + 50
            u857.Position = Vector3.new(X_5, v6, v5)
            local v7 = Instance.new("Attachment", HullNode)
            v7.Name = "haha"
            v7.Position = u829 + Vector3.new(0, 0, -50)
            local v8 = Instance.new("Attachment", HullNode)
            v8.Name = "haha"
            v8.Position = Position + Vector3.new(0, 0, 50)
            local u863 = nil
            local u865 = nil
            local u867 = nil
            local u869 = nil
            local u873 = nil
            local u875 = nil
            local u879 = (u1122.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u871 = u1126 - Value_5 / 2
            local u877 = (u1118.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u861 = (u1106[1].Size.Y + Value_5) / 2
            local u881 = u871 - u877
            local u883, u885, u887, u889 = TrackEffects.ParticleDirt(u1133[#u1129], u801, u797, u1133[1])
            local u859 = {}

            for k7, i5 in next, u1133 do
                if k7 <= #u1129 then
                    table.insert(u859, (TrackEffects.ParticleDust(i5)))
                end
            end

            local u890 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u561 = {}
            local u759 = {}
            local u769 = {}
            local u563 = {}
            local v9 = a1.WheelsFolder
            local v10 = next
            local v11, v12 = v:GetChildren()

            for k8, i6 in v10, v11, v12 do
                if u7 or i6.Name ~= "Wheel" then
                    if not i6:GetAttribute("WHAT") then
                        table.insert(u561, i6)
                        table.insert(u759, (HullNode.CFrame:ToObjectSpace(i6.CFrame)))
                        table.insert(u769, 0)

                        if not u7 and i6:GetAttribute("WheelFollow") then
                            table.insert(u563, i6)
                        end
                    end
                elseif i6:GetAttribute("WheelFollow") and not i6:GetAttribute("WHAT") then
                    table.insert(u561, i6)
                    table.insert(u759, (HullNode.CFrame:ToObjectSpace(i6.CFrame)))
                    table.insert(u769, 0)

                    if not u7 and i6:GetAttribute("WheelFollow") then
                        table.insert(u563, i6)
                    end
                end
            end

            v9 = HullNode.CFrame:ToObjectSpace(u561[2].CFrame).Position.X
            local Value_9 = nil

            if not u7 then
                for k9, i7 in next, u563 do
                    if i7:FindFirstChild("ObjVal") then
                        Value_9 = i7.ObjVal.Value
                        break
                    end
                end
            end

            u16 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 194
                -- upvalues: a1 (upval), k (upval), u45 (upval), TrackUtils (upval), HullNode (upval), u561 (val)
                -- upvalues: u7 (upval), v (upval), u563 (val), Value_9 (ref), LocalPlayer (upval), u769 (val)
                -- upvalues: u759 (val), Value_7 (val), Value_8 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u847 (ref), u849 (ref), u1129 (val), u851 (val), u853 (val), u1126 (val)
                -- upvalues: u1106 (val), u835 (val), u837 (val), u841 (val), u839 (val), u831 (val), u1133 (val)
                -- upvalues: u833 (val), u843 (val), u845 (val), u823 (ref), u1122 (ref), u825 (ref), u1118 (ref)
                -- upvalues: Position (ref), u829 (ref), u1114 (ref), u1131 (val), u16 (upval), u883 (val), u885 (val)
                -- upvalues: u887 (val), u889 (val), u859 (val), u890 (val), u867 (ref), u881 (ref), u863 (ref)
                -- upvalues: u795 (ref), u1147 (val), u791 (ref), u877 (ref), u861 (val), u873 (ref), u797 (ref)
                -- upvalues: u871 (ref), u879 (ref), u869 (ref), u865 (ref), u799 (ref), u793 (ref), u875 (ref)
                -- upvalues: u801 (ref), u1140 (val), u1136 (val), u1144 (val), u32 (upval), u38 (upval)
                -- upvalues: Value_3 (upval), u1150 (val), Config (upval), Value_6 (upval), Value_4 (upval), u855 (ref)
                -- upvalues: u857 (ref), u15 (upval)
                local CFrame_2, Instance_2, Lifetime, Name, Parent, Position_13, Position_14, Position_15,
                    Position_16, Position_17, Position_18, Size, Transparency, UpVector, _next, _next_2, _next_3,
                    _next_4, _next_5, _next_6, _next_7, _next_8, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                    v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31,
                    v32, v33, wheelPosUpdate
                local dispatch = 0

                while true do
                    if dispatch < 26 then
                        if dispatch < 11 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    dispatch = if dispatch < 1 then
                                        if not a1:FindFirstChild("HullNode") then 148 else 1
                                    else
                                        if k ~= 1 then 3 else 2
                                elseif dispatch < 3 then
                                    u45 = TrackUtils.onScreen(HullNode)
                                    dispatch = 3
                                else
                                    dispatch = if not u45 then 147 else 4
                                end
                            elseif dispatch < 9 then
                                if dispatch < 5 then
                                    dispatch = if u561[1].Transparency ~= 1 then 9 else 5
                                else
                                    _next = next
                                    v12 = u561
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
                                v22 = u563
                                v28 = nil
                                local dispatchExit2 = nil
                                v1 = a1_2

                                for k19, i21 in _next_2, v22, v28 do
                                    local dispatch3 = 12

                                    while true do
                                        if not (dispatch3 < 14) then
                                            if not (dispatch3 < 15) then
                                                v2 = v2
                                                    + v31.CFrame:vectorToObjectSpace(v31.AssemblyAngularVelocity).X
                                                        * v31.Size.Y
                                                        / 2
                                                break
                                            end

                                            v31 = Value_9
                                            dispatch3 = 15
                                        elseif dispatch3 < 13 then
                                            dispatch3 = if not i21:FindFirstChild("ObjVal") then 14 else 13
                                        else
                                            v31 = i21.ObjVal.Value
                                            dispatch3 = if v31 then 15 else 14
                                        end
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 17
                            else
                                v2 = v2 / #u563
                                dispatch = 18
                            end
                        elseif dispatch < 22 then
                            dispatch = if dispatch < 21 then
                                if a1.Name ~= "Chassis" .. LocalPlayer.Name then 146 else 21
                            else
                                if shared.HQTracks.Value ~= true then 146 else 22
                        elseif dispatch < 23 then
                            dispatch = if u7 then 26 else 23
                        else
                            _next_3 = next
                            v22 = u561
                            v28 = nil
                            local dispatchExit3 = nil

                            for k20, i22 in _next_3, v22, v28 do
                                local dispatch4 = 24

                                while true do
                                    wheelPosUpdate = TrackUtils.wheelPosUpdate
                                    v4 = HullNode
                                    Name = v.Name
                                    v9 = u769[k20]
                                    u769[k20] = (wheelPosUpdate(k20, i22, v4, Name, u759, v2, v1, v9, Value_7, Value_8, u9, Value, Value_2, Value_5))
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
                                    v28 = (v30 - u847) / v29
                                    v31 = (v28 - u849) / v29
                                    u847 = v30
                                    u849 = v28
                                    v30 = 0
                                    _next_4 = next
                                    v33 = u1129
                                    v3 = nil
                                    local dispatchExit4 = nil

                                    for k21, i23 in _next_4, v33, v3 do
                                        local dispatch5 = 27

                                        while true do
                                            v6 = CFrame_2:PointToObjectSpace(i23.Position).Y
                                            v7 = (v6 - u851[k21]) / v29
                                            v10 = u853[k21] * 0.6
                                            u853[k21] = v10 + v7 * 0.4
                                            u851[k21] = v6
                                            v30 = v30 + math.abs(u853[k21])
                                            break
                                        end

                                        if dispatchExit4 then
                                            break
                                        end
                                    end

                                    dispatch = 29
                                else
                                    v30 = v30 / math.max(#u1129, 1)
                                    v29 = u1126 * 0.6
                                    v32 = #u1106
                                    local dispatchExit5 = nil

                                    for i24 = 1, v32 do
                                        local dispatch6 = 30

                                        while true do
                                            if dispatch6 < 33 then
                                                if dispatch6 < 31 then
                                                    v22 = (i24 - 1) / math.max(#u1106 - 1, 1)
                                                    v22 = ((math.clamp(-(v28 * 0.018 + v31 * 0.0008) * (math.sin(v22 * 3.141592653589793) * 0.3 + 0.7), -v29, v29))
                                                        + (math.sin((tick() * 6 + v22 * 4) * (v30 * 0.05 + 1)))
                                                            * math.min(v30, 8)
                                                            * 0.04
                                                        - u835[i24])
                                                        * 90
                                                        - u837[i24] * 11
                                                    u837[i24] = u837[i24] + v22 * v1
                                                    u835[i24] = u835[i24] + u837[i24] * v1
                                                    dispatch6 = if not (u835[i24] < 0) then 33 else 31
                                                elseif dispatch6 < 32 then
                                                    u835[i24] = 0
                                                    dispatch6 = if not (u837[i24] < 0) then 33 else 32
                                                else
                                                    u841[i24] = u841[i24] + -u837[i24] * 0.6
                                                    u837[i24] = 0
                                                    dispatch6 = 33
                                                end
                                            elseif dispatch6 < 34 then
                                                v4 = -u839[i24] * 55 - u841[i24] * 9
                                                u841[i24] = u841[i24] + v4 * v1
                                                u839[i24] = u839[i24] + u841[i24] * v1

                                                if not (u839[i24] < 0) then
                                                    break
                                                else
                                                    dispatch6 = 34
                                                end
                                            else
                                                if not (dispatch6 < 35) then
                                                    u841[i24] = 0
                                                    break
                                                end

                                                u839[i24] = 0

                                                if not (u841[i24] < 0) then
                                                    break
                                                else
                                                    dispatch6 = 35
                                                end
                                            end
                                        end

                                        if dispatchExit5 then
                                            break
                                        end

                                        v4 = u831 + i24 - 1
                                        v22 = u1133[v4]
                                        v22.Position = Vector3.new(v22.Position.X, u833[v4] + u835[i24], v22.Position.Z)
                                    end

                                    if not dispatchExit5 then end

                                    dispatch = 37
                                end
                            elseif dispatch < 42 then
                                v32 = #u1129 - 1
                                local dispatchExit6 = nil

                                for i25 = 1, v32 do
                                    local dispatch7 = 38

                                    while true do
                                        if dispatch7 < 39 then
                                            v31 = (math.clamp((u853[i25 + 1] - u853[i25]) * 0.05, -u1126 * 0.4, u1126 * 0.4)
                                                - u843[i25])
                                                * 140
                                                - u845[i25] * 13
                                            u845[i25] = u845[i25] + v31 * v1
                                            u843[i25] = u843[i25] + u845[i25] * v1

                                            if not (u843[i25] < 0) then
                                                break
                                            else
                                                dispatch7 = 39
                                            end
                                        else
                                            if not (dispatch7 < 40) then
                                                u845[i25] = 0
                                                break
                                            end

                                            u843[i25] = 0

                                            if not (u845[i25] < 0) then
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
                                u823 = Vector3.new((HullNode.CFrame:ToObjectSpace(u1129[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u1122.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u1122.CFrame)).Position.Z)
                                u825 = Vector3.new((HullNode.CFrame:ToObjectSpace(u1129[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u1118.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u1118.CFrame)).Position.Z)
                                Position = HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position
                                u829 = Vector3.new((HullNode.CFrame:ToObjectSpace(u1129[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u1129[#u1129].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u1129[#u1129].CFrame)).Position.Z)
                                _, _, v3 = HullNode.CFrame:ToOrientation()
                                dispatch = if not u7 then 44 else 43
                            end
                        elseif dispatch < 45 then
                            v4 = if dispatch < 44 then
                                TrackUtils.rotSpeedV5(HullNode, v.Name)
                            else
                                TrackUtils.rotSpeed(a1, u1126, HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).X, u1131, u16, v)
                            dispatch = 45
                        elseif dispatch < 46 then
                            u1114 = v4
                            dispatch = if shared.TrackParticles.Value ~= 1 then 60 else 46
                        else
                            u883.Rate = math.clamp(math.floor(-u1114), 0, 20)
                            u885.Rate = math.clamp(math.floor(-u1114), 0, 20)
                            u887.Rate = math.clamp(math.floor(u1114), 0, 20)
                            u889.Rate = math.clamp(math.floor(u1114), 0, 20)
                            _next_5 = next
                            v5 = u859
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
                                                dispatch8 = if not u890[v29.Material] then 50 else 49
                                            else
                                                Size = u890[v29.Material].Size
                                                dispatch8 = if Size then 51 else 50
                                            end
                                        elseif dispatch8 < 51 then
                                            Size = NumberSequence.new({
                                                NumberSequenceKeypoint.new(0, 2.5),
                                                (NumberSequenceKeypoint.new(1, 4)),
                                            })
                                            dispatch8 = 51
                                        elseif dispatch8 < 52 then
                                            dispatch8 = if not u890[v29.Material] then 53 else 52
                                        else
                                            Transparency = u890[v29.Material].Transparency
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
                                            v11 = math.floor((math.abs((math.max(u1114, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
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
                                        dispatch8 = if not u890[v29.Material] then 56 else 55
                                    else
                                        Lifetime = u890[v29.Material].Lifetime
                                        dispatch8 = if Lifetime then 57 else 56
                                    end
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch = 60
                        end
                    elseif dispatch < 146 then
                        if not (dispatch < 82) then
                            if not (dispatch < 145) then
                                workspace:BulkMoveTo(u1144, v12, Enum.BulkMoveMode.FireCFrameChanged)
                                return
                            end

                            v10 = v10 + u871 * u865
                            v14 = #u1129
                            u1136[v14 + #u1106 + 7] = v10
                            _next_8 = next
                            v11 = u1144
                            v13 = nil
                            local dispatchExit10 = nil

                            for k25, i29 in _next_8, v11, v13 do
                                local dispatch11 = 83

                                while true do
                                    if dispatch11 < 115 then
                                        if dispatch11 < 97 then
                                            if dispatch11 < 90 then
                                                if dispatch11 < 86 then
                                                    dispatch11 = if dispatch11 < 84 then
                                                        if v.Name ~= "Left" then 90 else 84
                                                    else
                                                        if dispatch11 < 85 then
                                                            if (u32:GetAttribute("Health")) <= 0 then 88 else 85
                                                        else
                                                            if not shared.zoomed then 89 else 86
                                                elseif dispatch11 < 88 then
                                                    dispatch11 = if dispatch11 < 87 then
                                                        if not shared.zoomed.Value then 89 else 87
                                                    else
                                                        if a1.Name
                                                            ~= "Chassis" .. LocalPlayer.Name then
                                                            89
                                                        else
                                                            88
                                                else
                                                    if dispatch11 < 89 then
                                                        i29.Transparency = 1
                                                    else
                                                        i29.Transparency = 0
                                                    end

                                                    dispatch11 = 97
                                                end
                                            elseif dispatch11 < 93 then
                                                dispatch11 = if dispatch11 < 91 then
                                                    if v.Name ~= "Right" then 97 else 91
                                                else
                                                    if dispatch11 < 92 then
                                                        if (u38:GetAttribute("Health")) <= 0 then 95 else 92
                                                    else
                                                        if not shared.zoomed then 96 else 93
                                            elseif dispatch11 < 95 then
                                                dispatch11 = if dispatch11 < 94 then
                                                    if not shared.zoomed.Value then 96 else 94
                                                else
                                                    if a1.Name ~= "Chassis" .. LocalPlayer.Name then
                                                        96
                                                    else
                                                        95
                                            else
                                                if dispatch11 < 96 then
                                                    i29.Transparency = 1
                                                else
                                                    i29.Transparency = 0
                                                end

                                                dispatch11 = 97
                                            end
                                        elseif dispatch11 < 104 then
                                            if dispatch11 < 100 then
                                                if dispatch11 < 98 then
                                                    v10 = u1136[#u1136] / Value_3 * (k25 - 1)
                                                    v15 = 1
                                                    dispatch11 = if k25 ~= 1 then 99 else 98
                                                else
                                                    if dispatch11 < 99 then
                                                        u1150[k25] = u1150[k25] + -v1 * u1114
                                                    else
                                                        u1150[k25] = u1150[1] + v10
                                                    end

                                                    dispatch11 = 100
                                                end
                                            elseif dispatch11 < 102 then
                                                if dispatch11 < 101 then
                                                    v17 = u1150[k25]
                                                    dispatch11 = if not (u1136[#u1136] < v17) then
                                                        102
                                                    else
                                                        101
                                                else
                                                    u1150[k25] = u1150[k25] - u1136[#u1136]
                                                    dispatch11 = 102
                                                end
                                            elseif dispatch11 < 103 then
                                                dispatch11 = if not (u1150[k25] < 0) then 104 else 103
                                            else
                                                u1150[k25] = u1150[k25] + u1136[#u1136]
                                                dispatch11 = 104
                                            end
                                        elseif dispatch11 < 111 then
                                            if dispatch11 < 109 then
                                                v17 = #u1133
                                                local dispatchExit11 = nil

                                                for i30 = 1, v17 do
                                                    local dispatch12 = 105

                                                    while true do
                                                        if dispatch12 < 106 then
                                                            v20 = u1150[k25]

                                                            if not (u1136[i30] < v20) then
                                                                break
                                                            else
                                                                dispatch12 = 106
                                                            end
                                                        else
                                                            if not (dispatch12 < 107) then
                                                                v15 = i30
                                                                break
                                                            end

                                                            if not (u1150[k25] < u1136[i30 + 1]) then
                                                                break
                                                            else
                                                                dispatch12 = 107
                                                            end
                                                        end
                                                    end

                                                    if dispatchExit11 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit11 then end

                                                dispatch11 = 109
                                            elseif dispatch11 < 110 then
                                                v16 = v15 + 1
                                                dispatch11 = if not (#u1133 < v16) then 111 else 110
                                            else
                                                v16 = 1
                                                dispatch11 = 111
                                            end
                                        elseif dispatch11 < 113 then
                                            dispatch11 = if dispatch11 < 112 then
                                                if not (v15 <= #u1129 + 1) then 113 else 112
                                            else
                                                if v15 ~= #u1129 then 114 else 113
                                        elseif dispatch11 < 114 then
                                            dispatch11 = if v15 ~= #u1129 + #u1106 + 5 then
                                                129
                                            else
                                                114
                                        else
                                            v10 = TrackUtils.trackSag(u1136, v15, v16, u1150, k25, Config)
                                            v9 = true
                                            dispatch11 = if v15 == #u1129 + #u1106 + 5 then
                                                118
                                            else
                                                115
                                        end
                                    elseif dispatch11 < 129 then
                                        if dispatch11 < 122 then
                                            if dispatch11 < 118 then
                                                if dispatch11 < 116 then
                                                    dispatch11 = if v15 == #u1129 + 1 then 117 else 116
                                                else
                                                    v9 = not (dispatch11 < 117)
                                                    dispatch11 = 118
                                                end
                                            elseif dispatch11 < 120 then
                                                if dispatch11 < 119 then
                                                    v8 = math.clamp(u1114 / 2 + 0.5, 0, 1)
                                                    v7 = 0
                                                    dispatch11 = if not (v15 >= 1) then 122 else 119
                                                else
                                                    dispatch11 = if not (v15 <= #u1129 - 1) then 122 else 120
                                                end
                                            elseif dispatch11 < 121 then
                                                v6 = u1136[v16] - u1136[v15]
                                                dispatch11 = if not (v6 > 0.0001) then 122 else 121
                                            else
                                                v5 = (u1150[k25] - u1136[v15]) / v6
                                                v7 = u843[v15] * 4 * v5 * (1 - v5)
                                                dispatch11 = 122
                                            end
                                        elseif dispatch11 < 125 then
                                            if dispatch11 < 123 then
                                                v20 = (CFrame.new(u1133[v15].WorldPosition, u1133[v16].WorldPosition))
                                                    * CFrame.new(0, 0, -u1150[k25] + u1136[v15])
                                                    * CFrame.Angles(3.141592653589793, 0, v3)
                                                v21 = CFrame.new
                                                v23 = Value_6
                                                v24 = Value_4 + v7
                                                dispatch11 = if not v9 then 127 else 123
                                            elseif dispatch11 < 124 then
                                                v26 = -v10
                                                dispatch11 = if v15 ~= #u1129 + 1 then 125 else 124
                                            else
                                                v27 = 1 - v8
                                                dispatch11 = if v27 then 126 else 125
                                            end
                                        elseif not (dispatch11 < 127) then
                                            if not (dispatch11 < 128) then
                                                v21 = v21(v23, v24 - v25, 0)
                                                table.insert(v12, v20 * v21)
                                                break
                                            end

                                            v25 = 0
                                            dispatch11 = 128
                                        elseif dispatch11 < 126 then
                                            v27 = v8
                                            dispatch11 = 126
                                        else
                                            v25 = v26 * v27
                                            dispatch11 = if v25 then 128 else 127
                                        end
                                    elseif dispatch11 < 136 then
                                        if dispatch11 < 132 then
                                            if dispatch11 < 130 then
                                                dispatch11 = if v15 ~= #u1129 then 131 else 130
                                            elseif dispatch11 < 131 then
                                                v4 = (u1150[k25] - u1136[#u1129])
                                                    / (u1136[#u1129 + 1] - u1136[#u1129])
                                                table.insert(v12, (CFrame.new(HullNode.CFrame * CFrame.new(u829).Position, u855.WorldPosition)) * CFrame.Angles(0, 0, v3) * CFrame.new(-Value_6, -u871 * math.cos(u863 * v4), u871 * math.sin(u863 * v4)) * CFrame.Angles(-u863 * v4, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch11 = if v15 ~= #u1129 + 2 then 133 else 132
                                            end
                                        elseif dispatch11 < 134 then
                                            if dispatch11 < 133 then
                                                v17 = (u1150[k25] - u1136[#u1129 + 2])
                                                    / (u1136[#u1129 + 3] - u1136[#u1129 + 2])
                                                table.insert(v12, (CFrame.new((HullNode.CFrame * CFrame.new(u825)).Position, u855.WorldPosition)) * CFrame.Angles(0, 0, v3) * CFrame.new(-Value_6, -u877 * math.cos(u863 + (3.141592653589793 - u863 + u873) * v17), u877 * math.sin(u863 + (3.141592653589793 - u863 + u873) * v17)) * CFrame.Angles(-u863 - (3.141592653589793 - u863 + u873) * v17, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch11 = if not (#u1129 + 3 <= v15) then 140 else 134
                                            end
                                        elseif dispatch11 < 135 then
                                            dispatch11 = if not (v15 < #u1129 + #u1106 + 4) then
                                                140
                                            else
                                                135
                                        else
                                            v17 = TrackUtils.trackSag(u1136, v15, v16, u1150, k25, Config)
                                            v18 = 1 - math.clamp(math.abs(u1114) / 2, 0, 1)
                                            v19 = v15 - (#u1129 + 2)
                                            v20 = 0
                                            dispatch11 = if not (v19 >= 1) then 139 else 136
                                        end
                                    elseif dispatch11 < 140 then
                                        if not (dispatch11 < 138) then
                                            if not (dispatch11 < 139) then
                                                table.insert(v12, (CFrame.new(u1133[v15].WorldPosition, u1133[v16].WorldPosition)) * CFrame.new(0, 0, -u1150[k25] + u1136[v15]) * CFrame.Angles(0, 3.141592653589793, -v3) * (CFrame.new(Value_6, Value_4 - v17 * v18 - v20, 0)))
                                                break
                                            end

                                            v23 = (u1150[k25] - u1136[v15]) / v21
                                            v20 = (u839[v19] + u839[v19 + 1]) * 0.5 * 4 * v23
                                                * (1 - v23)
                                            dispatch11 = 139
                                        elseif dispatch11 < 137 then
                                            dispatch11 = if not (v19 <= #u1106 - 1) then 139 else 137
                                        else
                                            v21 = u1136[v16] - u1136[v15]
                                            dispatch11 = if not (v21 > 0.0001) then 139 else 138
                                        end
                                    elseif dispatch11 < 142 then
                                        if not (dispatch11 < 141) then
                                            v17 = (u1150[k25] - u1136[#u1129 + #u1106 + 4])
                                                / (u1136[#u1129 + #u1106 + 5]
                                                    - u1136[#u1129 + #u1106 + 4])
                                            table.insert(v12, (CFrame.new((HullNode.CFrame * CFrame.new(u823)).Position, u857.WorldPosition)) * CFrame.Angles(0, 0, -v3) * CFrame.new(Value_6, u879 * math.cos(-u875 + (3.141592653589793 - u865 + u875) * v17), u879 * math.sin(-u875 + (3.141592653589793 - u865 + u875) * v17)) * CFrame.Angles(-u875 + (3.141592653589793 + u875 - u865) * v17, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        dispatch11 = if v15 ~= #u1129 + #u1106 + 4 then 142 else 141
                                    else
                                        if not (dispatch11 < 143) then
                                            v17 = 1
                                                - (u1150[k25] - u1136[#u1129 + #u1106 + 6])
                                                    / (u1136[#u1129 + #u1106 + 7]
                                                        - u1136[#u1129 + #u1106 + 6])
                                            table.insert(v12, (CFrame.new(u1129[1].Position, u857.WorldPosition)) * CFrame.Angles(0, 0, -v3) * CFrame.new(Value_6, -u871 * math.cos(u865 * v17), u871 * math.sin(u865 * v17)) * CFrame.Angles(3.141592653589793 - u865 * v17, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v15 ~= #u1129 + #u1106 + 6 then
                                            break
                                        else
                                            dispatch11 = 143
                                        end
                                    end
                                end

                                if dispatchExit10 then
                                    break
                                end
                            end

                            dispatch = 145
                        elseif dispatch < 64 then
                            _next_6 = next
                            v5 = u1129
                            v6 = nil
                            local dispatchExit8 = nil

                            for k23, i27 in _next_6, v5, v6 do
                                local dispatch9 = 61

                                while true do
                                    if not (dispatch9 < 62) then
                                        v9 = u1133[k23].WorldCFrame:ToObjectSpace(u1133[k23 + 1].WorldCFrame).Position
                                        break
                                    end

                                    if k23 == #u1129 then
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
                            Position_13 = HullNode.CFrame:ToObjectSpace(u1118.CFrame).Position
                            Position_14 = HullNode.CFrame:ToObjectSpace(u1129[1].CFrame).Position
                            Position_15 = (HullNode.CFrame:ToObjectSpace(u1129[#u1129].CFrame)).Position
                            Position_16 = HullNode.CFrame:ToObjectSpace(u1106[1].CFrame).Position
                            v8 = Position_13 - Position_15
                            v6 = Position_13 - Position_16
                            v9 = TrackUtils.pyTh(v8.Y, v8.Z)
                            u867 = TrackUtils.revPyTh(v9, u881)
                            u863 = 3.141592653589793 - math.acos(v8.Y / v9)
                                - math.acos(u881 / v9)
                            u795.Position = u829
                                + Vector3.new(0, u1147 * math.cos(u863), -u1147 * (math.sin(u863)))
                            u791.Position = Vector3.new(Position_14.X, Position_13.Y - u877 * math.cos(u863), Position_13.Z + u877 * (math.sin(u863)))
                            v9 = TrackUtils.pyTh(Position_16.Y + u861 - Position_13.Y, v6.Z)
                            v8 = TrackUtils.revPyTh(v9, u877)
                            u873 = math.asin((v6.Y - u861 + u877) / v8)
                            u797.Position = Vector3.new(Position_14.X, Position_13.Y + u877 * math.cos(u873), Position_13.Z - u877 * (math.sin(u873)))
                            Position_17 = HullNode.CFrame:ToObjectSpace(u1122.CFrame).Position
                            Position_18 = HullNode.CFrame:ToObjectSpace(u1106[#u1106].CFrame).Position
                            v7 = Position_17 - Position_14
                            v6 = Position_17 - Position_18
                            v4 = u871 - u879
                            v10 = TrackUtils.pyTh(v7.Y, v7.Z)
                            u869 = TrackUtils.revPyTh(v10, v4)
                            u865 = 3.141592653589793 - math.acos(v7.Y / v10)
                                - math.acos(v4 / v10)
                            u799.Position = Position
                                + Vector3.new(0, u1147 * math.cos(u865), u1147 * (math.sin(u865)))
                            u793.Position = Vector3.new(Position_14.X, Position_17.Y - u879 * math.cos(u865), Position_17.Z - u879 * (math.sin(u865)))
                            v10 = TrackUtils.pyTh(Position_18.Y + u861 - Position_17.Y, v6.Z)
                            v8 = TrackUtils.revPyTh(v10, u879)
                            u875 = math.asin((v6.Y - u861 + u879) / v8)
                            u801.Position = Vector3.new(Position_14.X, Position_17.Y + u879 * math.cos(u875), Position_17.Z + u879 * (math.sin(u875)))
                            v10 = 0
                            _next_7 = next
                            v11 = u1133
                            v13 = nil
                            local dispatchExit9 = nil

                            for k24, i28 in _next_7, v11, v13 do
                                local dispatch10 = 65

                                while true do
                                    if dispatch10 < 73 then
                                        if dispatch10 < 69 then
                                            if dispatch10 < 67 then
                                                if dispatch10 < 66 then
                                                    dispatch10 = if not (k24 <= #u1129) then 67 else 66
                                                else
                                                    i28.WorldPosition = u1129[k24].Position
                                                    v15 = i28.Position
                                                    v17 = u1140[k24]
                                                    i28.Position = v15 + Vector3.new(v17, u1147, 0)
                                                    v10 = v10
                                                        + (i28.WorldPosition - u1133[math.clamp(k24 - 1, 1, #u1133)].WorldPosition).Magnitude
                                                    dispatch10 = 80
                                                end
                                            elseif dispatch10 < 68 then
                                                dispatch10 = if k24 ~= #u1129 + 1 then 69 else 68
                                            else
                                                v10 = v10 + u871 * u863
                                                dispatch10 = 80
                                            end
                                        elseif dispatch10 < 71 then
                                            if dispatch10 < 70 then
                                                dispatch10 = if k24 ~= #u1129 + 2 then 71 else 70
                                            else
                                                v10 = v10 + u867
                                                dispatch10 = 80
                                            end
                                        elseif dispatch10 < 72 then
                                            dispatch10 = if k24 ~= #u1129 + 3 then 73 else 72
                                        else
                                            v10 = v10 + u877 * (u873 + 3.141592653589793 - u863)
                                            dispatch10 = 80
                                        end
                                    elseif dispatch10 < 77 then
                                        if dispatch10 < 75 then
                                            if dispatch10 < 74 then
                                                dispatch10 = if not (#u1129 + 4 <= k24) then 76 else 74
                                            else
                                                v17 = #u1129
                                                dispatch10 = if not (k24 <= v17 + #u1106 + 4) then
                                                    76
                                                else
                                                    75
                                            end
                                        elseif dispatch10 < 76 then
                                            v10 = v10
                                                + (i28.WorldPosition - u1133[k24 - 1].WorldPosition).Magnitude
                                            dispatch10 = 80
                                        else
                                            v17 = #u1129
                                            dispatch10 = if k24 ~= v17 + #u1106 + 5 then 78 else 77
                                        end
                                    elseif not (dispatch10 < 79) then
                                        if not (dispatch10 < 80) then
                                            u1136[k24] = v10
                                            break
                                        end

                                        v10 = v10 + u869
                                        dispatch10 = 80
                                    elseif dispatch10 < 78 then
                                        v10 = v10 + u879 * (u875 + 3.141592653589793 - u865)
                                        dispatch10 = 80
                                    else
                                        v17 = #u1129
                                        dispatch10 = if k24 ~= v17 + #u1106 + 6 then 80 else 79
                                    end
                                end

                                if dispatchExit9 then
                                    break
                                end
                            end

                            dispatch = 82
                        end
                    elseif dispatch < 148 then
                        if not (dispatch < 147) then
                            TrackUtils.OffScreen(u883, u885, u887, u889, u859, u1144, u561)
                            return
                        end

                        TrackUtils.LQorDestroyed(u883, u885, u887, u889, u859, u32, u38, v)

                        return
                    else
                        if not (dispatch < 151) then
                            u16:Disconnect()
                            return
                        end

                        v2 = next
                        v12 = u15
                        v22 = nil
                        local dispatchExit12 = nil

                        for k26, i31 in v2, v12, v22 do
                            local dispatch13 = 149

                            while true do
                                i31:Disconnect()
                                break
                            end

                            if dispatchExit12 then
                                break
                            end
                        end

                        dispatch = 151
                    end
                end
            end)
        end)
    end
end

return v1
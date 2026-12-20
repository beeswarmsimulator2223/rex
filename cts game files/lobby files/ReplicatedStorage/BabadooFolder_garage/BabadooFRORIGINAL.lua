-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooFRORIGINAL
-- Decompile time: 83.03 ms

local v1 = {}
local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
local TrackUtils = require(script.Parent.TrackUtils)
local TrackEffects = require(script.Parent.TrackEffects)

function v1.createBaba(a1)
    -- Line: 8
    -- upvalues: TrackUtils (val), TrackEffects (val), RunService (val), LocalPlayer (val)
    local u2 = RaycastParams.new()
    u2.ExcludeInstances = {a1}
    u2.RespectCanCollide = true
    local u6 = {}
    local u7 = nil
    local HullNode = a1.HullNode
    local Config = a1.Hull[a1.HullStr.Value].Config
    local Value = Config.SpringLength.Value
    local Value_2 = Config.SpringLengthOffset.Value
    local u23 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u29 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks.Value
    local Value_4 = Config.TracksOffsetAbs.Value
    local Value_5 = Config.TrackThickness.Value
    local u36 = true
    local _next = next
    local Children, Children_2 = a1.WheelsFolder:GetChildren()

    for k, v in _next, Children, Children_2 do
        local Value_6 = Config.TracksOffset.Value

        if v.Name == "Right" then
            Value_6 = -Value_6
        end

        task.defer(function()
            -- Line: 29
            -- upvalues: v (val), Config (val), TrackUtils (upval), a1 (val), Value_3 (val), u6 (val), HullNode (val)
            -- upvalues: Value_5 (val), TrackEffects (upval), u7 (ref), RunService (upval), k (val), u36 (ref), u2 (val)
            -- upvalues: Value (val), Value_2 (val), LocalPlayer (upval), u23 (val), u29 (val), Value_6 (ref)
            -- upvalues: Value_4 (val)
            local v1, v2
            local u0 = 0
            local u13 = v.Wheel.Size.Y / 2
            local u14 = {}
            local u15 = {}
            local u16 = {}
            local u18 = {}
            local u19 = {}
            local u20 = {}
            local u22 = {}
            local u28 = -u13 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u20, u22, 52, u6)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k2, i in _next, Children, Children_2 do
                if i.Name == "WheelFollow" then
                    i.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    i.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

                    table.insert(u14, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u28, 0)

                    table.insert(u16, v1)
                elseif i.Name == "Wheel" then
                    table.insert(u15, i)
                end
            end

            table.sort(
                u14,
                function(a1_2, a2) -- Line: 56; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k3, j in next, u14 do
                if v.Name ~= "Right" then
                    table.insert(u19, (u14[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u19, -(u14[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            table.sort(
                u16,
                function(a1_2, a2) -- Line: 72; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.WorldCFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.WorldCFrame).Position.Z
                end
            )

            local RearWheel = v.RearWheel
            local FrontWheel = v.FrontWheel
            RearWheel.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            RearWheel.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            FrontWheel.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            FrontWheel.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            local u109 = Vector3.new(HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
            local u136 = Vector3.new(HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z)
            local Position = HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position
            local u175 = Vector3.new(HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u14[#u14].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u14[#u14].CFrame)).Position.Z)
            local u180 = Instance.new("Attachment", HullNode)
            local u185 = Instance.new("Attachment", HullNode)

            table.insert(u16, u180)
            table.insert(u16, u185)

            local u198 = Instance.new("Attachment", HullNode)
            u198.Name = "testtest"

            table.insert(u16, u198)

            local u208 = Instance.new("Attachment", HullNode)
            table.insert(u16, u208)

            for k4, k5 in next, u14 do
                v2 = Instance.new("Attachment", u16[#u14 - (k4 - 1)].Parent)
                v2.Position = Vector3.new(0, -u28, 0)

                table.insert(u16, v2)
            end

            local u226 = Instance.new("Attachment", HullNode)
            table.insert(u16, u226)

            local u236 = Instance.new("Attachment", HullNode)
            local u241 = Instance.new("Attachment", HullNode)
            local u246 = Instance.new("Attachment", HullNode)

            table.insert(u16, u246)
            table.insert(u16, u241)
            table.insert(u16, u236)

            u236.Name = "lastAttach"
            local u268 = Instance.new("Attachment", HullNode)
            u268.Name = "haha"
            local X_4 = HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position.X
            local Y_4 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position.Y
            local v3 = (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z - 50
            u268.Position = Vector3.new(X_4, Y_4, v3)
            local u304 = Instance.new("Attachment", HullNode)
            u304.Name = "haha"
            local X_5 = HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position.X
            local Y_5 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position.Y
            v3 = (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z + 50
            u304.Position = Vector3.new(X_5, Y_5, v3)
            local u339 = Instance.new("Attachment", HullNode)
            u339.Name = "haha"
            u339.Position = u175 + Vector3.new(0, 0, -50)
            local u348 = Instance.new("Attachment", HullNode)
            u348.Name = "haha"
            u348.Position = Position + Vector3.new(0, 0, 50)
            local u353 = nil
            local u354 = nil
            local u355 = nil
            local u356 = nil
            local u358 = nil
            local u359 = nil
            local u371 = (FrontWheel.Size.Y + Value_5) / 2
                - Config.FrontWheelTrackOffsetStuds.Value
            local u375 = u13 - Value_5 / 2
            local u384 = (RearWheel.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u385 = u375 - u384
            local u394, u395, u396, u397 = TrackEffects.ParticleDirt(u16[#u14], u246, u198, u16[1])
            local u398 = {}

            for k6, n in next, u16 do
                if k6 <= #u14 then
                    table.insert(u398, (TrackEffects.ParticleDust(n)))
                end
            end

            local u411 = TrackEffects.getDustProperties()
            local Value_7 = Config.RearWheelTrackOffsetStuds.Value
            local Value_8 = Config.FrontWheelTrackOffsetStuds.Value
            local u418 = {}
            local u419 = {}
            local u420 = {}
            local u421 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_5 = next
            local Children_3, Children_4 = v:GetChildren()

            for k7, m in _next_5, Children_3, Children_4 do
                if m.Name ~= "Wheel" then
                    table.insert(u418, m)
                    table.insert(u419, (HullNode.CFrame:ToObjectSpace(m.CFrame)))
                    table.insert(u420, 0)

                    if m.Name == "WheelFollow" then
                        table.insert(u421, m)
                    end
                end
            end

            local X_6 = HullNode.CFrame:ToObjectSpace(u418[2].CFrame).Position.X
            u7 = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 161
                -- upvalues: a1 (upval), k (upval), u36 (upval), TrackUtils (upval), HullNode (upval), u418 (val)
                -- upvalues: u421 (val), u420 (val), v (upval), u419 (val), Value_7 (val), Value_8 (val), u2 (upval)
                -- upvalues: Value (upval), Value_2 (upval), Value_5 (upval), LocalPlayer (upval), u109 (ref), u14 (val)
                -- upvalues: FrontWheel (ref), u136 (ref), RearWheel (ref), Position (ref), u175 (ref), u0 (ref)
                -- upvalues: u13 (val), u15 (val), u7 (upval), u394 (val), u395 (val), u396 (val), u397 (val)
                -- upvalues: u398 (val), u411 (val), u16 (val), u355 (ref), u385 (ref), u208 (val), u375 (ref)
                -- upvalues: u353 (ref), u180 (ref), u28 (val), u185 (ref), u384 (ref), u358 (ref), u198 (ref)
                -- upvalues: u371 (ref), u356 (ref), u226 (val), u354 (ref), u236 (ref), u241 (ref), u359 (ref)
                -- upvalues: u246 (ref), u19 (val), u18 (val), u20 (val), u23 (upval), u29 (upval), Value_3 (upval)
                -- upvalues: u22 (val), Value_6 (upval), Value_4 (upval), u268 (ref), u339 (ref), u348 (ref), u304 (ref)
                -- upvalues: u6 (upval)
                local Instance_2, Lifetime, Parent, Position_11, Position_12, Position_13, Position_14, Size,
                    Transparency, _next, _next_2, _next_3, _next_4, _next_5, _next_6, _next_7, v1, v2, v3, v4, v5, v6,
                    v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22
                local dispatch = 0

                while true do
                    if dispatch < 34 then
                        if dispatch < 12 then
                            if dispatch < 3 then
                                if dispatch < 1 then
                                    dispatch = if not a1:FindFirstChild("HullNode") then 129 else 1
                                elseif dispatch < 2 then
                                    dispatch = if k ~= 1 then 3 else 2
                                else
                                    u36 = TrackUtils.onScreen(HullNode)
                                    dispatch = 3
                                end
                            elseif dispatch < 5 then
                                dispatch = if dispatch < 4 then
                                    if not u36 then 128 else 4
                                else
                                    if u418[1].Transparency ~= 1 then 9 else 5
                            elseif dispatch < 9 then
                                _next = next
                                v13 = u418
                                v16 = nil
                                local dispatchExit = nil

                                for k15, i13 in _next, v13, v16 do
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
                            else
                                v2 = 0
                                _next_2 = next
                                v16 = u421
                                v17 = nil
                                local dispatchExit2 = nil

                                for k16, i14 in _next_2, v16, v17 do
                                    local dispatch3 = 10

                                    while true do
                                        v20 = i14.ObjVal.Value
                                        v2 = v2
                                            + v20.CFrame:vectorToObjectSpace(v20.AssemblyAngularVelocity).X
                                                * v20.Size.Y
                                                / 2
                                        break
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 12
                            end
                        elseif dispatch < 17 then
                            if dispatch < 15 then
                                v2 = v2 / #u421
                                _next_3 = next
                                v16 = u418
                                v17 = nil
                                local dispatchExit3 = nil

                                for k17, i15 in _next_3, v16, v17 do
                                    local dispatch4 = 13

                                    while true do
                                        v21 = TrackUtils.wheelPosUpdate
                                        v4 = HullNode
                                        v5 = v.Name
                                        v9 = u420[k17]
                                        u420[k17] = (v21(k17, i15, v4, v5, u419, v2, a1_2, v9, Value_7, Value_8, u2, Value, Value_2, Value_5))
                                        break
                                    end

                                    if dispatchExit3 then
                                        break
                                    end
                                end

                                dispatch = 15
                            else
                                dispatch = if dispatch < 16 then
                                    if not shared.RenderTracks.Value then 17 else 16
                                else
                                    if shared.HQTracks.Value == true then 19 else 17
                            end
                        elseif dispatch < 19 then
                            dispatch = if dispatch < 18 then
                                if a1.Name ~= "Chassis" .. LocalPlayer.Name then 127 else 18
                            else
                                if shared.HQTracks.Value ~= true then 127 else 19
                        elseif dispatch < 20 then
                            v2 = {}
                            u109 = Vector3.new((HullNode.CFrame:ToObjectSpace(u14[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame)).Position.Z)
                            u136 = Vector3.new((HullNode.CFrame:ToObjectSpace(u14[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(RearWheel.CFrame)).Position.Z)
                            Position = HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position
                            u175 = Vector3.new((HullNode.CFrame:ToObjectSpace(u14[1].CFrame)).Position.X, (HullNode.CFrame:ToObjectSpace(u14[#u14].CFrame)).Position.Y, (HullNode.CFrame:ToObjectSpace(u14[#u14].CFrame)).Position.Z)
                            _, _, v17 = HullNode.CFrame:ToOrientation()
                            u0 = TrackUtils.rotSpeed(a1, u13, HullNode.CFrame:ToObjectSpace(u14[1].CFrame).X, u15, u7, v)
                            dispatch = if shared.TrackParticles.Value ~= 1 then 34 else 20
                        else
                            u394.Rate = math.clamp(math.floor(-u0), 0, 20)
                            u395.Rate = math.clamp(math.floor(-u0), 0, 20)
                            u396.Rate = math.clamp(math.floor(u0), 0, 20)
                            u397.Rate = math.clamp(math.floor(u0), 0, 20)
                            _next_4 = next
                            v19 = u398
                            v20 = nil
                            local dispatchExit4 = nil
                            v1 = a1_2

                            for k18, i16 in _next_4, v19, v20 do
                                local dispatch5 = 21

                                while true do
                                    if dispatch5 < 27 then
                                        if dispatch5 < 24 then
                                            if dispatch5 < 22 then
                                                Parent = i16.Parent
                                                v13 = RaycastParams.new()
                                                v13.CollisionGroup = "2MAP"
                                                v13.IgnoreWater = false
                                                v3 = workspace:Raycast(Parent.WorldPosition, -Parent.WorldCFrame.UpVector, v13)
                                                dispatch5 = if not v3 then 32 else 22
                                            elseif dispatch5 < 23 then
                                                dispatch5 = if not u411[v3.Material] then 24 else 23
                                            else
                                                Size = u411[v3.Material].Size
                                                dispatch5 = if Size then 25 else 24
                                            end
                                        elseif dispatch5 < 25 then
                                            Size = NumberSequence.new({
                                                NumberSequenceKeypoint.new(0, 2.5),
                                                (NumberSequenceKeypoint.new(1, 4)),
                                            })
                                            dispatch5 = 25
                                        elseif dispatch5 < 26 then
                                            dispatch5 = if not u411[v3.Material] then 27 else 26
                                        else
                                            Transparency = u411[v3.Material].Transparency
                                            dispatch5 = if Transparency then 28 else 27
                                        end
                                    elseif not (dispatch5 < 30) then
                                        if not (dispatch5 < 31) then
                                            if not (dispatch5 < 32) then
                                                i16.Rate = 0
                                                break
                                            end

                                            Instance_2 = v3.Instance
                                            v6 = ColorSequence.new({
                                                ColorSequenceKeypoint.new(0, Instance_2.Color),
                                                (ColorSequenceKeypoint.new(1, Instance_2.Color)),
                                            })
                                            v8 = math.floor((math.abs((math.max(u0, a1.HullNode.AssemblyLinearVelocity.Magnitude)) / 6)))
                                            i16.Rate = math.clamp(v8, 0, 6)
                                            i16.Size = Size
                                            i16.Transparency = Transparency
                                            i16.Color = v6
                                            i16.Lifetime = Lifetime
                                            break
                                        end

                                        Lifetime = NumberRange.new(1, 1)
                                        dispatch5 = 31
                                    elseif dispatch5 < 28 then
                                        Transparency = NumberSequence.new({
                                            NumberSequenceKeypoint.new(0, 1),
                                            NumberSequenceKeypoint.new(0.1, 0.9),
                                            (NumberSequenceKeypoint.new(1, 1)),
                                        })
                                        dispatch5 = 28
                                    elseif dispatch5 < 29 then
                                        dispatch5 = if not u411[v3.Material] then 30 else 29
                                    else
                                        Lifetime = u411[v3.Material].Lifetime
                                        dispatch5 = if Lifetime then 31 else 30
                                    end
                                end

                                if dispatchExit4 then
                                    break
                                end
                            end

                            dispatch = 34
                        end
                    elseif dispatch < 44 then
                        if dispatch < 40 then
                            if dispatch < 38 then
                                _next_5 = next
                                v19 = u14
                                v20 = nil
                                local dispatchExit5 = nil

                                for k19, i17 in _next_5, v19, v20 do
                                    local dispatch6 = 35

                                    while true do
                                        if not (dispatch6 < 36) then
                                            v3 = u16[k19].WorldCFrame:ToObjectSpace(u16[k19 + 1].WorldCFrame).Position
                                            break
                                        end

                                        if k19 == #u14 then
                                            break
                                        else
                                            dispatch6 = 36
                                        end
                                    end

                                    if dispatchExit5 then
                                        break
                                    end
                                end

                                dispatch = 38
                            elseif dispatch < 39 then
                                Position_11 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position
                                Position_12 = HullNode.CFrame:ToObjectSpace(u14[1].CFrame).Position
                                Position_13 = HullNode.CFrame:ToObjectSpace(u14[#u14].CFrame).Position
                                v21 = Position_11 - Position_13
                                v22 = TrackUtils.pyTh(v21.Y, v21.Z)
                                u355 = TrackUtils.revPyTh(v22, u385)
                                v3 = (math.acos(v21.Y / v22)) - math.acos(u385 / v22)
                                dispatch = if not (v3 < 0) then 40 else 39
                            else
                                u208.Position = u175
                                    + Vector3.new(0, 2 * u375 - u375 * math.cos(v3), -u375 * (math.sin(v3)))
                                dispatch = 41
                            end
                        elseif dispatch < 42 then
                            if dispatch < 41 then
                                u208.Position = u175
                                    + Vector3.new(0, u375 * math.cos(v3), u375 * (math.sin(v3)))
                                dispatch = 41
                            else
                                u353 = 3.141592653589793 - math.acos(v21.Y / v22)
                                    - math.acos(u385 / v22)
                                u180.Position = u175
                                    + Vector3.new(0, u28 * math.cos(u353), -u28 * (math.sin(u353)))
                                u185.Position = Vector3.new(Position_12.X, Position_11.Y - u384 * math.cos(u353), Position_11.Z + u384 * (math.sin(u353)))
                                v22 = TrackUtils.pyTh(Position_13.Y + u375 - Position_11.Y, v21.Z)
                                v20 = TrackUtils.revPyTh(v22, u384)
                                u358 = math.asin((v21.Y - u375 + u384) / v20)
                                u198.Position = Vector3.new(Position_12.X, Position_11.Y + u384 * math.cos(u358), Position_11.Z - u384 * (math.sin(u358)))
                                Position_14 = HullNode.CFrame:ToObjectSpace(FrontWheel.CFrame).Position
                                v21 = Position_14 - Position_12
                                v20 = u375 - u371
                                v18 = TrackUtils.pyTh(v21.Y, v21.Z)
                                u356 = TrackUtils.revPyTh(v18, v20)
                                v4 = (math.acos(v21.Y / v18)) - math.acos(v20 / v18)
                                dispatch = if not (v4 < 0) then 43 else 42
                            end
                        else
                            if dispatch < 43 then
                                u226.Position = Position
                                    + Vector3.new(0, 2 * u375 - u375 * math.cos(v4), u375 * (math.sin(v4)))
                            else
                                u226.Position = Position
                                    + Vector3.new(0, u375 * math.cos(v4), -u375 * (math.sin(v4)))
                            end

                            dispatch = 44
                        end
                    elseif dispatch < 127 then
                        if dispatch < 70 then
                            u354 = 3.141592653589793 - math.acos(v21.Y / v18)
                                - math.acos(v20 / v18)
                            u236.Position = Position
                                + Vector3.new(0, u28 * math.cos(u354), u28 * (math.sin(u354)))
                            u241.Position = Vector3.new(Position_12.X, Position_14.Y - u371 * math.cos(u354), Position_14.Z - u371 * (math.sin(u354)))
                            v20 = TrackUtils.pyTh(Position_12.Y + u375 - Position_14.Y, v21.Z)
                            v18 = TrackUtils.revPyTh(v20, u371)
                            u359 = math.asin((v21.Y - u375 + u371) / v18)
                            u246.Position = Vector3.new(Position_12.X, Position_14.Y + u371 * math.cos(u359), Position_14.Z + u371 * (math.sin(u359)))
                            v22 = 0
                            _next_6 = next
                            v6 = u16
                            v7 = nil
                            local dispatchExit6 = nil

                            for k20, i18 in _next_6, v6, v7 do
                                local dispatch7 = 45

                                while true do
                                    if dispatch7 < 57 then
                                        if dispatch7 < 51 then
                                            if dispatch7 < 48 then
                                                if dispatch7 < 46 then
                                                    dispatch7 = if not (k20 <= #u14) then 47 else 46
                                                elseif dispatch7 < 47 then
                                                    i18.WorldPosition = u14[k20].Position
                                                    v10 = i18.Position
                                                    v12 = u19[k20]
                                                    i18.Position = v10 + Vector3.new(v12, u28, 0)
                                                    v22 = v22
                                                        + (i18.WorldPosition - u16[math.clamp(k20 - 1, 1, #u16)].WorldPosition).Magnitude
                                                    dispatch7 = 68
                                                else
                                                    dispatch7 = if k20 ~= #u14 + 1 then 49 else 48
                                                end
                                            elseif dispatch7 < 49 then
                                                v22 = v22 + u375 * u353
                                                dispatch7 = 68
                                            elseif dispatch7 < 50 then
                                                dispatch7 = if k20 ~= #u14 + 2 then 51 else 50
                                            else
                                                v22 = v22 + u355
                                                dispatch7 = 68
                                            end
                                        elseif dispatch7 < 54 then
                                            if dispatch7 < 52 then
                                                dispatch7 = if k20 ~= #u14 + 3 then 53 else 52
                                            elseif dispatch7 < 53 then
                                                v22 = v22 + u384 * (u358 + 3.141592653589793 - u353)
                                                dispatch7 = 68
                                            else
                                                dispatch7 = if k20 ~= #u14 + 4 then 55 else 54
                                            end
                                        elseif dispatch7 < 55 then
                                            v22 = v22
                                                + (u16[k20 - 1].WorldPosition - i18.WorldPosition).Magnitude
                                            dispatch7 = 68
                                        elseif dispatch7 < 56 then
                                            dispatch7 = if k20 ~= #u14 + 5 then 57 else 56
                                        else
                                            i18.WorldPosition = u14[#u14].Position
                                            v10 = i18.Position
                                            v12 = u19[#u14]
                                            v14 = -u28
                                            i18.Position = v10 + Vector3.new(v12, v14, 0)
                                            v22 = v22 + u375 * math.abs(v3)
                                            dispatch7 = 68
                                        end
                                    elseif dispatch7 < 63 then
                                        if dispatch7 < 60 then
                                            if dispatch7 < 58 then
                                                dispatch7 = if not (#u14 + 6 <= k20) then 60 else 58
                                            elseif dispatch7 < 59 then
                                                dispatch7 = if not (k20 <= #u14 * 2 + 4) then 60 else 59
                                            else
                                                i18.WorldPosition = u14[#u14 * 2 + 5 - k20].Position
                                                v10 = i18.Position
                                                v12 = u19[#u14 * 2 + 5 - k20]
                                                v14 = -u28
                                                i18.Position = v10 + Vector3.new(v12, v14, 0)
                                                v22 = v22
                                                    + (i18.WorldPosition - u16[k20 - 1].WorldPosition).Magnitude
                                                dispatch7 = 68
                                            end
                                        elseif dispatch7 < 61 then
                                            dispatch7 = if k20 ~= #u14 * 2 + 5 then 62 else 61
                                        elseif dispatch7 < 62 then
                                            v22 = v22 + u375 * math.abs(v4)
                                            dispatch7 = 68
                                        else
                                            dispatch7 = if k20 ~= #u14 * 2 + 6 then 64 else 63
                                        end
                                    elseif dispatch7 < 66 then
                                        if dispatch7 < 64 then
                                            v22 = v22
                                                + (u16[k20 - 1].WorldPosition - i18.WorldPosition).Magnitude
                                            dispatch7 = 68
                                        elseif dispatch7 < 65 then
                                            dispatch7 = if k20 ~= #u14 * 2 + 7 then 66 else 65
                                        else
                                            v22 = v22 + u371 * (u359 + 3.141592653589793 - u354)
                                            dispatch7 = 68
                                        end
                                    elseif dispatch7 < 67 then
                                        dispatch7 = if k20 ~= #u14 * 2 + 8 then 68 else 67
                                    else
                                        if not (dispatch7 < 68) then
                                            u18[k20] = v22
                                            break
                                        end

                                        v22 = v22 + u356
                                        dispatch7 = 68
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch = 70
                        else
                            if not (dispatch < 126) then
                                workspace:BulkMoveTo(u20, v2, Enum.BulkMoveMode.FireCFrameChanged)
                                return
                            end

                            v22 = v22 + u375 * u354
                            u18[#u14 * 2 + 9] = v22
                            _next_7 = next
                            v6 = u20
                            v7 = nil
                            local dispatchExit7 = nil

                            for k21, i19 in _next_7, v6, v7 do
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
                                                            if (u23:GetAttribute("Health")) <= 0 then 76 else 73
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
                                                    i19.Transparency = 1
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
                                                i19.Transparency = 0
                                                dispatch8 = 85
                                            else
                                                dispatch8 = if dispatch8 < 79 then
                                                    if v.Name ~= "Right" then 85 else 79
                                                else
                                                    if (u29:GetAttribute("Health")) <= 0 then 83 else 80
                                            end
                                        elseif dispatch8 < 89 then
                                            if dispatch8 < 86 then
                                                if dispatch8 < 84 then
                                                    i19.Transparency = 1
                                                    dispatch8 = 85
                                                elseif dispatch8 < 85 then
                                                    i19.Transparency = 0
                                                    dispatch8 = 85
                                                else
                                                    v22 = u18[#u18] / Value_3 * (k21 - 1)
                                                    v10 = 1
                                                    dispatch8 = if k21 ~= 1 then 87 else 86
                                                end
                                            elseif dispatch8 < 87 then
                                                u22[k21] = u22[k21] + -v1 * u0
                                                dispatch8 = 88
                                            elseif dispatch8 < 88 then
                                                u22[k21] = u22[1] + v22
                                                dispatch8 = 88
                                            else
                                                v12 = u22[k21]
                                                dispatch8 = if not (u18[#u18] < v12) then 90 else 89
                                            end
                                        elseif dispatch8 < 92 then
                                            if dispatch8 < 90 then
                                                u22[k21] = u22[k21] - u18[#u18]
                                                dispatch8 = 90
                                            elseif dispatch8 < 91 then
                                                dispatch8 = if not (u22[k21] < 0) then 92 else 91
                                            else
                                                u22[k21] = u22[k21] + u18[#u18]
                                                dispatch8 = 92
                                            end
                                        elseif dispatch8 < 98 then
                                            if dispatch8 < 97 then
                                                v12 = #u16
                                                local dispatchExit8 = nil

                                                for i20 = 1, v12 do
                                                    local dispatch9 = 93

                                                    while true do
                                                        if dispatch9 < 94 then
                                                            v15 = u22[k21]

                                                            if not (u18[i20] < v15) then
                                                                break
                                                            else
                                                                dispatch9 = 94
                                                            end
                                                        else
                                                            if not (dispatch9 < 95) then
                                                                v10 = i20
                                                                break
                                                            end

                                                            if not (u22[k21] < u18[i20 + 1]) then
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
                                                v11 = v10 + 1
                                                dispatch8 = if not (#u16 < v11) then 99 else 98
                                            end
                                        elseif dispatch8 < 99 then
                                            v11 = 1
                                            dispatch8 = 99
                                        else
                                            dispatch8 = if not (v10 <= #u14 + 1) then 101 else 100
                                        end
                                    elseif dispatch8 < 112 then
                                        if dispatch8 < 106 then
                                            if dispatch8 < 103 then
                                                if dispatch8 < 101 then
                                                    dispatch8 = if v10 ~= #u14 then 102 else 101
                                                else
                                                    if not (dispatch8 < 102) then
                                                        table.insert(v2, (CFrame.new(u16[v10].WorldPosition, u16[v11].WorldPosition)) * CFrame.new(0, 0, -u22[k21] + u18[v10]) * CFrame.Angles(3.141592653589793, 0, v17) * (CFrame.new(Value_6, Value_4, 0)))
                                                        break
                                                    end

                                                    dispatch8 = if v10 ~= #u14 * 2 + 7 then 103 else 102
                                                end
                                            elseif dispatch8 < 104 then
                                                dispatch8 = if v10 ~= #u14 then 105 else 104
                                            elseif dispatch8 < 105 then
                                                v22 = (u22[k21] - u18[#u14])
                                                    / (u18[#u14 + 1] - u18[#u14])
                                                table.insert(v2, (CFrame.new(HullNode.CFrame * CFrame.new(u175).Position, u268.WorldPosition)) * CFrame.Angles(0, 0, v17) * CFrame.new(-Value_6, -u375 * math.cos(u353 * v22), u375 * math.sin(u353 * v22)) * CFrame.Angles(-u353 * v22, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch8 = if v10 ~= #u14 + 2 then 107 else 106
                                            end
                                        elseif dispatch8 < 109 then
                                            if dispatch8 < 107 then
                                                v21 = (u22[k21] - u18[#u14 + 2])
                                                    / (u18[#u14 + 3] - u18[#u14 + 2])
                                                table.insert(v2, (CFrame.new((HullNode.CFrame * CFrame.new(u136)).Position, u268.WorldPosition)) * CFrame.Angles(0, 0, v17) * CFrame.new(-Value_6, -u384 * math.cos(u353 + (3.141592653589793 - u353 + u358) * v21), u384 * math.sin(u353 + (3.141592653589793 - u353 + u358) * v21)) * CFrame.Angles(-u353 - (3.141592653589793 - u353 + u358) * v21, 0, 3.141592653589793) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                if not (dispatch8 < 108) then
                                                    table.insert(v2, (CFrame.new(u16[v10].WorldPosition, u16[v11].WorldPosition)) * CFrame.new(0, 0, -u22[k21] + u18[v10]) * CFrame.Angles(0, 3.141592653589793, -v17) * (CFrame.new(Value_6, Value_4, 0)))
                                                    break
                                                end

                                                dispatch8 = if v10 ~= #u14 + 3 then 109 else 108
                                            end
                                        elseif dispatch8 < 110 then
                                            dispatch8 = if v10 ~= #u14 + 4 then 113 else 110
                                        else
                                            if not (dispatch8 < 111) then
                                                table.insert(v2, (CFrame.new(HullNode.CFrame * CFrame.new(u175).Position, u339.WorldPosition)) * CFrame.Angles(0, 0, v17) * CFrame.new(-Value_6, 2 * u375 - u375 * math.cos(v3 * v20), -u375 * math.sin(v3 * v20)) * CFrame.Angles(v3 * v20, 3.141592653589793, 0) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            end

                                            v20 = 1
                                                - (u22[k21] - u18[#u14 + 4])
                                                    / (u18[#u14 + 5] - u18[#u14 + 4])
                                            dispatch8 = if not (v3 < 0) then 112 else 111
                                        end
                                    elseif dispatch8 < 118 then
                                        if dispatch8 < 115 then
                                            if dispatch8 < 113 then
                                                table.insert(v2, (CFrame.new(HullNode.CFrame * CFrame.new(u175).Position, u339.WorldPosition)) * CFrame.Angles(0, 0, v17) * CFrame.new(-Value_6, u375 * math.cos(v3 * v20), u375 * math.sin(v3 * v20)) * CFrame.Angles(v3 * v20, 3.141592653589793, 0) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            else
                                                dispatch8 = if dispatch8 < 114 then
                                                    if not (#u14 + 4 < v10) then 115 else 114
                                                else
                                                    if v10 < #u14 * 2 + 4 then 116 else 115
                                            end
                                        elseif dispatch8 < 116 then
                                            dispatch8 = if v10 ~= #u14 * 2 + 5 then 117 else 116
                                        elseif dispatch8 < 117 then
                                            table.insert(v2, (CFrame.new(u16[v10].WorldPosition, u16[v11].WorldPosition)) * CFrame.new(0, 0, -u22[k21] + u18[v10]) * CFrame.Angles(0, 3.141592653589793, -v17) * (CFrame.new(Value_6, Value_4, 0)))
                                            break
                                        else
                                            dispatch8 = if v10 ~= #u14 * 2 + 4 then 121 else 118
                                        end
                                    elseif dispatch8 < 121 then
                                        if not (dispatch8 < 119) then
                                            if not (dispatch8 < 120) then
                                                table.insert(v2, (CFrame.new(u14[1].Position, u348.WorldPosition)) * CFrame.Angles(0, 0, -v17) * CFrame.new(Value_6, u375 * math.cos(v4 * v19), u375 * math.sin(v4 * v19)) * CFrame.Angles(v4 * v19, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                                break
                                            end

                                            table.insert(v2, (CFrame.new(u14[1].Position, u348.WorldPosition)) * CFrame.Angles(0, 0, -v17) * CFrame.new(Value_6, 2 * u375 - u375 * math.cos(v4 * v19), -u375 * math.sin(v4 * v19)) * CFrame.Angles(v4 * v19, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        v19 = (u22[k21] - u18[#u14 * 2 + 4])
                                            / (u18[#u14 * 2 + 5] - u18[#u14 * 2 + 4])
                                        dispatch8 = if not (v4 < 0) then 120 else 119
                                    elseif dispatch8 < 123 then
                                        if not (dispatch8 < 122) then
                                            v18 = (u22[k21] - u18[#u14 * 2 + 6])
                                                / (u18[#u14 * 2 + 7] - u18[#u14 * 2 + 6])
                                            table.insert(v2, (CFrame.new((HullNode.CFrame * CFrame.new(u109)).Position, u304.WorldPosition)) * CFrame.Angles(0, 0, -v17) * CFrame.new(Value_6, u371 * math.cos(-u359 + (3.141592653589793 - u354 + u359) * v18), u371 * math.sin(-u359 + (3.141592653589793 - u354 + u359) * v18)) * CFrame.Angles(-u359 + (3.141592653589793 + u359 - u354) * v18, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        dispatch8 = if v10 ~= #u14 * 2 + 6 then 123 else 122
                                    else
                                        if not (dispatch8 < 124) then
                                            v12 = 1
                                                - (u22[k21] - u18[#u14 * 2 + 8])
                                                    / (u18[#u14 * 2 + 9] - u18[#u14 * 2 + 8])
                                            table.insert(v2, (CFrame.new(u14[1].Position, u304.WorldPosition)) * CFrame.Angles(0, 0, -v17) * CFrame.new(Value_6, -u375 * math.cos(u354 * v12), u375 * math.sin(u354 * v12)) * CFrame.Angles(3.141592653589793 - u354 * v12, 0, 0) * (CFrame.new(0, Value_4, 0)))
                                            break
                                        end

                                        if v10 ~= #u14 * 2 + 8 then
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
                        end
                    elseif dispatch < 129 then
                        if not (dispatch < 128) then
                            TrackUtils.OffScreen(u394, u395, u396, u397, u398, u20, u418)
                            return
                        end

                        TrackUtils.LQorDestroyed(u394, u395, u396, u397, u398, u23, u29, v)

                        return
                    else
                        if not (dispatch < 132) then
                            u7:Disconnect()
                            return
                        end

                        v2 = next
                        v13 = u6
                        v16 = nil
                        local dispatchExit9 = nil

                        for k22, i21 in v2, v13, v16 do
                            local dispatch10 = 130

                            while true do
                                i21:Disconnect()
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
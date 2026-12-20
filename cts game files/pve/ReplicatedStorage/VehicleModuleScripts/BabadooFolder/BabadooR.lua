-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooR
-- Decompile time: 83.71 ms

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
    local u44 = true
    local u51 = TrackUtils.makeActivityGate(a1, u31_2, u37, u15)
    local Value_6 = shared.TrackParticles.Value

    table.insert(
        u15,
        (shared.TrackParticles.Changed:Connect(function(a1) -- Line: 53; upvalues: Value_6 (ref)
            Value_6 = a1
        end))
    )

    u31 = u31 + 1
    local u68 = u31 % 3
    local u69 = {frame = -1}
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
            -- upvalues: HullNode (val), Value_5 (val), TrackEffects (upval), Value_7 (ref), Value_4 (val), u51 (val)
            -- upvalues: u69 (val), u44 (ref), u68 (val), u9 (val), Value (val), Value_2 (val), pyTh (upval)
            -- upvalues: revPyTh (upval), clamp (upval), acos (upval), cos (upval), sin (upval), asin (upval)
            -- upvalues: Value_6 (ref), floor (upval), max (upval), abs (upval), u31_2 (val), u37 (val)
            local v1
            local u1007 = 0
            local v2 = TrackUtils.findWheelRef(v, u7)

            if not v2 then
                return
            end

            local u1010 = (v2.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u973 = {}
            local u1001 = {}
            local u992 = {}
            local u1016 = {}
            local u1019 = {}
            local u1022 = {}
            local u1025 = {}
            local u987 = -u1010 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u1022, u1025, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u1001, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u973, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u987, 0)

                        table.insert(u992, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u1001, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u973, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u987, 0)

                    table.insert(u992, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u1001, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u973, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u987, 0)

                    table.insert(u992, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u1001, i)
                end
            end

            table.sort(
                u973,
                function(a1, a2) -- Line: 91; upvalues: HullNode (upval)
                    return (HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                        < HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u973 do
                if v.Name ~= "Right" then
                    table.insert(u1019, (u973[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u1019, -(u973[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local RearWheel = v.RearWheel
            local u368 = #u973
            local u597 = u368 + 1
            local u611 = u368 + 2
            local u625 = u368 + 3
            local u569 = u368 + 4
            local u653 = u368 + 5
            local u660 = u368 * 2 + 4
            local u751 = u368 * 2 + 4
            local u562 = table.create(u751)
            local u576 = table.create(u751)
            local Position = HullNode.CFrame:ToObjectSpace(u973[1].CFrame).Position
            local Position_2 = HullNode.CFrame:ToObjectSpace(RearWheel.CFrame).Position
            local Position_3 = HullNode.CFrame:ToObjectSpace(u973[u368].CFrame).Position
            local u460 = Vector3.new(Position.X, Position_2.Y, Position_2.Z)
            local u467 = Position
            local u474 = Vector3.new(Position.X, Position_3.Y, Position_3.Z)
            local u632 = Instance.new("Attachment", HullNode)
            u632.Name = "testtest"
            local u667 = Instance.new("Attachment", HullNode)
            u667.Name = "TopAttach"
            local u674 = Vector3.new(Position.X, Position_2.Y, Position_2.Z - 50)
            local u681 = u474 + Vector3.new(0, 0, -50)
            local u688 = u467 + Vector3.new(0, 0, 50)
            local u583 = nil
            local u541 = nil
            local u618 = nil
            local u604 = (RearWheel.Size.Y + Value_5) / 2
                - Config.RearWheelTrackOffsetStuds.Value
            local u555 = u1010 - Value_5 / 2
            local u548 = u555 - u604
            local u397, u404, u411, u418 = TrackEffects.ParticleDirt(u992[u368], u667, u632, u992[1])
            local u425 = table.create(u368)

            for k3 = 1, u368 do
                u425[k3] = (TrackEffects.ParticleDust(u992[k3]))
            end

            local u702 = TrackEffects.getDustProperties()
            local u695 = RaycastParams.new()
            u695.CollisionGroup = "2MAP"
            u695.IgnoreWater = false
            local u709 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u716 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u723 = NumberRange.new(1, 1)
            local u439 = table.create(Value_3)
            local u737 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u506 = {}
            local u520 = {}
            local u513 = {}
            local u499 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k4, n in _next_3, Children_3, Children_4 do
                if u7 or n.Name ~= "Wheel" then
                    table.insert(u506, n)
                    table.insert(u520, (HullNode.CFrame:ToObjectSpace(n.CFrame)))
                    table.insert(u513, 0)

                    if not u7 and n:GetAttribute("WheelFollow") then
                        table.insert(u499, n)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u506)

            local X_4 = HullNode.CFrame:ToObjectSpace(u506[2].CFrame).Position.X
            local Value_10 = nil
            local u306 = table.create(#u499)

            if not u7 then
                local v3

                for k5, m in next, u499 do
                    if m:FindFirstChild("ObjVal") then
                        Value_10 = m.ObjVal.Value
                        break
                    end
                end

                local _next_5 = next
                local v4 = nil

                for k6, i5 in _next_5, u499, v4 do
                    v3 = i5:FindFirstChild("ObjVal")
                    u306[k6] = v3 and v3.Value or Value_10
                end
            end

            local u371 = table.create(u368)
            local u375 = table.create(u368)
            local isLocal = u51.isLocal
            local active = u51.active
            local u380 = -1
            local u381 = true
            local u384 = table.create(Value_3)
            local u385 = false
            local u386 = 0
            local u387 = nil
            u387 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 201
                -- upvalues: HullNode (upval), u15 (upval), u387 (ref), u51 (upval), active (ref), u397 (val)
                -- upvalues: u404 (val), u411 (val), u418 (val), u425 (val), u1022 (val), u380 (ref), u385 (ref)
                -- upvalues: TrackUtils (upval), u69 (upval), u44 (upval), u381 (ref), isLocal (val), u386 (ref)
                -- upvalues: u68 (upval), u439 (val), u384 (val), u973 (val), u368 (val), RearWheel (ref), u460 (ref)
                -- upvalues: u467 (ref), u474 (ref), u1007 (ref), u7 (upval), v (upval), a1 (upval), u1010 (val)
                -- upvalues: u1001 (val), u499 (val), u306 (val), u506 (val), u513 (val), u520 (val), Value_8 (val)
                -- upvalues: Value_9 (val), u9 (upval), Value (upval), Value_2 (upval), Value_5 (upval), pyTh (upval)
                -- upvalues: u541 (ref), revPyTh (upval), u548 (ref), clamp (upval), acos (upval), u555 (ref)
                -- upvalues: cos (upval), sin (upval), u562 (val), u569 (val), u576 (val), u583 (ref), u987 (val)
                -- upvalues: u597 (val), u604 (ref), u611 (val), u618 (ref), asin (upval), u625 (val), u632 (ref)
                -- upvalues: u1019 (val), u992 (val), u653 (val), u660 (val), u667 (ref), u674 (val), u681 (val)
                -- upvalues: u688 (val), Value_6 (upval), floor (upval), max (upval), abs (upval), u695 (val)
                -- upvalues: u371 (val), u375 (val), u702 (val), u709 (val), u716 (val), u723 (val), u1016 (val)
                -- upvalues: Value_3 (upval), u737 (val), Value_4 (upval), u1025 (val), u751 (val), Value_7 (upval)
                -- upvalues: u31_2 (upval), u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23, v24, v25, v26, v27, v28, v29

                if not HullNode.Parent then
                    for k5, i18 in next, u15 do
                        i18:Disconnect()
                    end

                    u387:Disconnect()

                    return
                end

                if not u51.active then
                    if active then
                        local v30
                        u397.Rate = 0
                        u404.Rate = 0
                        u411.Rate = 0
                        u418.Rate = 0

                        for k4, i16 in next, u425 do
                            i16.Rate = 0
                        end

                        v2 = #u1022

                        for i17 = 1, v2 do
                            v30 = u1022[i17]
                            v30.Transparency = 1
                        end

                        u380 = -1
                        active = false
                        u385 = false
                    end

                    return
                end

                active = true

                if not HullNode.Parent then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u387:Disconnect()

                    return
                end

                v2 = TrackUtils.getFrame()

                if u69.frame ~= v2 then
                    local CFrame_2 = HullNode.CFrame
                    _, _, v24 = CFrame_2:ToOrientation()
                    u69.hullCF = CFrame_2
                    u69.hullCFInv = CFrame_2:Inverse()
                    u69.hullUp = CFrame_2.UpVector
                    u69.orientZ = v24
                    u69.angBottom = CFrame.Angles(3.141592653589793, 0, v24)
                    u69.angTop = CFrame.Angles(0, 3.141592653589793, -v24)
                    u69.angZ = CFrame.Angles(0, 0, v24)
                    u69.angNegZ = CFrame.Angles(0, 0, -v24)
                    u69.onScreen = TrackUtils.onScreen(HullNode)
                    u69.camDist = TrackUtils.camDistance(HullNode)
                    u69.frame = v2
                end

                u44 = u69.onScreen

                if not u69.onScreen then
                    if u381 then
                        v8 = #u1022

                        for j = 1, v8 do
                            v24 = u1022[j]
                            v24.Transparency = 1
                        end

                        u380 = -1
                        u381 = false
                    end

                    TrackUtils.OffScreen(u397, u404, u411, u418, u425, u1022, u506)

                    u385 = false

                    return
                end

                u381 = true

                if not u51.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u397, u404, u411, u418, u425, u31_2, u37, v)

                    u385 = false

                    return
                end

                v2 = not isLocal and 1000 < u69.camDist
                v8 = #u1022

                if v2 and u385 and u386 == v8 and (u69.frame + u68) % 3 ~= 0 then
                    for k2 = 1, v8 do
                        u439[k2] = u69.hullCF * u384[k2]
                    end

                    TrackUtils.queueBulkMove(u1022, u439)

                    return
                end

                table.clear(u439)

                local hullCF_2 = u69.hullCF
                local hullCFInv = u69.hullCFInv
                local hullUp = u69.hullUp
                local v31 = u973[1]
                local v32 = u973[u368]
                local v33 = hullCFInv * RearWheel.Position
                local v34 = hullCFInv * v31.Position
                v31 = hullCFInv * v32.Position
                u460 = Vector3.new(v34.X, v33.Y, v33.Z)
                u467 = v34
                u474 = Vector3.new(v34.X, v31.Y, v31.Z)
                local orientZ = u69.orientZ
                u1007 = if not u7 then
                    TrackUtils.rotSpeed(a1, u1010, v34.X, u1001, u387, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u69.angBottom
                local angTop = u69.angTop
                local angZ = u69.angZ
                local angNegZ = u69.angNegZ

                if not u7 then
                    local Name, wheelPosUpdate
                    v3 = 0
                    v4 = #u499

                    for n = 1, v4 do
                        v6 = u306[n]
                        v3 = v3
                            + v6.CFrame:vectorToObjectSpace(v6.AssemblyAngularVelocity).X
                                * v6.Size.Y
                                / 2
                    end

                    v3 = v3 / #u499

                    for k3, m in next, u506 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v12 = HullNode
                        Name = v.Name
                        v15 = u513[k3]
                        u513[k3] = (wheelPosUpdate(k3, m, v12, Name, u520, v3, a1_2, v15, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                v3 = v33 - v31
                v4 = pyTh(v3.Y, v3.Z)
                u541 = revPyTh(v4, u548)
                v6 = v3.Y / v4

                if v6 == v6 then
                    v7 = clamp(v6, -1, 1)
                    v5 = acos(v7)
                else
                    v5 = 0
                end

                local v35 = u548 / v4

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v6 = acos(v9)
                else
                    v6 = 0
                end

                local v36 = v5 - v6
                v5 = if not (v36 < 0) then
                    u474 + Vector3.new(0, u555 * cos(v36), u555 * (sin(v36)))
                else
                    u474
                        + Vector3.new(0, 2 * u555 - u555 * cos(v36), -u555 * (sin(v36)))
                u562[u569] = v5
                u576[u569] = hullCF_2 * v5
                v9 = v3.Y / v4

                if v9 == v9 then
                    v11 = clamp(v9, -1, 1)
                    v7 = acos(v11)
                else
                    v7 = 0
                end

                v35 = 3.141592653589793 - v7
                v9 = u548 / v4

                if v9 == v9 then
                    v11 = clamp(v9, -1, 1)
                    v7 = acos(v11)
                else
                    v7 = 0
                end

                u583 = v35 - v7
                v5 = u474 + Vector3.new(0, u987 * cos(u583), -u987 * (sin(u583)))
                u562[u597] = v5
                u576[u597] = hullCF_2 * v5
                v5 = Vector3.new(v34.X, v33.Y - u604 * cos(u583), v33.Z + u604 * (sin(u583)))
                u562[u611] = v5
                u576[u611] = hullCF_2 * v5
                v5 = pyTh(v31.Y + u555 - v33.Y, v3.Z)
                v4 = revPyTh(v5, u604)
                v35 = (v3.Y - u555 + u604) / v4

                if v35 == v35 then
                    v9 = clamp(v35, -1, 1)
                    v6 = asin(v9)
                else
                    v6 = 0
                end

                u618 = v6
                v5 = Vector3.new(v34.X, v33.Y + u604 * cos(u618), v33.Z - u604 * (sin(u618)))
                u562[u625] = v5
                u576[u625] = hullCF_2 * v5
                u632.Position = v5

                for i5 = 1, u368 do
                    v5 = hullCFInv * u973[i5].Position
                        + Vector3.new(u1019[i5], u987, 0)
                    u562[i5] = v5
                    u576[i5] = hullCF_2 * v5
                    u992[i5].Position = v5
                end

                v4 = hullCFInv * u973[u368].Position
                    + Vector3.new(u1019[u368], -u987, 0)
                u562[u653] = v4
                u576[u653] = hullCF_2 * v4

                if u653 == u660 then
                    u667.Position = v4
                end

                for i6 = u653 + 1, u660 do
                    v3 = u368 * 2 + 5 - i6
                    v33 = hullCFInv * u973[v3].Position
                        + Vector3.new(u1019[v3], -u987, 0)
                    u562[i6] = v33
                    u576[i6] = hullCF_2 * v33

                    if i6 == u660 then
                        u667.Position = v33
                    end
                end

                v31 = hullCF_2 * u674
                v6 = hullCF_2 * u681
                v35 = hullCF_2 * u688

                if Value_6 == 1 then
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v11 = -u1007
                        v10 = floor(v11)
                        u397.Rate = clamp(v10, 0, 20)
                        v11 = -u1007
                        v10 = floor(v11)
                        u404.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1007)
                        u411.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1007)
                        u418.Rate = clamp(v10, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v11 = (max(u1007, Attribute.Magnitude)) / 6
                        v10 = abs(v11)
                        v9 = floor(v10)
                        v7 = clamp(v9, 0, 6)

                        if v7 ~= 0 then
                            v9 = -hullUp

                            for i7 = 1, u368 do
                                v13 = u425[i7]
                                v14 = workspace:Raycast(u576[i7], v9, u695)

                                if not v14 then
                                    v13.Rate = 0
                                else
                                    Instance_2 = v14.Instance
                                    Material = v14.Material
                                    v13.Rate = v7

                                    if Instance_2 ~= u371[i7] or Material ~= u375[i7] then
                                        u371[i7] = Instance_2
                                        u375[i7] = Material
                                        v15 = u702[Material]
                                        v13.Size = v15 and v15.Size or u709
                                        v13.Transparency = v15 and v15.Transparency or u716
                                        v13.Lifetime = v15 and v15.Lifetime or u723
                                        v13.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u368 do
                                v12 = u425[i8]
                                v12.Rate = 0
                            end
                        end
                    elseif (u69.frame + u68) % 3 == 0 then
                        v11 = -u1007
                        v10 = floor(v11)
                        u397.Rate = clamp(v10, 0, 20)
                        v11 = -u1007
                        v10 = floor(v11)
                        u404.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1007)
                        u411.Rate = clamp(v10, 0, 20)
                        v10 = floor(u1007)
                        u418.Rate = clamp(v10, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v11 = (max(u1007, Attribute.Magnitude)) / 6
                        v10 = abs(v11)
                        v9 = floor(v10)
                        v7 = clamp(v9, 0, 6)

                        if v7 ~= 0 then
                            v9 = -hullUp

                            for i9 = 1, u368 do
                                v13 = u425[i9]
                                v14 = workspace:Raycast(u576[i9], v9, u695)

                                if not v14 then
                                    v13.Rate = 0
                                else
                                    Instance_2 = v14.Instance
                                    Material = v14.Material
                                    v13.Rate = v7

                                    if Instance_2 ~= u371[i9] or Material ~= u375[i9] then
                                        u371[i9] = Instance_2
                                        u375[i9] = Material
                                        v15 = u702[Material]
                                        v13.Size = v15 and v15.Size or u709
                                        v13.Transparency = v15 and v15.Transparency or u716
                                        v13.Lifetime = v15 and v15.Lifetime or u723
                                        v13.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u368 do
                                v12 = u425[i10]
                                v12.Rate = 0
                            end
                        end
                    end
                end

                v24 = 0

                for i11 = 1, u368 do
                    v11 = if i11 ~= 1 then i11 - 1 else 1
                    v24 = v24 + (u576[i11] - u576[v11]).Magnitude
                    u1016[i11] = v24
                end

                v24 = v24 + u555 * u583
                u1016[u597] = v24
                v24 = v24 + u541
                u1016[u611] = v24
                v24 = v24 + u604 * (u618 + 3.141592653589793 - u583)
                u1016[u625] = v24
                v24 = v24 + (u576[u625] - u576[u569]).Magnitude
                u1016[u569] = v24
                v24 = v24 + u555 * abs(v36)
                u1016[u653] = v24

                for i12 = u653 + 1, u660 do
                    v24 = v24 + (u576[i12] - u576[i12 - 1]).Magnitude
                    u1016[i12] = v24
                end

                v24 = v24 + u555 * 3.141592653589793
                u1016[u368 * 2 + 5] = v24
                v24 = u1016[#u1016]
                v7 = v24 / Value_3
                local leftBroken = if v.Name ~= "Left" then u51.rightBroken else u51.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v11 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v11 ~= u380 then
                    for i13 = 1, v8 do
                        u1022[i13].Transparency = v11
                    end

                    u380 = v11
                end

                v11 = angBottom * u737
                v10 = angTop * u737
                v13 = u1007 / 2 + 0.5
                local v37 = 1 - clamp(v13, 0, 1)
                v14 = abs(u1007) / 2
                v9 = -(1 - clamp(v14, 0, 1))
                v32 = hullCF_2 * u474
                v12 = hullCF_2 * u460
                v13 = hullCF_2 * v34

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 443; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v38 = (u1025[1] - v1 * u1007) % v24
                u1025[1] = v38
                v14 = 1
                local v39 = #u1016 - 1
                local v40 = (-1 / 0)
                v15 = -1
                local v41 = 0
                local v42 = 0
                local v43 = 0
                local v44 = nil
                local LookVector = nil
                local UpVector = nil
                local v45 = 0
                local v46 = nil

                for i14 = 1, v8 do
                    v16 = if i14 ~= 1 then (v38 + v7 * (i14 - 1)) % v24 else v38
                    u1025[i14] = v16

                    if v16 < v40 then
                        v14 = 1
                    end

                    v40 = v16

                    while v14 < v39 do
                        if not (u1016[v14 + 1] <= v16) then
                            break
                        end

                        v14 = v14 + 1
                    end

                    v17 = 1

                    if v14 <= v39 and u1016[v14] <= v16 then
                        v17 = v14
                    end

                    if v17 ~= v15 then
                        v15 = v17
                        v18 = v17 + 1

                        if u751 < v18 then
                            v18 = 1
                        end

                        v42 = u1016[v17]
                        v43 = u1016[v17 + 1] - v42

                        if v17 == u368 then
                            v41 = 2
                            v46 = CFrame.new(v32, v31) * angZ
                        elseif v17 == u611 then
                            v41 = 3
                            v46 = CFrame.new(v12, v31) * angZ
                        elseif v17 == u569 then
                            v41 = 4
                            v46 = CFrame.new(v32, v6) * angZ
                        elseif v17 ~= u660 then
                            v19 = true

                            if v17 ~= u625 then
                                v19 = false

                                if u569 < v17 then
                                    v19 = v17 < u660
                                end
                            end

                            v41 = if not v19 then 0 else 1
                            v20 = CFrame.new(u576[v17], u576[v18])
                            LookVector = v20.LookVector
                            v44 = v20 * (if not v19 then v11 else v10)
                            UpVector = v44.UpVector
                            v45 = if v17 ~= u625 then
                                if not v19 then if v17 ~= u597 then 0 else v37 else v9
                            else
                                0
                        else
                            v41 = 5
                            v46 = CFrame.new(v13, v35) * angNegZ
                        end
                    end

                    v17 = v16 - v42

                    if not (v41 <= 1) then
                        v18 = if not (v43 > 0) then 0 else v17 / v43

                        if v41 == 2 then
                            v19 = u583 * v18
                            v21 = -Value_7
                            v22 = -u555 * cos(v19)
                            v23 = u555 * sin(v19)
                            v26 = CFrame.Angles(-v19, 0, 3.141592653589793)
                            v29 = Vector3.new(v21, v22, v23)
                            u439[i14] = v46 * (v26 + (v29 + v26.UpVector * Value_4))
                        elseif v41 == 3 then
                            v19 = u583 + (3.141592653589793 - u583 + u618) * v18
                            v21 = -Value_7
                            v22 = -u604 * cos(v19)
                            v23 = u604 * sin(v19)
                            v26 = CFrame.Angles(-v19, 0, 3.141592653589793)
                            v29 = Vector3.new(v21, v22, v23)
                            u439[i14] = v46 * (v26 + (v29 + v26.UpVector * Value_4))
                        elseif v41 ~= 4 then
                            v19 = 3.141592653589793 * (1 - v18)
                            v21 = Value_7
                            v23 = u555
                            v26 = v19 - 1.5707963267948966
                            v22 = v23 * sin(v26)
                            v25 = u555
                            v27 = v19 - 1.5707963267948966
                            v23 = v25 * cos(v27)
                            v26 = CFrame.Angles(3.141592653589793 - v19, 0, 0)
                            v29 = Vector3.new(v21, v22, v23)
                            u439[i14] = v46 * (v26 + (v29 + v26.UpVector * Value_4))
                        else
                            v19 = v36 * (1 - v18)

                            if not (v36 < 0) then
                                v21 = -Value_7
                                v22 = u555 * cos(v19)
                                v23 = u555 * sin(v19)
                            else
                                v21 = -Value_7
                                v22 = 2 * u555 - u555 * cos(v19)
                                v23 = -u555 * sin(v19)
                            end

                            v25 = CFrame.Angles(v19, 3.141592653589793, 0)
                            v28 = Vector3.new(v21, v22, v23)
                            u439[i14] = v46 * (v25 + (v28 + v25.UpVector * Value_4))
                        end
                    else
                        v16 = v44 + LookVector * v17

                        if v45 ~= 0 and v43 > 0 then
                            v18 = v17 / v43
                            v16 = v16 + UpVector * (v43 * 0.2 * v18 * (1 - v18) * v45)
                        end

                        u439[i14] = v16
                    end
                end

                if not v2 then
                    u385 = false
                else
                    for i15 = 1, v8 do
                        u384[i15] = hullCFInv * u439[i15]
                    end

                    u385 = true
                    u386 = v8
                end

                TrackUtils.queueBulkMove(u1022, u439)
            end))

            return nil
        end)
    end

    return nil
end

return v1
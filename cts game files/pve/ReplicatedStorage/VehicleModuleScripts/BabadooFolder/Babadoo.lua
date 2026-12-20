-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.Babadoo
-- Decompile time: 71.40 ms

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
local floor = math.floor
local abs = math.abs
local max = math.max
local u29 = 0

function v1.createBaba(a1)
    -- Line: 24
    -- upvalues: TrackUtils (val), u29 (ref), TrackEffects (val), floor (val), clamp (val), max (val), abs (val)
    -- upvalues: cos (val), sin (val)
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
    local u31 = a1.Hull[a1.HullStr.Value].Hull["Left Track"]
    local u37 = a1.Hull[a1.HullStr.Value].Hull["Right Track"]
    local Value_3 = Config.TrackLinks.Value
    local Value_4 = Config.TracksOffsetAbs.Value
    local Value_5 = Config.TrackThickness.Value
    local u44 = true
    local u51 = TrackUtils.makeActivityGate(a1, u31, u37, u15)
    local Value_6 = shared.TrackParticles.Value

    table.insert(
        u15,
        (shared.TrackParticles.Changed:Connect(function(a1) -- Line: 44; upvalues: Value_6 (ref)
            Value_6 = a1
        end))
    )

    u29 = u29 + 1
    local u68 = u29 % 3
    local u69 = {frame = -1}
    local _next = next
    local Children, Children_2 = a1.WheelsFolder:GetChildren()

    for k, v in _next, Children, Children_2 do
        local Value_7 = Config.TracksOffset.Value

        if v.Name == "Right" then
            Value_7 = -Value_7
        end

        task.defer(function()
            -- Line: 56
            -- upvalues: TrackUtils (upval), v (val), u7 (val), Config (val), a1 (val), Value_3 (val), u15 (val)
            -- upvalues: HullNode (val), Value_5 (val), TrackEffects (upval), Value_7 (ref), Value_4 (val), u51 (val)
            -- upvalues: u69 (val), u44 (ref), u68 (val), u9 (val), Value (val), Value_2 (val), Value_6 (ref)
            -- upvalues: floor (upval), clamp (upval), max (upval), abs (upval), cos (upval), sin (upval), u31 (val)
            -- upvalues: u37 (val)
            local v1
            local u825 = 0
            local v2 = TrackUtils.findWheelRef(v, u7)

            if not v2 then
                return
            end

            local u828 = (v2.Size.Y + Config.TrackThickness.Value * 2) / 2
            local u791 = {}
            local u819 = {}
            local u810 = {}
            local u834 = {}
            local u837 = {}
            local u840 = {}
            local u844 = {}
            local u805 = -u828 + Config.TrackThickness.Value / 2

            TrackUtils.QualityHandler(a1, Value_3, v, Config, u840, u844, 52, u15)

            local _next = next
            local Children, Children_2 = v:GetChildren()

            for k, i in _next, Children, Children_2 do
                if not u7 or not i:IsA("BasePart") then
                    if u7 then
                        if i.Name == "Wheel" and not u7 then
                            table.insert(u819, i)
                        end
                    elseif i:GetAttribute("WheelFollow") then
                        table.insert(u791, i)

                        v1 = Instance.new("Attachment", HullNode)
                        v1.Position = Vector3.new(0, u805, 0)

                        table.insert(u810, v1)
                    elseif i.Name == "Wheel" and not u7 then
                        table.insert(u819, i)
                    end
                elseif i.Name == "Wheel" then
                    table.insert(u791, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u805, 0)

                    table.insert(u810, v1)
                elseif u7 then
                    if i.Name == "Wheel" and not u7 then
                        table.insert(u819, i)
                    end
                elseif i:GetAttribute("WheelFollow") then
                    table.insert(u791, i)

                    v1 = Instance.new("Attachment", HullNode)
                    v1.Position = Vector3.new(0, u805, 0)

                    table.insert(u810, v1)
                elseif i.Name == "Wheel" and not u7 then
                    table.insert(u819, i)
                end
            end

            table.sort(
                u791,
                function(a1_2, a2) -- Line: 82; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            for k2, j in next, u791 do
                if v.Name ~= "Right" then
                    table.insert(u837, (u791[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                else
                    table.insert(u837, -(u791[1].CFrame:ToObjectSpace(j.CFrame)).Position.X)
                end
            end

            local u326 = #u791
            local u611 = u326 * 2
            local u499 = table.create(u611)
            local u506 = table.create(u611)
            local u527 = Instance.new("Attachment", HullNode)
            local u541 = Instance.new("Attachment", HullNode)
            local Position = HullNode.CFrame:ToObjectSpace(u791[1].CFrame).Position
            local u418 = Vector3.new(HullNode.CFrame:ToObjectSpace(u791[1].CFrame).Position.X, HullNode.CFrame:ToObjectSpace(u791[#u791].CFrame).Position.Y, (HullNode.CFrame:ToObjectSpace(u791[#u791].CFrame)).Position.Z)
            local u583 = u418 + Vector3.new(0, 0, -50)
            local u590 = Position + Vector3.new(0, 0, 50)
            local u534 = u828 - Value_5 / 2
            local u355, u362, u369, u376 = TrackEffects.ParticleDirt(u810[u326], u541, u527, u810[1])
            local u383 = table.create(u326)

            for k3 = 1, u326 do
                u383[k3] = (TrackEffects.ParticleDust(u810[k3]))
            end

            local u555 = TrackEffects.getDustProperties()
            local u548 = RaycastParams.new()
            u548.CollisionGroup = "2MAP"
            u548.IgnoreWater = false
            local u562 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
            local u569 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local u576 = NumberRange.new(1, 1)
            local u397 = table.create(Value_3)
            local u597 = CFrame.new(Value_7, Value_4, 0)
            local Value_8 = Config.RearWheelTrackOffsetStuds.Value
            local Value_9 = Config.FrontWheelTrackOffsetStuds.Value
            local u429 = {}
            local u443 = {}
            local u436 = {}
            local u422 = {}
            local WheelsFolder = a1.WheelsFolder
            local _next_3 = next
            local Children_3, Children_4 = v:GetChildren()

            for k4, n in _next_3, Children_3, Children_4 do
                if u7 or n.Name ~= "Wheel" then
                    table.insert(u429, n)
                    table.insert(u443, (HullNode.CFrame:ToObjectSpace(n.CFrame)))
                    table.insert(u436, 0)

                    if not u7 and n:GetAttribute("WheelFollow") then
                        table.insert(u422, n)
                    end
                end
            end

            TrackUtils.ensureWheelsVisible(u429)

            local Value_10 = nil
            local u264 = table.create(#u422)

            if not u7 then
                local v3

                for k5, m in next, u422 do
                    if m:FindFirstChild("ObjVal") then
                        Value_10 = m.ObjVal.Value
                        break
                    end
                end

                local _next_5 = next
                local v4 = nil

                for k6, i5 in _next_5, u422, v4 do
                    v3 = i5:FindFirstChild("ObjVal")
                    u264[k6] = v3 and v3.Value or Value_10
                end
            end

            local u329 = table.create(u326)
            local u333 = table.create(u326)
            local isLocal = u51.isLocal
            local active = u51.active
            local u338 = -1
            local u339 = true
            local u342 = table.create(Value_3)
            local u343 = false
            local u344 = 0
            local u345 = nil
            u345 = (TrackUtils.registerStep(function(a1_2)
                -- Line: 174
                -- upvalues: HullNode (upval), u15 (upval), u345 (ref), u51 (upval), active (ref), u355 (val)
                -- upvalues: u362 (val), u369 (val), u376 (val), u383 (val), u840 (val), u338 (ref), u343 (ref)
                -- upvalues: a1 (upval), TrackUtils (upval), u69 (upval), u44 (upval), u339 (ref), isLocal (val)
                -- upvalues: u344 (ref), u68 (upval), u397 (val), u342 (val), u791 (val), u326 (val), Position (ref)
                -- upvalues: u418 (ref), u7 (upval), u422 (val), u264 (val), u429 (val), u436 (val), v (upval)
                -- upvalues: u443 (val), Value_8 (val), Value_9 (val), u9 (upval), Value (upval), Value_2 (upval)
                -- upvalues: Value_5 (upval), u825 (ref), u828 (val), u819 (val), u837 (val), u805 (val), u499 (val)
                -- upvalues: u506 (val), u810 (val), u834 (val), u527 (val), u534 (ref), u541 (val), Value_6 (upval)
                -- upvalues: floor (upval), clamp (upval), max (upval), abs (upval), u548 (val), u329 (val), u333 (val)
                -- upvalues: u555 (val), u562 (val), u569 (val), u576 (val), u583 (val), u590 (val), Value_3 (upval)
                -- upvalues: u597 (val), Value_4 (upval), u844 (val), u611 (val), Value_7 (upval), cos (upval)
                -- upvalues: sin (upval), u31 (upval), u37 (upval)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
                    v22, v23

                if not HullNode.Parent then
                    for k5, i16 in next, u15 do
                        i16:Disconnect()
                    end

                    u345:Disconnect()

                    return
                end

                if not u51.active then
                    if active then
                        local v24
                        u355.Rate = 0
                        u362.Rate = 0
                        u369.Rate = 0
                        u376.Rate = 0

                        for k4, i14 in next, u383 do
                            i14.Rate = 0
                        end

                        v2 = #u840

                        for i15 = 1, v2 do
                            v24 = u840[i15]
                            v24.Transparency = 1
                        end

                        u338 = -1
                        active = false
                        u343 = false
                    end

                    return
                end

                active = true

                if not a1:FindFirstChild("HullNode") then
                    for k, i in next, u15 do
                        i:Disconnect()
                    end

                    u345:Disconnect()

                    return
                end

                v2 = TrackUtils.getFrame()

                if u69.frame ~= v2 then
                    local CFrame_2 = HullNode.CFrame
                    _, _, v22 = CFrame_2:ToOrientation()
                    u69.hullCF = CFrame_2
                    u69.hullCFInv = CFrame_2:Inverse()
                    u69.hullUp = CFrame_2.UpVector
                    u69.orientZ = v22
                    u69.angBottom = CFrame.Angles(3.141592653589793, 0, v22)
                    u69.angTop = CFrame.Angles(0, 3.141592653589793, -v22)
                    u69.angZ = CFrame.Angles(0, 0, v22)
                    u69.angNegZ = CFrame.Angles(0, 0, -v22)
                    u69.onScreen = TrackUtils.onScreen(HullNode)
                    u69.camDist = TrackUtils.camDistance(HullNode)
                    u69.frame = v2
                end

                u44 = u69.onScreen

                if not u69.onScreen then
                    if u339 then
                        v7 = #u840

                        for j = 1, v7 do
                            v22 = u840[j]
                            v22.Transparency = 1
                        end

                        u338 = -1
                        u339 = false
                    end

                    TrackUtils.OffScreen(u355, u362, u369, u376, u383, u840, u429)

                    u343 = false

                    return
                end

                u339 = true

                if not u51.isRenderingHQ then
                    TrackUtils.LQorDestroyed(u355, u362, u369, u376, u383, u31, u37, v)

                    u343 = false

                    return
                end

                v2 = not isLocal and 1000 < u69.camDist
                v7 = #u840

                if v2 and u343 and u344 == v7 and (u69.frame + u68) % 3 ~= 0 then
                    for k2 = 1, v7 do
                        u397[k2] = u69.hullCF * u342[k2]
                    end

                    TrackUtils.queueBulkMove(u840, u397)

                    return
                end

                table.clear(u397)

                local hullCF_2 = u69.hullCF
                local hullCFInv = u69.hullCFInv
                local hullUp = u69.hullUp
                local v25 = u791[1]
                local v26 = u791[u326]
                local v27 = hullCFInv * v25.Position
                v25 = hullCFInv * v26.Position
                Position = v27
                u418 = Vector3.new(v27.X, v25.Y, v25.Z)
                local orientZ = u69.orientZ

                if not u7 then
                    local Name, wheelPosUpdate
                    v26 = 0
                    v23 = #u422

                    for n = 1, v23 do
                        v25 = u264[n]
                        v26 = v26
                            + v25.CFrame:vectorToObjectSpace(v25.AssemblyAngularVelocity).X
                                * v25.Size.Y
                                / 2
                    end

                    v26 = v26 / #u422

                    for k3, m in next, u429 do
                        wheelPosUpdate = TrackUtils.wheelPosUpdate
                        v5 = HullNode
                        Name = v.Name
                        v9 = u436[k3]
                        u436[k3] = (wheelPosUpdate(k3, m, v5, Name, u443, v26, a1_2, v9, Value_8, Value_9, u9, Value, Value_2, Value_5))
                    end
                end

                u825 = if not u7 then
                    TrackUtils.rotSpeed(a1, u828, v27.X, u819, u345, v)
                else
                    TrackUtils.rotSpeedV5(HullNode, v.Name)
                local angBottom = u69.angBottom
                local angTop = u69.angTop
                local angZ = u69.angZ
                local angNegZ = u69.angNegZ
                local v28 = 0

                for i5 = 1, u326 do
                    v4 = hullCFInv * u791[i5].Position
                        + Vector3.new(u837[i5], u805, 0)
                    u499[i5] = v4
                    u506[i5] = hullCF_2 * v4
                    u810[i5].Position = v4
                    v4 = if i5 ~= 1 then i5 - 1 else 1
                    v28 = v28 + (u506[i5] - u506[v4]).Magnitude
                    u834[i5] = v28
                end

                local v29 = hullCFInv * u791[u326].Position
                    - Vector3.new(u837[u326], u805, 0)
                u499[u326 + 1] = v29
                local v30 = u326 + 1
                u506[v30] = hullCF_2 * v29
                u527.Position = v29
                v28 = v28 + u534 * 3.141592653589793
                u834[u326 + 1] = v28
                v30 = u326 + 2
                v29 = u326 * 2

                for i6 = v30, v29 do
                    v4 = u326 * 2 + 1 - i6
                    v5 = hullCFInv * u791[v4].Position
                        - Vector3.new(u837[v4], u805, 0)
                    u499[i6] = v5
                    u506[i6] = hullCF_2 * v5

                    if i6 == u326 * 2 then
                        u541.Position = v5
                    end

                    v28 = v28 + (u506[i6 - 1] - u506[i6]).Magnitude
                    u834[i6] = v28
                end

                v28 = v28 + u534 * 3.141592653589793
                u834[u326 * 2 + 1] = v28

                if Value_6 == 1 then
                    local Attribute, Instance_2, Material

                    if isLocal then
                        v4 = -u825
                        v30 = floor(v4)
                        u355.Rate = clamp(v30, 0, 20)
                        v4 = -u825
                        v30 = floor(v4)
                        u362.Rate = clamp(v30, 0, 20)
                        v30 = floor(u825)
                        u369.Rate = clamp(v30, 0, 20)
                        v30 = floor(u825)
                        u376.Rate = clamp(v30, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v30 = (max(u825, Attribute.Magnitude)) / 6
                        v3 = abs(v30)
                        v29 = floor(v3)
                        v28 = clamp(v29, 0, 6)

                        if v28 ~= 0 then
                            v29 = -hullUp

                            for i7 = 1, u326 do
                                v5 = u383[i7]
                                v6 = workspace:Raycast(u506[i7], v29, u548)

                                if not v6 then
                                    v5.Rate = 0
                                else
                                    Instance_2 = v6.Instance
                                    Material = v6.Material
                                    v5.Rate = v28

                                    if Instance_2 ~= u329[i7] or Material ~= u333[i7] then
                                        u329[i7] = Instance_2
                                        u333[i7] = Material
                                        v8 = u555[Material]
                                        v5.Size = v8 and v8.Size or u562
                                        v5.Transparency = v8 and v8.Transparency or u569
                                        v5.Lifetime = v8 and v8.Lifetime or u576
                                        v5.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i8 = 1, u326 do
                                v4 = u383[i8]
                                v4.Rate = 0
                            end
                        end
                    elseif (u69.frame + u68) % 3 == 0 then
                        v4 = -u825
                        v30 = floor(v4)
                        u355.Rate = clamp(v30, 0, 20)
                        v4 = -u825
                        v30 = floor(v4)
                        u362.Rate = clamp(v30, 0, 20)
                        v30 = floor(u825)
                        u369.Rate = clamp(v30, 0, 20)
                        v30 = floor(u825)
                        u376.Rate = clamp(v30, 0, 20)
                        Attribute = HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity
                        v30 = (max(u825, Attribute.Magnitude)) / 6
                        v3 = abs(v30)
                        v29 = floor(v3)
                        v28 = clamp(v29, 0, 6)

                        if v28 ~= 0 then
                            v29 = -hullUp

                            for i9 = 1, u326 do
                                v5 = u383[i9]
                                v6 = workspace:Raycast(u506[i9], v29, u548)

                                if not v6 then
                                    v5.Rate = 0
                                else
                                    Instance_2 = v6.Instance
                                    Material = v6.Material
                                    v5.Rate = v28

                                    if Instance_2 ~= u329[i9] or Material ~= u333[i9] then
                                        u329[i9] = Instance_2
                                        u333[i9] = Material
                                        v8 = u555[Material]
                                        v5.Size = v8 and v8.Size or u562
                                        v5.Transparency = v8 and v8.Transparency or u569
                                        v5.Lifetime = v8 and v8.Lifetime or u576
                                        v5.Color = ColorSequence.new(Instance_2.Color)
                                    end
                                end
                            end
                        else
                            for i10 = 1, u326 do
                                v4 = u383[i10]
                                v4.Rate = 0
                            end
                        end
                    end
                end

                v22 = hullCF_2 * u583
                v29 = hullCF_2 * u590
                v3 = u834[#u834]
                v30 = v3 / Value_3
                local leftBroken = if v.Name ~= "Left" then u51.rightBroken else u51.leftBroken
                local zoomed = isLocal and shared.zoomed and shared.zoomed.Value
                v6 = if leftBroken then 1 else if not zoomed then 0 else 1

                if v6 ~= u338 then
                    for i11 = 1, v7 do
                        u840[i11].Transparency = v6
                    end

                    u338 = v6
                end

                v6 = angBottom * u597
                v5 = angTop * u597
                local v31 = u825 / 2 + 0.5
                local v32 = 1 - clamp(v31, 0, 1)
                v8 = abs(u825) / 2
                v4 = -(1 - clamp(v8, 0, 1))
                v32 = hullCF_2 * u418
                v23 = hullCF_2 * v27

                local function curveLink(a1, a2, a3, a4, a5, a6, a7) -- Line: 364; upvalues: Value_4 (upval)
                    local v1 = CFrame.Angles(a5, a6, a7)
                    return a1 * (v1 + ((Vector3.new(a2, a3, a4)) + v1.UpVector * Value_4))
                end

                local v33 = (u844[1] - v1 * u825) % v3
                u844[1] = v33
                local v34 = 1
                v31 = #u834 - 1
                v8 = (-1 / 0)
                v9 = -1
                local v35 = 0
                local v36 = 0
                local v37 = 0
                local v38 = nil
                local LookVector = nil
                local UpVector = nil
                local v39 = 0
                local v40 = nil

                for i12 = 1, v7 do
                    v10 = if i12 ~= 1 then (v33 + v30 * (i12 - 1)) % v3 else v33
                    u844[i12] = v10

                    if v10 < v8 then
                        v34 = 1
                    end

                    v8 = v10

                    while v34 < v31 do
                        if not (u834[v34 + 1] <= v10) then
                            break
                        end

                        v34 = v34 + 1
                    end

                    v11 = 1

                    if v34 <= v31 and u834[v34] <= v10 then
                        v11 = v34
                    end

                    if v11 ~= v9 then
                        v9 = v11
                        v12 = v11 + 1

                        if u611 < v12 then
                            v12 = 1
                        end

                        v36 = u834[v11]
                        v37 = u834[v11 + 1] - v36

                        if v11 == u326 then
                            v35 = 2
                            v40 = CFrame.new(v32, v22) * angZ
                        elseif v11 ~= u611 then
                            v35 = if not (u326 < v11) then 0 else 1
                            v14 = CFrame.new(u506[v11], u506[v12])
                            LookVector = v14.LookVector
                            v38 = v14 * (if not v13 then v6 else v5)
                            UpVector = v38.UpVector
                            v39 = if not v13 then 0 else v4
                        else
                            v35 = 3
                            v40 = CFrame.new(v23, v29) * angNegZ
                        end
                    end

                    v11 = v10 - v36

                    if not (v35 <= 1) then
                        v12 = if not (v37 > 0) then 0 else v11 / v37

                        if v35 ~= 2 then
                            v13 = 3.141592653589793 * (1 - v12)
                            v15 = Value_7
                            v17 = u534
                            v19 = v13 - 1.5707963267948966
                            v16 = v17 * sin(v19)
                            v18 = u534
                            v20 = v13 - 1.5707963267948966
                            v17 = v18 * cos(v20)
                            v19 = CFrame.Angles(3.141592653589793 - v13, 0, 0)
                        else
                            v13 = 3.141592653589793 * v12
                            v15 = -Value_7
                            v16 = -u534 * cos(v13)
                            v17 = u534 * sin(v13)
                            v19 = CFrame.Angles(-v13, 0, 3.141592653589793)
                        end

                        v21 = Vector3.new(v15, v16, v17)
                        u397[i12] = v40 * (v19 + (v21 + v19.UpVector * Value_4))
                    else
                        v10 = v38 + LookVector * v11

                        if v39 ~= 0 and v37 > 0 then
                            v12 = v11 / v37
                            v10 = v10 + UpVector * (v37 * 0.2 * v12 * (1 - v12) * v39)
                        end

                        u397[i12] = v10
                    end
                end

                if not v2 then
                    u343 = false
                else
                    for i13 = 1, v7 do
                        u342[i13] = hullCFInv * u397[i13]
                    end

                    u343 = true
                    u344 = v7
                end

                TrackUtils.queueBulkMove(u840, u397)
            end))

            return nil
        end)
    end

    return nil
end

return v1
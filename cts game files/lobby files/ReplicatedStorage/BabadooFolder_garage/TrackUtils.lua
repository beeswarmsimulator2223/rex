-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.TrackUtils
-- Decompile time: 13.34 ms

local u0 = {}
local CurrentCamera = workspace.CurrentCamera
local LocalPlayer = game.Players.LocalPlayer

function u0.pyTh(a1, a2) -- Line: 6
    return (math.sqrt(a1 ^ 2 + a2 ^ 2))
end

function u0.revPyTh(a1, a2) -- Line: 10
    return (math.sqrt(a1 ^ 2 - a2 ^ 2))
end

function u0.createTrackPart(a1, a2, a3) -- Line: 14
    local v1 = game.ReplicatedStorage.VehicleModuleScripts.TrackLinks[a3.TrackLinkType.Value]:Clone()
    v1.Material = Enum.Material.Metal
    v1.Size = Vector3.new(a3.TrackWidth.Value, a3.TrackThickness.Value * 2, a3.TrackLinkLength.Value)
    v1.CollisionGroup = "1IGNORED"
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanTouch = false
    v1.CanQuery = false
    v1.Color = a3.TrackColour.Value

    v1:SetAttribute("OriginalColor", v1.Color)

    v1.Transparency = 0
    v1.Parent = a1.Tracks[a2.Name]

    return v1
end

function u0.relPosAttach(a1, a2) -- Line: 31
    return a1.WorldCFrame:ToObjectSpace(a2.WorldCFrame).Position
end

function u0.trackSag(a1, a2, a3, a4, a5, a6, a7) -- Line: 35
    local v1 = a1[a3] - a1[a2]
    local v2 = (a4[a5] - a1[a2]) / v1
    local v3 = a1[#a1]
    local v4 = math.clamp((v3 - v3) / v3, -0.5, 1)
    v3 = v1 * 0.05
    local v5 = if not (v4 < 0) then v3 * (1 + v4) else v3 * (1 + v4 * 2)

    return 4 * math.max(0, v5) * v2 * (1 - v2)
end

function u0.ReverseTable(a1) -- Line: 64
    local v1 = {}
    local v2 = #a1

    for i, v in ipairs(a1) do
        v1[v2 + 1 - i] = v
    end

    return v1
end

local function castSphere(a1, a2, a3, a4, a5) -- Line: 73
    local v1 = workspace:Spherecast(a1, a2 / 2, a3 * a4, a5)

    if v1 then
        return v1.Distance
    end

    return a4
end

function u0.wheelPosUpdate(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14) -- Line: 83
    local v1
    local Y = a2.Size.Y
    local v2 = a2.Size.Y + a14 * 2

    if a2.Name == "RearWheel" then
        v1 = a8 - a7 * a6 / (Y - a9) * 2
    elseif a2.Name ~= "FrontWheel" then
        v1 = a8 - a7 * a6 / Y * 2

        if a2:GetAttribute("WheelFollow") then
            local v3 = a3.CFrame * a5[a1]
            local Position = (v3 * (CFrame.new(0, a12, 0))).Position
            local v4 = -v3.UpVector
            local v5 = a12 + a13 + 0.2
            local v6 = workspace:Spherecast(Position, v2 / 2, v4 * v5, a11)
            local Distance = if not v6 then v5 else v6.Distance
            a2.Weld.C0 = a5[a1] * CFrame.new(0, a12 - Distance, 0)
                * CFrame.Angles(0, 1.5707963267948966, 0)
        end
    else
        v1 = a8 - a7 * a6 / (Y - a10) * 2
    end

    v2 = if a4 ~= "Left" then 1 else -1

    if a2:FindFirstChild("Weld") then
        a2.Weld.C1 = CFrame.Angles(0, 1.5707963267948966, v1 * v2)
    end

    return v1
end

function u0.onScreen(a1) -- Line: 107; upvalues: CurrentCamera (val)
    local v1, v2 = CurrentCamera:WorldToViewportPoint(a1.Position)
    local v3 = Vector2.new(v1.X, v1.Y)
    local Z = v1.Z
    v1 = true

    if not v2 then
        if 1 < v3.X / CurrentCamera.ViewportSize.X
            and 0 < v3.Y / CurrentCamera.ViewportSize.Y
            and v3.Y / CurrentCamera.ViewportSize.Y < 1 then
            if not (1
                < v3.X / CurrentCamera.ViewportSize.X
                    - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                return v1
            end

            if not (1
                    < v3.Y / CurrentCamera.ViewportSize.Y
                        - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView)
                and not (1
                    < v3.Y / CurrentCamera.ViewportSize.Y
                        + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                return v1
            end

            return false
        end

        if v3.X / CurrentCamera.ViewportSize.X < 0
            and 0 < v3.Y / CurrentCamera.ViewportSize.Y
            and v3.Y / CurrentCamera.ViewportSize.Y < 1 then
            if not (v3.X / CurrentCamera.ViewportSize.X
                + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView
                < 0) then
                return v1
            end

            if not (1
                    < v3.Y / CurrentCamera.ViewportSize.Y
                        - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView)
                and not (1
                    < v3.Y / CurrentCamera.ViewportSize.Y
                        + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                return v1
            end

            return false
        end

        if 1 < v3.Y / CurrentCamera.ViewportSize.Y
            and v3.X / CurrentCamera.ViewportSize.X < 1
            and 0 < v3.X / CurrentCamera.ViewportSize.X then
            if not (1
                < v3.Y / CurrentCamera.ViewportSize.Y
                    - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                return v1
            end

            if not (1
                    < v3.X / CurrentCamera.ViewportSize.X
                        - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView)
                and not (1
                    < v3.X / CurrentCamera.ViewportSize.X
                        + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                return v1
            end

            return false
        end

        if v3.Y / CurrentCamera.ViewportSize.Y < 1
            and v3.X / CurrentCamera.ViewportSize.X < 1
            and 0 < v3.X / CurrentCamera.ViewportSize.X then
            if not (v3.Y / CurrentCamera.ViewportSize.Y
                + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView
                < 0) then
                return v1
            end

            if not (1
                    < v3.X / CurrentCamera.ViewportSize.X
                        - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView)
                and not (1
                    < v3.X / CurrentCamera.ViewportSize.X
                        + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                return v1
            end

            return false
        end

        v1 = false
    end

    return v1
end

function u0.LQorDestroyed(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 136
    a1.Rate = 0
    a2.Rate = 0
    a3.Rate = 0
    a4.Rate = 0

    for k, v in next, a5 do
        v.Rate = 0
    end

    if a8.Name == "Left" then
        if (a6:GetAttribute("Health")) <= 0 then
            a6.Transparency = 1
            return
        end

        a6.Transparency = 0

        return
    end

    if a8.Name == "Right" then
        if (a7:GetAttribute("Health")) <= 0 then
            a7.Transparency = 1
            return
        end

        a7.Transparency = 0
    end
end

function u0.OffScreen(a1, a2, a3, a4, a5, a6, a7) -- Line: 159
    a1.Rate = 0
    a2.Rate = 0
    a3.Rate = 0
    a4.Rate = 0

    for k, v in next, a5 do
        v.Rate = 0
    end

    if a6[1]
        and a6[1].Transparency == 0
        and a6[math.floor(#a6 / 2)].Transparency == 0 then
        for k2, i in next, a6 do
            i.Transparency = 1
        end
    end

    if a7[1].Transparency == 0 then
        for k3, j in next, a7 do
            if j:GetAttribute("OrigTransp") ~= 1 then
                j.Transparency = 1
            end
        end
    end
end

function u0.rotSpeed(a1, a2, a3, a4, a5, a6) -- Line: 183
    local v1 = 0

    if not a6:FindFirstChild("Wheel") then
        a5:Disconnect()
        return v1
    end

    for k, v in next, a4 do
        v1 = v1
            + v.CFrame:vectorToObjectSpace(v.AssemblyAngularVelocity).X * v.Size.Y
                / 2
    end

    return v1 / #a4
end

function u0.findWheelRef(a1, a2) -- Line: 197
    if a2 then
        for i, j in a1:GetChildren() do
            if j:IsA("BasePart") and j.Name == "Wheel" then
                return j
            end
        end
    end

    return a1:FindFirstChild("WheelFollow")
end

function u0.rotSpeedV5(a1, a2) -- Line: 208
    return a1:GetAttribute(if a2 ~= "Left" then "TrackSpeedRight" else "TrackSpeedLeft") or 0
end

function u0.QualityHandler(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 213; upvalues: LocalPlayer (val), u0 (val)
    local Descendants, Descendants_2, _next

    if not shared.RenderTracks.Value then
        if a1.Name ~= "Chassis" .. LocalPlayer.Name then
            _next = next
            Descendants, Descendants_2 = a1.Hull:GetDescendants()

            for k, v in _next, Descendants, Descendants_2 do
                if v.Name == "Left Track" or v.Name == "Right Track" then
                    v.Transparency = 0
                end
            end
        elseif shared.HQTracks.Value ~= true then
            _next = next
            Descendants, Descendants_2 = a1.Hull:GetDescendants()

            for k2, i in _next, Descendants, Descendants_2 do
                if i.Name == "Left Track" or i.Name == "Right Track" then
                    i.Transparency = 0
                end
            end
        else
            for j = 1, a2 do
                table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                table.insert(a6, a7 * (j - 1) / (a2 - 1))
            end
        end
    elseif shared.HQTracks.Value == true then
        for k3 = 1, a2 do
            table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
            table.insert(a6, a7 * (k3 - 1) / (a2 - 1))
        end
    elseif a1.Name ~= "Chassis" .. LocalPlayer.Name then
        _next = next
        Descendants, Descendants_2 = a1.Hull:GetDescendants()

        for k4, n in _next, Descendants, Descendants_2 do
            if n.Name == "Left Track" or n.Name == "Right Track" then
                n.Transparency = 0
            end
        end
    elseif shared.HQTracks.Value ~= true then
        _next = next
        Descendants, Descendants_2 = a1.Hull:GetDescendants()

        for k5, m in _next, Descendants, Descendants_2 do
            if m.Name == "Left Track" or m.Name == "Right Track" then
                m.Transparency = 0
            end
        end
    else
        for i5 = 1, a2 do
            table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
            table.insert(a6, a7 * (i5 - 1) / (a2 - 1))
        end
    end

    table.insert(
        a8,
        (shared.HQTracks.Changed:Connect(function(a1_2)
            -- Line: 228
            -- upvalues: a5 (val), a6 (val), a1 (val), LocalPlayer (upval), a2 (val), u0 (upval), a3 (val), a4 (val)
            -- upvalues: a7 (val)
            for k, v in next, a5 do
                v:Destroy()

                a5[k] = nil
            end

            for k2, i in next, a6 do
                a6[k2] = nil
            end

            if shared.RenderTracks.Value
                and shared.HQTracks.Value == true
                and a1.Name ~= "Chassis" .. LocalPlayer.Name then
                for j = 1, a2 do
                    table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                    table.insert(a6, a7 * (j - 1) / (a2 - 1))
                end
            end
        end))
    )

    table.insert(
        a8,
        (shared.RenderTracks.Changed:Connect(function(a1_2)
            -- Line: 246
            -- upvalues: a1 (val), LocalPlayer (upval), a5 (val), a6 (val), a2 (val), u0 (upval), a3 (val), a4 (val)
            -- upvalues: a7 (val)
            if a1.Name ~= "Chassis" .. LocalPlayer.Name then
                for k, v in next, a5 do
                    v:Destroy()

                    a5[k] = nil
                end

                for k2, i in next, a6 do
                    a6[k2] = nil
                end

                local _next_3 = next
                local Descendants, Descendants_2 = a1.Hull:GetDescendants()
                local v1 = a1_2

                for k3, j in _next_3, Descendants, Descendants_2 do
                    if j.Name == "Left Track" or j.Name == "Right Track" then
                        if v1 == true then
                            j.Transparency = 1
                        elseif v1 == false then
                            j.Transparency = 0
                        end
                    end
                end

                if v1 then
                    for k4 = 1, a2 do
                        table.insert(a5, (u0.createTrackPart(a1, a3, a4)))
                        table.insert(a6, a7 * (k4 - 1) / (a2 - 1))
                    end
                end
            end
        end))
    )
end

return u0
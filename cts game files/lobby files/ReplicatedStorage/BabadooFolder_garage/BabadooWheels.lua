-- Script path: game:GetService("ReplicatedStorage").BabadooFolder_garage.BabadooWheels
-- Decompile time: 17.15 ms

local v1 = {}
game:GetService("PhysicsService")

local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local TrackEffects = require(script.Parent.TrackEffects)

function v1.createBaba(a1) -- Line: 10; upvalues: TrackEffects (val), RunService (val), CurrentCamera (val)
    local Attachment
    local u1 = nil
    local u2 = true
    local HullNode = a1:FindFirstChild("HullNode")

    if not HullNode then
        return
    end

    local u7 = {}
    local u8 = {}
    local _next = next
    local Descendants, Descendants_2 = a1.Hull[a1.HullStr.Value].Wheels:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("Attachment") then
            table.insert(u7, v)

            Attachment = Instance.new("Attachment")
            Attachment.Name = "ayo"
            Attachment.Parent = HullNode

            table.insert(u8, Attachment)
        end
    end

    local u26 = {}

    for k2, i in next, u8 do
        table.insert(u26, (TrackEffects.ParticleDust(i)))
    end

    local u40 = TrackEffects.getDustProperties()
    u1 = (RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 36
        -- upvalues: a1 (val), u2 (ref), CurrentCamera (upval), u26 (val), u7 (val), u8 (val), u40 (val), u1 (ref)
        local Instance_2, Lifetime, Parent, Size, Transparency, Z, _next, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local dispatch = 0

        while true do
            if dispatch < 19 then
                if dispatch < 9 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            dispatch = if dispatch < 1 then
                                if not a1:FindFirstChild("HullNode") then 49 else 1
                            else
                                if not shared.TrackParticles then 50 else 2
                        elseif dispatch < 3 then
                            dispatch = if shared.TrackParticles.Value ~= 1 then 50 else 3
                        else
                            u2 = true
                            v1, v5 = CurrentCamera:WorldToViewportPoint(a1.HullNode.Position)
                            v6 = Vector2.new(v1.X, v1.Y)
                            Z = v1.Z
                            dispatch = if v5 then 33 else 4
                        end
                    else
                        dispatch = if dispatch < 6 then
                            if dispatch < 5 then
                                if not (1 < v6.X / CurrentCamera.ViewportSize.X) then 11 else 5
                            else
                                if not (0 < v6.Y / CurrentCamera.ViewportSize.Y) then 11 else 6
                        else
                            if dispatch < 7 then
                                if not (v6.Y / CurrentCamera.ViewportSize.Y < 1) then 11 else 7
                            else
                                if dispatch < 8 then
                                    if not (1
                                        < v6.X / CurrentCamera.ViewportSize.X
                                            - 100 / math.abs(Z) ^ 0.5
                                                / CurrentCamera.FieldOfView) then
                                        33
                                    else
                                        8
                                else
                                    if 1
                                        < v6.Y / CurrentCamera.ViewportSize.Y
                                            - 100 / math.abs(Z) ^ 0.5
                                                / CurrentCamera.FieldOfView then
                                        10
                                    else
                                        9
                    end
                elseif dispatch < 14 then
                    if dispatch < 11 then
                        if dispatch < 10 then
                            dispatch = if not (1
                                < v6.Y / CurrentCamera.ViewportSize.Y
                                    + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                                33
                            else
                                10
                        else
                            u2 = false
                            dispatch = 33
                        end
                    else
                        dispatch = if dispatch < 12 then
                            if not (v6.X / CurrentCamera.ViewportSize.X < 0) then 18 else 12
                        else
                            if dispatch < 13 then
                                if not (0 < v6.Y / CurrentCamera.ViewportSize.Y) then 18 else 13
                            else
                                if not (v6.Y / CurrentCamera.ViewportSize.Y < 1) then 18 else 14
                    end
                elseif dispatch < 16 then
                    dispatch = if dispatch < 15 then
                        if not (v6.X / CurrentCamera.ViewportSize.X
                            + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView
                            < 0) then
                            33
                        else
                            15
                    else
                        if 1
                            < v6.Y / CurrentCamera.ViewportSize.Y
                                - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView then
                            17
                        else
                            16
                elseif dispatch < 17 then
                    dispatch = if not (1
                        < v6.Y / CurrentCamera.ViewportSize.Y
                            + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                        33
                    else
                        17
                elseif dispatch < 18 then
                    u2 = false
                    dispatch = 33
                else
                    dispatch = if not (1 < v6.Y / CurrentCamera.ViewportSize.Y) then 25 else 19
                end
            elseif dispatch < 28 then
                if dispatch < 23 then
                    dispatch = if dispatch < 21 then
                        if dispatch < 20 then
                            if not (v6.X / CurrentCamera.ViewportSize.X < 1) then 25 else 20
                        else
                            if not (0 < v6.X / CurrentCamera.ViewportSize.X) then 25 else 21
                    else
                        if dispatch < 22 then
                            if not (1
                                < v6.Y / CurrentCamera.ViewportSize.Y
                                    - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                                33
                            else
                                22
                        else
                            if 1
                                < v6.X / CurrentCamera.ViewportSize.X
                                    - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView then
                                24
                            else
                                23
                elseif dispatch < 25 then
                    if dispatch < 24 then
                        dispatch = if not (1
                            < v6.X / CurrentCamera.ViewportSize.X
                                + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                            33
                        else
                            24
                    else
                        u2 = false
                        dispatch = 33
                    end
                else
                    dispatch = if dispatch < 26 then
                        if not (v6.Y / CurrentCamera.ViewportSize.Y < 1) then 32 else 26
                    else
                        if dispatch < 27 then
                            if not (v6.X / CurrentCamera.ViewportSize.X < 1) then 32 else 27
                        else
                            if not (0 < v6.X / CurrentCamera.ViewportSize.X) then 32 else 28
                end
            elseif not (dispatch < 33) then
                if not (dispatch < 48) then
                    if dispatch < 49 or not (dispatch < 50) then
                        return
                    end

                    u1:Disconnect()

                    return
                end

                if dispatch < 34 then
                    dispatch = if not u2 then 50 else 34
                else
                    _next = next
                    v8 = u26
                    v9 = nil
                    local dispatchExit = nil

                    for k, v in _next, v8, v9 do
                        local dispatch2 = 35

                        while true do
                            if dispatch2 < 41 then
                                if dispatch2 < 38 then
                                    if dispatch2 < 36 then
                                        Parent = v.Parent
                                        v7 = RaycastParams.new()
                                        v7.CollisionGroup = "2MAP"
                                        v7.IgnoreWater = false
                                        v6 = workspace:Raycast(u7[k].WorldPosition, Vector3.new(0, -u7[k].Parent.Size.Y / 2 - 0.1, 0), v7)
                                        dispatch2 = if not v6 then 46 else 36
                                    elseif dispatch2 < 37 then
                                        v2 = u8[k]
                                        v2.WorldPosition = v6.Position
                                        dispatch2 = if not u40[v6.Material] then 38 else 37
                                    else
                                        Size = u40[v6.Material].Size
                                        dispatch2 = if Size then 39 else 38
                                    end
                                elseif dispatch2 < 39 then
                                    Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 2.5),
                                        (NumberSequenceKeypoint.new(1, 4)),
                                    })
                                    dispatch2 = 39
                                elseif dispatch2 < 40 then
                                    dispatch2 = if not u40[v6.Material] then 41 else 40
                                else
                                    Transparency = u40[v6.Material].Transparency
                                    dispatch2 = if Transparency then 42 else 41
                                end
                            elseif not (dispatch2 < 44) then
                                if not (dispatch2 < 45) then
                                    if not (dispatch2 < 46) then
                                        v.Rate = 0
                                        break
                                    end

                                    Instance_2 = v6.Instance
                                    v3 = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, Instance_2.Color),
                                        (ColorSequenceKeypoint.new(1, Instance_2.Color)),
                                    })
                                    v4 = math.floor((math.abs(a1.HullNode.AssemblyLinearVelocity.Magnitude / 6)))
                                    v.Rate = math.clamp(v4, 0, 6)
                                    v.Size = Size
                                    v.Transparency = Transparency
                                    v.Color = v3
                                    v.Lifetime = Lifetime
                                    break
                                end

                                Lifetime = NumberRange.new(1, 1)
                                dispatch2 = 45
                            elseif dispatch2 < 42 then
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.1, 0.9),
                                    (NumberSequenceKeypoint.new(1, 1)),
                                })
                                dispatch2 = 42
                            elseif dispatch2 < 43 then
                                dispatch2 = if not u40[v6.Material] then 44 else 43
                            else
                                Lifetime = u40[v6.Material].Lifetime
                                dispatch2 = if Lifetime then 45 else 44
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 48
                end
            elseif dispatch < 30 then
                dispatch = if dispatch < 29 then
                    if not (v6.Y / CurrentCamera.ViewportSize.Y
                        + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView
                        < 0) then
                        33
                    else
                        29
                else
                    if 1
                        < v6.X / CurrentCamera.ViewportSize.X
                            - 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView then
                        31
                    else
                        30
            elseif dispatch < 31 then
                dispatch = if not (1
                    < v6.X / CurrentCamera.ViewportSize.X
                        + 100 / math.abs(Z) ^ 0.5 / CurrentCamera.FieldOfView) then
                    33
                else
                    31
            else
                if dispatch < 32 then end

                u2 = false
                dispatch = 33
            end
        end
    end))
end

return v1
-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.MAW
-- Decompile time: 28.62 ms

local u0 = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game:GetService("Players").LocalPlayer
local u17 = game:GetService("RunService")
local u18 = nil
local u19 = false
u0.shells = {}
local u22 = RaycastParams.new()
u22.IgnoreWater = true

local function hasLineOfSight_(a1, a2, a3) -- Line: 19; upvalues: u22 (val)
    local Unit = (a2.Position - a1).Unit
    local Magnitude = (a2.Position - a1).Magnitude
    u22.ExcludeInstances = {a3}
    local v1 = workspace:Raycast(a1, Unit * Magnitude, u22)
    local Instance = v1 and v1.Instance
    local Position = v1 and v1.Position or a1 + Unit * Magnitude

    if Instance and (Position - a1).Magnitude < Magnitude then
        return false
    end

    return true
end

local function detectObjectsInLineOfSight(a1, a2, a3) -- Line: 35; upvalues: hasLineOfSight_ (val)
    local v1 = (a1:GetAttribute("HzSect"))
    local v2 = (a1:GetAttribute("VtSect"))
    local v3, v4 = (CFrame.new(a1.Position, a1.Position + a1.CFrame.LookVector)):ToObjectSpace((CFrame.new(a1.Position, a2.Position))):ToOrientation()
    local v5 = math.abs((math.deg(v3)))
    local v6 = math.abs((math.deg(v4)))
    v4 = a1.CFrame.LookVector:Dot((a2.Position - a1.Position).Unit)
    local v7 = math.abs((a1.Position - a2.Position).Magnitude)

    if a1:GetAttribute("Range") * 3.57 <= v7 or not (v4 > 0) then
        return false
    end

    if v5 <= v2 and v6 <= v1 then
        if hasLineOfSight_(a1.Position, a2, a3) then
            return true
        end

        return false
    end

    return false
end

function stop() -- Line: 70; upvalues: u19 (ref), u0 (val), LocalPlayer (val)
    u19 = false
    u0.shells = {}

    if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
        LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND"):Destroy()
    end

    LocalPlayer.PlayerGui.Warnings.warning.Visible = false
end

function u0.init(a1)
    -- Line: 82
    -- upvalues: ReplicatedStorage (val), u0 (val), u17 (val), u18 (ref), detectObjectsInLineOfSight (val), u19 (ref)
    -- upvalues: LocalPlayer (val)
    if _G.maw then
        _G.maw:Disconnect()
    end

    local Smoke = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("Smoke"))
    local Inputs = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("Inputs"))
    local u32 = nil
    local u33 = nil
    local u38 = Smoke.initSmoke(a1)
    u0.shells = {}
    local u41 = false
    local u42 = {}
    local __G = _G
    __G.maw = u17.Heartbeat:Connect(function()
        -- Line: 103
        -- upvalues: a1 (val), u18 (upval), detectObjectsInLineOfSight (upval), u0 (upval), u42 (ref), u19 (upval)
        -- upvalues: u41 (ref), LocalPlayer (upval), u38 (val), u33 (ref), Inputs (val), u32 (ref)
        if not a1 or a1:GetAttribute("Dead") then
            stop()
            return
        end

        if not u18 then
            u18 = tick()
        end

        if 0.1 <= tick() - u18 then
            local Attribute, MAW, Magnitude, Magnitude_2, Position, Position_2, v1, v2, v3, v4
            u18 = tick()
            local u404 = {}

            if a1 then
                if a1 and a1:FindFirstChild("Turret") and a1:FindFirstChild("Hull") then
                    pcall(function() -- Line: 128; upvalues: a1 (upval), u404 (val)
                        for k, v in pairs(a1.Turret:FindFirstChild("Turret", true):GetChildren()) do
                            if v.Name == "MAW" then
                                table.insert(u404, v)
                            end
                        end

                        for k2, i in pairs(a1.Hull:FindFirstChild("Hull", true):GetChildren()) do
                            if i.Name == "MAW" then
                                table.insert(u404, i)
                            end
                        end
                    end)

                    for k, v in pairs(workspace.Projectiles:GetChildren()) do
                        if v:IsA("BasePart") and v:HasTag("ATGMShell") and not v:HasTag("own") then
                            for k2, i in pairs(u404) do
                                if 0 < (i:GetAttribute("Health"))
                                    and detectObjectsInLineOfSight(i, v, a1)
                                    and not table.find(u0.shells, v) then
                                    table.insert(u0.shells, v)
                                end
                            end
                        end
                    end

                    for k3, j in pairs(u404) do
                        for k4, k5 in pairs(u0.shells) do
                            if 0 < (j:GetAttribute("Health"))
                                and k5
                                and not k5:GetAttribute("Exploded")
                                and detectObjectsInLineOfSight(j, k5, a1) then
                                Position = k5.Position
                                Position_2 = a1.PrimaryPart.Position

                                if not u42[k5] then
                                    u42[k5] = Position
                                end

                                Magnitude = (Position_2 - Position).Magnitude
                                Magnitude_2 = (Position_2 - u42[k5]).Magnitude

                                if 180
                                    < ((Position_2 - Position).Unit:Dot((k5:GetVelocityAtPosition(Position)))) then
                                    u19 = true
                                    u41 = true
                                end

                                u42[k5] = Position
                            end
                        end
                    end

                    for k6, n in pairs(u0.shells) do
                        v3 = false

                        for k7, m in pairs(u404) do
                            if 0 < (m:GetAttribute("Health"))
                                and n
                                and detectObjectsInLineOfSight(m, n, a1)
                                and not n:GetAttribute("Exploded") then
                                v3 = true
                            end
                        end

                        if not v3 and table.find(u0.shells, n) then
                            table.remove(u0.shells, table.find(u0.shells, n))

                            if n:FindFirstChild("MAW") then
                                n:FindFirstChild("MAW"):Destroy()
                            end
                        end
                    end

                    if #workspace.Projectiles:GetChildren() == 0 then
                        u19 = false
                        u41 = false
                        u42 = {}
                    end

                    if #u0.shells == 0 then
                        u19 = false
                        u41 = false
                        u42 = {}
                    end

                    v1 = if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                        LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND")
                    else
                        if not a1:FindFirstChild("MAW_SOUND", true) then
                            (game:GetService("ReplicatedStorage")):WaitForChild("MAW_SOUND"):Clone()
                        else
                            a1:FindFirstChild("MAW_SOUND", true):Clone()

                    if shared.maw_vol then
                        v1.Volume = shared.maw_vol
                    end

                    v1.Parent = LocalPlayer.PlayerGui.Warnings

                    if not u19 then
                        v1:Stop()

                        u32 = nil
                        LocalPlayer.PlayerGui.Warnings.warning.Visible = false
                        u42 = {}
                        u41 = false

                        return
                    end

                    LocalPlayer.PlayerGui.Warnings.warning.Visible = not LocalPlayer.PlayerGui.Warnings.warning.Visible

                    if u41
                        and shared.MAWLaunchesSmoke
                        and shared.MAWLaunchesSmoke.Value
                        and u38
                        and LocalPlayer.PlayerGui:FindFirstChild("SSG")
                        and LocalPlayer.PlayerGui.SSG:FindFirstChild("FrameBox") then
                        if not u33 or 10 <= tick() - u33 then
                            u41 = false
                            u33 = tick()

                            Inputs.doTheThing(LocalPlayer.PlayerGui.SSG.FrameBox, u38, a1, true)
                        end
                    end

                    for k8, i5 in pairs(u0.shells) do
                        if i5:FindFirstChild("MAW") then
                            MAW = i5:FindFirstChild("MAW")
                            MAW.Enabled = not MAW.Enabled
                        else
                            v4 = script:WaitForChild("MAW"):Clone()
                            v4.Adornee = i5
                            v4.Parent = i5
                            v4.MaxDistance = u404[1]:GetAttribute("Range") * 3.57
                        end
                    end

                    if u32 then
                        v2 = tick() - u32
                        Attribute = v1:GetAttribute("DelayPerPlay") or v1.TimeLength

                        if not (Attribute < v2) then
                            return
                        end
                    end

                    u32 = tick()
                    v1.SoundGroup = game.SoundService.Unaffected

                    v1:Play()

                    return
                end

                return
            end

            for k9, i6 in pairs(workspace.Projectiles:GetChildren()) do
                if i6:IsA("BasePart") and i6:HasTag("ATGMShell") and not i6:HasTag("own") then
                    for k10, i7 in pairs(u404) do
                        if 0 < (i7:GetAttribute("Health"))
                            and detectObjectsInLineOfSight(i7, i6, a1)
                            and not table.find(u0.shells, i6) then
                            table.insert(u0.shells, i6)
                        end
                    end
                end
            end

            for k11, i8 in pairs(u404) do
                for k12, i9 in pairs(u0.shells) do
                    if 0 < (i8:GetAttribute("Health"))
                        and i9
                        and not i9:GetAttribute("Exploded")
                        and detectObjectsInLineOfSight(i8, i9, a1) then
                        Position = i9.Position
                        Position_2 = a1.PrimaryPart.Position

                        if not u42[i9] then
                            u42[i9] = Position
                        end

                        Magnitude = (Position_2 - Position).Magnitude
                        Magnitude_2 = (Position_2 - u42[i9]).Magnitude

                        if 180 < ((Position_2 - Position).Unit:Dot((i9:GetVelocityAtPosition(Position)))) then
                            u19 = true
                            u41 = true
                        end

                        u42[i9] = Position
                    end
                end
            end

            for k13, i10 in pairs(u0.shells) do
                v3 = false

                for k14, i11 in pairs(u404) do
                    if 0 < (i11:GetAttribute("Health"))
                        and i10
                        and detectObjectsInLineOfSight(i11, i10, a1)
                        and not i10:GetAttribute("Exploded") then
                        v3 = true
                    end
                end

                if not v3 and table.find(u0.shells, i10) then
                    table.remove(u0.shells, table.find(u0.shells, i10))

                    if i10:FindFirstChild("MAW") then
                        i10:FindFirstChild("MAW"):Destroy()
                    end
                end
            end

            if #workspace.Projectiles:GetChildren() == 0 then
                u19 = false
                u41 = false
                u42 = {}
            end

            if #u0.shells == 0 then
                u19 = false
                u41 = false
                u42 = {}
            end

            v1 = if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND")
            else
                if not a1:FindFirstChild("MAW_SOUND", true) then
                    (game:GetService("ReplicatedStorage")):WaitForChild("MAW_SOUND"):Clone()
                else
                    a1:FindFirstChild("MAW_SOUND", true):Clone()

            if shared.maw_vol then
                v1.Volume = shared.maw_vol
            end

            v1.Parent = LocalPlayer.PlayerGui.Warnings

            if u19 then
                LocalPlayer.PlayerGui.Warnings.warning.Visible = not LocalPlayer.PlayerGui.Warnings.warning.Visible

                if u41
                    and shared.MAWLaunchesSmoke
                    and shared.MAWLaunchesSmoke.Value
                    and u38
                    and LocalPlayer.PlayerGui:FindFirstChild("SSG")
                    and LocalPlayer.PlayerGui.SSG:FindFirstChild("FrameBox") then
                    if not u33 or 10 <= tick() - u33 then
                        u41 = false
                        u33 = tick()

                        Inputs.doTheThing(LocalPlayer.PlayerGui.SSG.FrameBox, u38, a1, true)
                    end
                end

                for k15, i12 in pairs(u0.shells) do
                    if i12:FindFirstChild("MAW") then
                        MAW = i12:FindFirstChild("MAW")
                        MAW.Enabled = not MAW.Enabled
                    else
                        v4 = script:WaitForChild("MAW"):Clone()
                        v4.Adornee = i12
                        v4.Parent = i12
                        v4.MaxDistance = u404[1]:GetAttribute("Range") * 3.57
                    end
                end

                if u32 then
                    v2 = tick() - u32
                    Attribute = v1:GetAttribute("DelayPerPlay") or v1.TimeLength

                    if not (Attribute < v2) then
                        return
                    end
                end

                u32 = tick()
                v1.SoundGroup = game.SoundService.Unaffected

                v1:Play()

                return
            end

            v1:Stop()

            u32 = nil
            LocalPlayer.PlayerGui.Warnings.warning.Visible = false
            u42 = {}
            u41 = false
        end
    end)
    local v1 = workspace.Projectiles.ChildAdded:Connect(function(a1)
        -- Line: 275
        -- upvalues: LocalPlayer (upval), detectObjectsInLineOfSight (upval), u0 (upval)
        if a1:HasTag("ATGMShell") and not a1:HasTag("own") then
            local v1 = {}
            local v2 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))

            if v2 then
                for k, v in pairs(v2.Turret:FindFirstChild("Turret", true):GetChildren()) do
                    if v.Name == "MAW" then
                        table.insert(v1, v)
                    end
                end

                for k2, i in pairs(v2.Hull:FindFirstChild("Hull", true):GetChildren()) do
                    if i.Name == "MAW" then
                        table.insert(v1, i)
                    end
                end
            end

            for k3, j in pairs(v1) do
                if 0 < (j:GetAttribute("Health"))
                    and a1
                    and detectObjectsInLineOfSight(j, a1, v2)
                    and not table.find(u0.shells, a1) then
                    table.insert(u0.shells, a1)
                end
            end
        end
    end)

    table.insert(shared.turretConns, v1)

    v1 = workspace.Projectiles.ChildRemoved:Connect(function(a1)
        -- Line: 308
        -- upvalues: u0 (upval), u19 (upval), LocalPlayer (upval)
        if a1:IsA("BasePart") and table.find(u0.shells, a1) then
            table.remove(u0.shells, table.find(u0.shells, a1))

            if a1:FindFirstChild("MAW") then
                a1:FindFirstChild("MAW"):Destroy()
            end

            if #u0.shells == 0 or #workspace.Projectiles:GetChildren() == 0 then
                u19 = false

                if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                    LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND"):Destroy()
                end

                LocalPlayer.PlayerGui.Warnings.warning.Visible = false
            end
        end
    end)
    table.insert(shared.turretConns, v1)
end

return u0
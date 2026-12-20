-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.MAW
-- Decompile time: 18.60 ms

local u0 = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game:GetService("Players").LocalPlayer
local u17 = game:GetService("RunService")
local u18 = nil
local u19 = false
u0.shells = {}
local u21 = {Health = 5, Range = 1000, HzSect = 50, VtSect = 50}
local u25 = setmetatable(
    {},
    {__mode = "k"}
)

local function sensorAttr(a1, a2) -- Line: 25; upvalues: u25 (val), u21 (val)
    local Attribute = a1:GetAttribute(a2)

    if type(Attribute) == "number" then
        return Attribute
    end

    local v1 = u25[a1]

    if not v1 then
        u25[a1] = {}
    end

    if not v1[a2] then
        v1[a2] = true
        warn(string.format("MAW: sensor %s has no usable %s attribute (got %s) -- defaulting to %s", a1:GetFullName(), a2, typeof(Attribute), (tostring(u21[a2]))))
    end

    return u21[a2]
end

local function sensorHealth(a1) -- Line: 48; upvalues: sensorAttr (val)
    return (sensorAttr(a1, "Health"))
end

local u29 = RaycastParams.new()
u29.IgnoreWater = true

local function hasLineOfSight_(a1, a2, a3) -- Line: 55; upvalues: u29 (val)
    local Unit = (a2.Position - a1).Unit
    local Magnitude = (a2.Position - a1).Magnitude
    u29.ExcludeInstances = {a3}
    local v1 = workspace:Raycast(a1, Unit * Magnitude, u29)
    local Instance = v1 and v1.Instance
    local Position = v1 and v1.Position or a1 + Unit * Magnitude

    if Instance and (Position - a1).Magnitude < Magnitude then
        return false
    end

    return true
end

local function detectObjectsInLineOfSight(a1, a2, a3) -- Line: 71; upvalues: sensorAttr (val), hasLineOfSight_ (val)
    local v1 = sensorAttr(a1, "HzSect")
    local v2 = sensorAttr(a1, "VtSect")
    local v3, v4 = (CFrame.new(a1.Position, a1.Position + a1.CFrame.LookVector)):ToObjectSpace((CFrame.new(a1.Position, a2.Position))):ToOrientation()
    local v5 = math.abs((math.deg(v3)))
    local v6 = math.abs((math.deg(v4)))
    v4 = a1.CFrame.LookVector:Dot((a2.Position - a1.Position).Unit)
    local v7 = math.abs((a1.Position - a2.Position).Magnitude)

    if sensorAttr(a1, "Range") * 3.57 <= v7 or not (v4 > 0) then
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

function stop() -- Line: 105; upvalues: u19 (ref), u0 (val), LocalPlayer (val)
    u19 = false
    u0.shells = {}

    if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
        LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND"):Destroy()
    end

    LocalPlayer.PlayerGui.Warnings.warning.Visible = false
end

function u0.init(a1)
    -- Line: 117
    -- upvalues: ReplicatedStorage (val), u0 (val), u17 (val), u18 (ref), sensorAttr (val)
    -- upvalues: detectObjectsInLineOfSight (val), u19 (ref), LocalPlayer (val)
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
        -- Line: 138
        -- upvalues: a1 (val), u18 (upval), sensorAttr (upval), detectObjectsInLineOfSight (upval), u0 (upval)
        -- upvalues: u42 (ref), u19 (upval), u41 (ref), LocalPlayer (upval), u38 (val), u33 (ref), Inputs (val)
        -- upvalues: u32 (ref)
        if not a1 or a1:GetAttribute("Dead") then
            stop()
            return
        end

        if not u18 then
            u18 = tick()
        end

        if 0.1 <= tick() - u18 then
            local Magnitude, Magnitude_2, Position, Position_2, v1
            u18 = tick()
            local u393 = {}

            if a1 then
                if not a1 then
                    return
                end

                pcall(function() -- Line: 163; upvalues: a1 (upval), u393 (val)
                    for k, v in pairs(a1:GetDescendants()) do
                        if v.Name == "MAW" then
                            table.insert(u393, v)
                        end
                    end
                end)
            end

            for k, v in pairs(workspace.Projectiles:GetChildren()) do
                if v:IsA("BasePart") and v:HasTag("ATGMShell") and not v:HasTag("own") then
                    for k2, i in pairs(u393) do
                        if 0 < (sensorAttr(i, "Health"))
                            and detectObjectsInLineOfSight(i, v, a1)
                            and not table.find(u0.shells, v) then
                            table.insert(u0.shells, v)
                        end
                    end
                end
            end

            for k3, j in pairs(u393) do
                for k4, k5 in pairs(u0.shells) do
                    if 0 < (sensorAttr(j, "Health"))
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

                        if 180 < ((Position_2 - Position).Unit:Dot((k5:GetVelocityAtPosition(Position)))) then
                            u19 = true
                            u41 = true
                        end

                        u42[k5] = Position
                    end
                end
            end

            for k6, n in pairs(u0.shells) do
                v1 = false

                for k7, m in pairs(u393) do
                    if 0 < (sensorAttr(m, "Health"))
                        and n
                        and detectObjectsInLineOfSight(m, n, a1)
                        and not n:GetAttribute("Exploded") then
                        v1 = true
                    end
                end

                if not v1 and table.find(u0.shells, n) then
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

            local v2 = if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND")
            else
                if not a1:FindFirstChild("MAW_SOUND", true) then
                    (game:GetService("ReplicatedStorage")):WaitForChild("MAW_SOUND"):Clone()
                else
                    a1:FindFirstChild("MAW_SOUND", true):Clone()

            if shared.maw_vol then
                v2.Volume = shared.maw_vol
            end

            v2.Parent = LocalPlayer.PlayerGui.Warnings

            if u19 then
                local MAW, v3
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
                        v3 = script:WaitForChild("MAW"):Clone()
                        v3.Adornee = i5
                        v3.Parent = i5
                        v3.MaxDistance = sensorAttr(u393[1], "Range") * 3.57
                    end
                end

                if u32 then
                    local v4 = tick() - u32
                    local Attribute = v2:GetAttribute("DelayPerPlay") or v2.TimeLength

                    if not (Attribute < v4) then
                        return
                    end
                end

                u32 = tick()
                v2.SoundGroup = game.SoundService.Unaffected

                v2:Play()

                return
            end

            v2:Stop()

            u32 = nil
            LocalPlayer.PlayerGui.Warnings.warning.Visible = false
            u42 = {}
            u41 = false
        end
    end)
    local v1 = workspace.Projectiles.ChildAdded:Connect(function(a1)
        -- Line: 304
        -- upvalues: LocalPlayer (upval), sensorAttr (upval), detectObjectsInLineOfSight (upval), u0 (upval)
        if a1:HasTag("ATGMShell") and not a1:HasTag("own") then
            local v1 = {}
            local v2 = workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))

            if v2 then
                for k, v in pairs(v2:GetDescendants()) do
                    if v.Name == "MAW" then
                        table.insert(v1, v)
                    end
                end
            end

            for k2, i in pairs(v1) do
                if 0 < (sensorAttr(i, "Health"))
                    and a1
                    and detectObjectsInLineOfSight(i, a1, v2)
                    and not table.find(u0.shells, a1) then
                    table.insert(u0.shells, a1)
                end
            end
        end
    end)

    table.insert(shared.turretConns, v1)

    v1 = workspace.Projectiles.ChildRemoved:Connect(function(a1)
        -- Line: 332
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
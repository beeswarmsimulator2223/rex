-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.fx_client.fx_client
-- Decompile time: 9.64 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local v1 = ReplicatedStorage:FindFirstChild("heli_fx_rep")

if v1 then
    v1.OnClientEvent:Connect(function(a1, a2, a3, a4, a5) -- Line: 9; upvalues: LocalPlayer (val)
        if a1 == LocalPlayer then
            return
        end

        if a2 and a2.Parent and a5 and a4 then
            local u9 = a2:Clone()

            if a3.properties then
                for k, v in pairs(a3.properties) do
                    pcall(function() -- Line: 17; upvalues: u9 (val), k (val), v (val)
                        u9[k] = v
                    end)
                end
            end

            u9.Parent = a4
            u9.Enabled = true

            if a3.emit then
                u9:Emit(a3.emit)
            end

            task.delay(
                3,
                function() -- Line: 26; upvalues: u9 (val)
                    if u9 then
                        u9:Destroy()
                    end
                end
            )
        end
    end)
end

local u26 = {}

local function bindGroundSnap(a1) -- Line: 34; upvalues: u26 (val), LocalPlayer (val), RunService (val)
    local GroundEffect, attach

    if u26[a1] or a1.Name == ("Chassis%*"):format(LocalPlayer.Name) then
        return
    end

    local u10 = nil
    local u92 = nil

    for i = 1, 30 do
        for i2, v in ipairs(a1:GetDescendants()) do
            if v:IsA("BasePart") then
                attach = v:FindFirstChild("attach")
                GroundEffect = attach and attach:FindFirstChild("GroundEffect")

                if GroundEffect and GroundEffect:IsA("Attachment") then
                    u10 = v
                    u92 = GroundEffect
                    break
                end
            end
        end

        if u10 then
            break
        end

        task.wait()
    end

    if not u10 then
        return
    end

    local u81 = RaycastParams.new()
    u81.ExcludeInstances = {a1}
    local v1 = RunService.Heartbeat:Connect(function() -- Line: 59; upvalues: u10 (ref), u81 (val), u92 (ref)
        if not u10.Parent then
            return
        end

        local CFrame = u10.CFrame
        local v1 = workspace:Raycast(CFrame.Position, -CFrame.UpVector * 1000, u81)

        if v1 then
            u92.WorldPosition = v1.Position
        end
    end)
    u26[a1] = v1

    a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 68; upvalues: u26 (upval), a1 (val)
        if not a2 and u26[a1] then
            u26[a1]:Disconnect()

            u26[a1] = nil
        end
    end)
end

local Vehicles = workspace:WaitForChild("Vehicles")

for i, v in ipairs(Vehicles:GetChildren()) do
    if v:IsA("Model") and v:GetAttribute("heli") then
        task.spawn(bindGroundSnap, v)
    end
end

Vehicles.ChildAdded:Connect(function(a1) -- Line: 78; upvalues: bindGroundSnap (val)
    if not a1:IsA("Model") then
        return
    end

    if a1:GetAttribute("heli") then
        task.spawn(bindGroundSnap, a1)
    end
end)

local heli_rotor_wash = ReplicatedStorage:FindFirstChild("heli_rotor_wash")

if heli_rotor_wash then
    local Dust = (((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("HeliHi")):WaitForChild("EffectHandler"):WaitForChild("Effects")):FindFirstChild("Dust")
    local u83 = {}

    if Dust then
        for i2, i3 in ipairs(Dust:GetChildren()) do
            if i3:IsA("ParticleEmitter") then
                u83[#u83 + 1] = i3
            end
        end
    end

    local u105 = {}

    local function ensureDustFor(a1) -- Line: 105; upvalues: u105 (val), u83 (val)
        local v1
        local v2 = u105[a1]

        if v2 then
            return v2
        end

        if #u83 == 0 then
            return nil
        end

        local u6 = {}

        for i, v in ipairs(u83) do
            v1 = v:Clone()
            v1.Enabled = false
            v1.Parent = a1
            u6[i] = v1
        end

        u105[a1] = u6
        a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 120; upvalues: u6 (ref), u105 (upval), a1 (val)
            if not a2 then
                for i, v in ipairs(u6) do
                    v:Destroy()
                end

                u105[a1] = nil
            end
        end)

        return u6
    end

    heli_rotor_wash.OnClientEvent:Connect(function(a1, a2, a3, a4)
        -- Line: 130
        -- upvalues: LocalPlayer (val), ensureDustFor (val)
        if a1 == LocalPlayer then
            return
        end

        if a3 and a3:IsA("Attachment") then
            if a4 then
                a3.CFrame = a4
            end

            local v1 = ensureDustFor(a3)

            if not v1 then
                return
            end

            for i, v in ipairs(v1) do
                v.Enabled = a2
            end
        end
    end)
end
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["heli_suspension_client.local 2"]
-- Decompile time: 3.25 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v1 = (ReplicatedStorage:WaitForChild("VehicleModuleScripts"):WaitForChild("HeliControls"):WaitForChild("LandingGear"))
local u20 = require(v1)
local LocalPlayer = (game:GetService("Players")).LocalPlayer
local u28 = nil
local u29 = nil
local u30 = 0

ReplicatedStorage.activate_suspension.OnClientEvent:Connect(function(a1)
    -- Line: 17
    -- upvalues: LocalPlayer (val), u30 (ref), u28 (ref), u29 (ref), u20 (val)
    if a1 and a1:IsA("Actor") and a1:IsDescendantOf(workspace) then
        if (a1.Name:sub(8, #a1.Name)) ~= LocalPlayer.Name then
            return
        end

        u30 = u30 + 1
        local u20_2 = u30

        local function superseded() -- Line: 29; upvalues: u30 (upval), u20_2 (val)
            return u30 ~= u20_2
        end

        local HullNode = a1:WaitForChild("HullNode", 10)

        if HullNode then
            local v1 = u30 ~= u20_2

            if not v1 then
                local Config = HullNode:WaitForChild("Config", 10)

                if not Config then
                    warn("Config folder not found in helicopter model")
                    return
                end

                if u30 ~= u20_2 then
                    return
                end

                local Config_2 = Config:WaitForChild("Config", 10)

                if not Config_2 then
                    warn("Config module not found in Config folder")
                    return
                end

                if u30 ~= u20_2 then
                    return
                end

                v1 = require(Config_2)
                HullNode:WaitForChild("Wheels", 10)

                if u30 ~= u20_2 then
                    return
                end

                if a1.Parent and a1:IsDescendantOf(workspace) and HullNode.Parent then
                    if u28 then
                        u28:Destroy()

                        u28 = nil
                        u29 = nil
                    end

                    u28 = u20.new(HullNode, v1, nil, false)
                    u29 = a1

                    a1.Destroying:Once(function() -- Line: 68; upvalues: u29 (upval), a1 (val), u28 (upval)
                        if u29 == a1 and u28 then
                            u28:Destroy()

                            u28 = nil
                            u29 = nil
                        end
                    end)
                end
            end
        end
    end
end)
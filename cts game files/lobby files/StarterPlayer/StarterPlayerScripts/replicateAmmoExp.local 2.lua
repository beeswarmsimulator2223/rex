-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["replicateAmmoExp.local 2"]
-- Decompile time: 4.15 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatorAmmoExplosion = game.ReplicatedStorage:WaitForChild("ReplicatorAmmoExplosion", 5)
local Debris = game:GetService("Debris")

game:GetService("PhysicsService")
game:GetService("RunService")

local FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")
local ShakeConfig = require(game.StarterGui.Freecam.CameraShaker.ShakeConfig)

ReplicatorAmmoExplosion.OnClientEvent:Connect(function(a1)
    -- Line: 11
    -- upvalues: ShakeConfig (val), FreeCamShake (val), Debris (val)
    local u5 = ShakeConfig.calculateShakeTankDeath(a1.Position, 100)
    local u15 = math.abs((workspace.CurrentCamera.CFrame.Position - a1.Position).Magnitude)
        / 3.57
    local u16 = u15 / 343
    local AmmoCookSound = a1.AmmoCookSound
    local AmmoExplodeSound = a1.AmmoExplodeSound

    spawn(function()
        -- Line: 17
        -- upvalues: u16 (val), FreeCamShake (upval), u5 (val), AmmoCookSound (val), Debris (upval)
        -- upvalues: AmmoExplodeSound (val), a1 (val), u15 (val)
        if not (u16 < 0.03) then
            if AmmoCookSound:FindFirstChild("EQ") then
                AmmoCookSound.EQ.MidGain = -u15 ^ 2 / 36000
                AmmoCookSound.EQ.HighGain = -u15 ^ 2 / 12000
                AmmoCookSound.Reverb.WetLevel = u15 ^ 2 / 300000
                AmmoExplodeSound.EQ.MidGain = -u15 ^ 2 / 36000
                AmmoExplodeSound.EQ.HighGain = -u15 ^ 2 / 12000
                AmmoExplodeSound.Reverb.WetLevel = u15 ^ 2 / 300000

                task.delay(
                    u16,
                    function()
                        -- Line: 52
                        -- upvalues: FreeCamShake (upval), u5 (upval), AmmoCookSound (upval), Debris (upval)
                        -- upvalues: AmmoExplodeSound (upval), a1 (upval)
                        debug.profilebegin("replicateAmmoExp")
                        FreeCamShake:Fire(u5.intensity, u5.roughness, u5.fadeIn, u5.fadeOut)

                        AmmoCookSound.Playing = true
                        Debris:AddItem(AmmoCookSound, AmmoCookSound.TimeLength / AmmoCookSound.PlaybackSpeed)

                        AmmoExplodeSound.Playing = true
                        Debris:AddItem(AmmoExplodeSound, AmmoExplodeSound.TimeLength / AmmoExplodeSound.PlaybackSpeed)

                        if AmmoExplodeSound:FindFirstChild("DistantSound") then
                            local DistantSound = AmmoExplodeSound:FindFirstChild("DistantSound")
                            DistantSound.Parent = a1
                            local Position = workspace.CurrentCamera.CFrame.Position
                            local Position_2 = a1.Position
                            local v1 = DistantSound:GetAttribute("Min") * 3.57 or 20
                            local Magnitude = (Position - Position_2).Magnitude
                            local Volume = DistantSound.Volume

                            if Magnitude < v1 then
                                Volume = 0
                            end

                            DistantSound.PlaybackSpeed = AmmoExplodeSound.PlaybackSpeed
                            DistantSound.Volume = Volume
                            DistantSound.Playing = true
                        end

                        debug.profileend()
                    end
                )
            end

            return
        end

        FreeCamShake:Fire(u5.intensity, u5.roughness, u5.fadeIn, u5.fadeOut)

        AmmoCookSound.Playing = true
        Debris:AddItem(AmmoCookSound, AmmoCookSound.TimeLength / AmmoCookSound.PlaybackSpeed)

        AmmoExplodeSound.Playing = true
        Debris:AddItem(AmmoExplodeSound, AmmoExplodeSound.TimeLength / AmmoExplodeSound.PlaybackSpeed)

        if not AmmoExplodeSound:FindFirstChild("DistantSound") then
            return
        end

        local DistantSound = AmmoExplodeSound:FindFirstChild("DistantSound")
        DistantSound.Parent = a1
        local Position = workspace.CurrentCamera.CFrame.Position
        local Position_2 = a1.Position
        local v1 = DistantSound:GetAttribute("Min") * 3.57 or 20
        local Magnitude = (Position - Position_2).Magnitude
        local Volume = DistantSound.Volume

        if Magnitude < v1 then
            Volume = 0
        end

        DistantSound.PlaybackSpeed = AmmoExplodeSound.PlaybackSpeed
        DistantSound.Volume = Volume
        DistantSound.Playing = true
    end)
end)
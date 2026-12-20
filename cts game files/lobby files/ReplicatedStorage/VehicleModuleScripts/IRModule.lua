-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.IRModule
-- Decompile time: 4.46 ms

local u0 = {}
u0.__index = u0
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ViewportSize = workspace.CurrentCamera.ViewportSize
local Projectiles = workspace.Projectiles
local Vehicles = workspace.Vehicles
u0.seeker = nil
u0.lockedTarget = nil
u0.locked = false

function u0.isInCone(a1, a2, a3, a4) -- Line: 16
    return math.deg((math.acos((a3:Dot((a1 - a2).Unit))))) <= a4 / 2
end

function u0.getClosestTarget(a1, a2, a3) -- Line: 23; upvalues: Projectiles (val), u0 (val), Vehicles (val)
    local Magnitude_2
    local PrimaryPart = nil
    local v1 = (1 / 0)
    local v2, v3, v4 = a1, a2, a3

    for k, v in pairs(Projectiles:GetChildren()) do
        if v:IsA("BasePart") then
            if v.Name == "Flare" then
                if u0.isInCone(v.Position, v2, v3, v4) then
                    Magnitude_2 = (v.Position - v2).Magnitude

                    if Magnitude_2 < v1 then
                        v1 = Magnitude_2
                        PrimaryPart = v
                    end
                end
            elseif v.Name == "FlarePart" and u0.isInCone(v.Position, v2, v3, v4) then
                Magnitude_2 = (v.Position - v2).Magnitude

                if Magnitude_2 < v1 then
                    v1 = Magnitude_2
                    PrimaryPart = v
                end
            end
        end
    end

    if not PrimaryPart then
        local Magnitude

        for k2, i in pairs(Vehicles:GetChildren()) do
            if i:IsA("Model")
                and i.PrimaryPart
                and u0.isInCone(i.PrimaryPart.Position, v2, v3, v4) then
                Magnitude = (i.PrimaryPart.Position - v2).Magnitude

                if Magnitude < v1 then
                    v1 = Magnitude
                    PrimaryPart = i.PrimaryPart
                end
            end
        end
    end

    return PrimaryPart
end

function u0.initializeSeeker(a1) -- Line: 51; upvalues: u0 (val), Players (val), RunService (val)
    u0.seeker = a1

    if not u0.seeker then
        return false
    end

    RunService:UnbindFromRenderStep("SeekerUpdate")

    RunService:BindToRenderStep(
        "SeekerUpdate",
        Enum.RenderPriority.Camera.Value + 1,
        function() -- Line: 57; upvalues: Players (upval), RunService (upval), u0 (upval), a1 (val)
            local LocalPlayer = Players.LocalPlayer
            local Vehicles = workspace.Vehicles
            local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                or ("Chassis%*"):format(LocalPlayer.Name)

            if not Vehicles:FindFirstChild(Attribute) then
                RunService:UnbindFromRenderStep("SeekerUpdate")
                return
            end

            u0.seeker = a1

            if not u0.seeker then
                return false
            end

            local Position = u0.seeker.Parent.Position
            local LookVector = u0.seeker.Parent.CFrame.LookVector
            local Attribute_2 = u0.seeker.Parent:GetAttribute("FOV")
            u0.seeker.Parent.CanQuery = false
            u0.seeker.Parent.Transparency = 0
            u0.seeker.Parent.CanCollide = false
            local v1 = 17.9 * Attribute_2
            u0.seeker.Parent.Cage.BillboardGui.Size = UDim2.new(0, v1, 0, v1)
            u0.seeker.Parent.Cage.BillboardGui.Enabled = true
            v1 = u0.getClosestTarget(Position, LookVector, Attribute_2)

            if v1 ~= u0.lockedTarget then
                u0.lockedTarget = v1

                if u0.lockedTarget then
                    u0.locked = true
                    u0.seeker.Parent.Cage.BillboardGui.SeekerCage.UIStroke.Color = Color3.new(1, 0, 0)

                    print("Locked onto target:", u0.lockedTarget.Name, "FOV:", Attribute_2)

                    return
                end

                u0.locked = false
                u0.seeker.Parent.Cage.BillboardGui.SeekerCage.UIStroke.Color = Color3.new(0.741176, 0.741176, 0.741176)

                print("No target in IRModule.seeker range.")
            end
        end
    )

    return true
end

function u0.getLockedTarget() -- Line: 105; upvalues: u0 (val)
    if not u0.seeker then
        return nil
    end

    return u0.lockedTarget
end

return u0
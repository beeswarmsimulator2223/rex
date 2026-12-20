-- Script path: game:GetService("ReplicatedStorage").DamageSim.Damage
-- Decompile time: 3.47 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
game:GetService("Debris")

local u11 = {SHOW_NON_DAMAGING_SPALL = true}

function u11.shouldShowNonDamagingSpall() -- Line: 7; upvalues: u11 (val)
    local Attribute = workspace:GetAttribute("ShowNonDamagingSpall")

    if Attribute ~= nil then
        return Attribute == true
    end

    local ShowNonDamagingSpall = shared.ShowNonDamagingSpall

    if ShowNonDamagingSpall == nil then
        return u11.SHOW_NON_DAMAGING_SPALL == true
    end

    if typeof(ShowNonDamagingSpall) == "Instance" then
        ShowNonDamagingSpall = ShowNonDamagingSpall.Value
    end

    return ShowNonDamagingSpall == true
end

local u18 = BrickColor.new(1, 0.533333, 0)
local u23 = BrickColor.new(0.99, 0.91, 0.55)
local u28 = Color3.fromRGB(255, 225, 52)
local Color = u23.Color
local u30 = 0

function u11.resetSpallBudget() -- Line: 29; upvalues: u30 (ref)
    u30 = 0
end

function u11.Damage(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 33
    -- upvalues: u11 (val), u30 (ref), u18 (val), u23 (val), u28 (val), Color (val)
    if not a10 then
        a10 = {}
    end

    local Attribute = a5 and a5:GetAttribute("Health") and 0 < (a5:GetAttribute("Health"))

    if not a3 and _G.showballistics then
        local v1 = Attribute

        if not Attribute and u11.shouldShowNonDamagingSpall() and u30 < 40 then
            u30 = u30 + 1
            v1 = true
        end

        local Magnitude = (a1 - a2).Magnitude

        if v1 and Magnitude > 0.0001 then
            local Shrapnel = game.ReplicatedStorage.DamageSim.temp:FindFirstChild("Shrapnel")
                or Instance.new("Model", game.ReplicatedStorage.DamageSim.temp)
            Shrapnel.Name = "Shrapnel"
            local Part = Instance.new("Part")
            Part.Shape = Enum.PartType.Cylinder
            Part.Size = Vector3.new(Magnitude, 0.08, 0.08)
            Part.BrickColor = a11 or Attribute and u18 or u23
            Part.CFrame = (CFrame.new(a1, a2)) * CFrame.new(0, 0, -Magnitude / 2)
                * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CollisionGroup = "1IGNORED"
            Part.Material = Enum.Material.SmoothPlastic
            Part.EnableFluidForces = false
            Part.Parent = Shrapnel
            local v2 = Instance.new("Highlight", Part)
            v2.FillColor = a11 and a11.Color or Attribute and u28 or Color
            v2.FillTransparency = 0.5
            v2.OutlineTransparency = 1
            v2.Adornee = Part
        end
    end

    if Attribute then
        local Attribute_3 = a5:GetAttribute("PartRef")

        if not a10[Attribute_3] then
            a10[Attribute_3] = -a4
        elseif a10[Attribute_3] ~= 0 then
            a10[Attribute_3] = a10[Attribute_3] - a4
        end

        _G.didhit = true
    end

    return a10
end

return u11
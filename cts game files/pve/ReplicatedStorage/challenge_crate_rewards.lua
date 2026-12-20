-- Script path: game:GetService("ReplicatedStorage").challenge_crate_rewards
-- Decompile time: 2.27 ms

local v1 = {amounts = {Challenge1 = 4, Challenge2 = 8, Challenge3 = 11}}
local u2 = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical"}

function v1.crate_for_tier(a1) -- Line: 11; upvalues: u2 (val)
    return u2[math.ceil((math.clamp(math.floor((tonumber(a1)) or 12), 1, 12)) / 2)]
end

function v1.make_icon(a1, a2) -- Line: 17
    local Crates = (game:GetService("ReplicatedStorage")):FindFirstChild("Crates")
    local v1 = Crates and a1 and Crates:FindFirstChild(a1)

    if v1 and v1.PrimaryPart then
        v1 = v1:Clone()
        local v2 = Instance.new("ViewportFrame")
        v2.Name = "crateicon"
        v2.BackgroundTransparency = 1

        if a2 then
            v2.Size = a2.Size
            v2.Position = a2.Position
            v2.AnchorPoint = a2.AnchorPoint
            v2.SizeConstraint = a2.SizeConstraint
            v2.LayoutOrder = a2.LayoutOrder
            v2.ZIndex = a2.ZIndex
        end

        local v3 = Instance.new("Camera", v2)
        v3.FieldOfView = 1
        v3.CFrame = (CFrame.new(v1.PrimaryPart.CFrame.Position))
            * CFrame.Angles(0, 3.6651914291880923, 0)
            * CFrame.Angles(-0.5235987755982988, 0, 0)
            * CFrame.new(0, 0, 500)
        v2.CurrentCamera = v3
        v2.Ambient = Color3.fromRGB(200, 200, 200)
        v2.LightColor = Color3.fromRGB(255, 252, 148)
        v2.LightDirection = v1.PrimaryPart.Position - v3.CFrame.Position
            + Vector3.new(400, 200, 400)
        v1.Parent = v2

        return v2
    end

    return nil
end

return v1
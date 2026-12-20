-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.HalloweenButton
-- Decompile time: 25.07 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HalloweenCard = require(ReplicatedStorage:WaitForChild("HalloweenCard"))
local u21 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u22 = {"spawn", "gameplay"}
local u25 = {}

local function rightGroup(a1) -- Line: 14; upvalues: u21 (val)
    local v1 = u21:FindFirstChild(a1)
    local top = v1 and v1:FindFirstChild("top")

    return top and top:FindFirstChild("right")
end

local function place(a1, a2) -- Line: 20; upvalues: u25 (val), u21 (val), HalloweenCard (val)
    local v1 = u25[a1]

    if not a2 then
        if v1 then
            v1:Destroy()

            u25[a1] = nil
        end

        return
    end

    if v1 and v1.Parent then
        return
    end

    local v2 = u21:FindFirstChild(a1)
    local top = v2 and v2:FindFirstChild("top")
    local v3 = top and top:FindFirstChild("right")

    if not v3 then
        return
    end

    v1 = HalloweenCard.button(
        "halloween",
        "icon",
        {
            Size = UDim2.fromScale(0.7, 0.7),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            LayoutOrder = if a1 ~= "gameplay" then -12 else -9,
        }
    )

    if a1 == "gameplay" then
        v1:SetAttribute("respecthide", true)

        local vk = v3:FindFirstChild("vk")

        if vk then
            v1.Visible = vk.Visible
        end
    end

    v1.Parent = v3
    u25[a1] = v1
end

HalloweenCard.watch(function(a1) -- Line: 53; upvalues: u22 (val), place (val)
    for i, v in ipairs(u22) do
        place(v, a1)
    end
end)

u21.ChildAdded:Connect(function(a1) -- Line: 61; upvalues: u22 (val), HalloweenCard (val), place (val)
    if table.find(u22, a1.Name) then
        a1:WaitForChild("top", 10)

        local v1 = HalloweenCard.enabled()

        for i, v in ipairs(u22) do
            place(v, v1)
        end
    end
end)
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["HalloweenButton.local 2"]
-- Decompile time: 2.28 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HalloweenCard = require(ReplicatedStorage:WaitForChild("HalloweenCard"))
HalloweenCard.garage = true
local u22 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u23 = nil

local function host() -- Line: 12; upvalues: u22 (val)
    local TopBar = u22:FindFirstChild("TopBar")
    local FrameBar = TopBar and TopBar:FindFirstChild("FrameBar")

    return FrameBar and FrameBar:FindFirstChild("CenterRight")
end

local function sync(a1) -- Line: 18; upvalues: u23 (ref), u22 (val), HalloweenCard (val)
    if not a1 then
        if u23 then
            u23:Destroy()

            u23 = nil
        end

        return
    end

    local TopBar = u22:FindFirstChild("TopBar")
    local FrameBar = TopBar and TopBar:FindFirstChild("FrameBar")
    local v1 = FrameBar and FrameBar:FindFirstChild("CenterRight")

    if not v1 then
        return
    end

    if u23 and u23.Parent == v1 then
        return
    end

    if u23 then
        u23:Destroy()
    end

    u23 = HalloweenCard.button(
        "Halloween",
        "ImageLabel",
        {
            LayoutOrder = 3,
            BackgroundTransparency = 0.5,
            Size = UDim2.fromOffset(36, 36),
            BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        }
    )
    local ImageLabel = u23.ImageLabel
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel.Position = UDim2.new(0, 7, 0.5, 0)
    ImageLabel.Size = UDim2.fromOffset(22, 22)
    u23.Parent = v1
end

HalloweenCard.watch(sync)

u22.ChildAdded:Connect(function(a1) -- Line: 48; upvalues: sync (val), HalloweenCard (val)
    if a1.Name == "TopBar" then
        a1:WaitForChild("FrameBar", 10)
        sync(HalloweenCard.enabled())
    end
end)
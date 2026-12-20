-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.HalloweenClient
-- Decompile time: 13.29 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local HalloweenData = require(ReplicatedStorage:WaitForChild("HalloweenData"))
local ToastNotifications = require(ReplicatedStorage:WaitForChild("ToastNotifications"))
local HalloweenNotify = ReplicatedStorage:WaitForChild("HalloweenNotify")
local u46 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u50 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u55 = Color3.fromRGB(255, 138, 44)
local u56 = {
    ["Will-o'-Wisp"] = true,
    ["Golden Gobstopper"] = true,
    ["Lost Soul"] = true,
    [HalloweenData.special] = true,
}
local u62 = 9000

local function toast(a1, a2) -- Line: 23; upvalues: u62 (ref), ToastNotifications (val), HalloweenData (val)
    u62 = u62 + 1
    ToastNotifications.CreateToast(u62, a1, a2, HalloweenData.images.button, Color3.new(1, 1, 1), 7)
end

local u64 = nil
local u65 = nil
local u66 = nil

local function buildPopup() -- Line: 31; upvalues: u64 (ref), u65 (ref), u66 (ref), u50 (val), u55 (val), u46 (val)
    u64 = Instance.new("ScreenGui")
    u64.Name = "HalloweenPopup"
    u64.ResetOnSpawn = false
    u64.IgnoreGuiInset = true
    u64.DisplayOrder = 5
    u65 = Instance.new("Frame")
    u65.Name = "Candy"
    u65.AnchorPoint = Vector2.new(0.5, 1)
    u65.Position = UDim2.fromScale(0.5, 0.74)
    u65.Size = UDim2.fromScale(0.12, 0.04)
    u65.BackgroundTransparency = 1
    u65.Visible = false
    u65.Parent = u64
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectRatio = 4
    UIAspectRatioConstraint.Parent = u65
    u66 = Instance.new("TextLabel")
    u66.BackgroundTransparency = 1
    u66.Size = UDim2.fromScale(1, 1)
    u66.FontFace = u50
    u66.TextScaled = true
    u66.TextColor3 = u55
    u66.TextXAlignment = Enum.TextXAlignment.Center
    u66.TextStrokeTransparency = 0.6
    u66.Parent = u65
    u64.Parent = u46
end

buildPopup()

local u70 = 0
local u71 = 0

local function showCandy(a1)
    -- Line: 65
    -- upvalues: u64 (ref), u46 (val), buildPopup (val), u71 (ref), u70 (ref), u66 (ref), u65 (ref), TweenService (val)
    if u64.Parent ~= u46 then
        u64:Destroy()
        buildPopup()
    end

    if 1.6 < os.clock() - u71 then
        u70 = 0
    end

    u70 = u70 + a1
    u71 = os.clock()
    u66.Text = "+" .. u70 .. " CANDY"
    u66.TextTransparency = 0
    u65.Visible = true
    local u31 = u71

    task.delay(
        1.6,
        function() -- Line: 80; upvalues: u71 (upval), u31 (val), TweenService (upval), u66 (upval)
            if u71 == u31 then
                TweenService:Create(
                    u66,
                    TweenInfo.new(0.3),
                    {TextTransparency = 1}
                ):Play()
            end
        end
    )
end

HalloweenNotify.OnClientEvent:Connect(function(a1)
    -- Line: 87
    -- upvalues: showCandy (val), u62 (ref), ToastNotifications (val), HalloweenData (val), ReplicatedStorage (val)
    -- upvalues: SoundService (val)
    if type(a1) ~= "table" then
        return
    end

    if a1.kind == "pickup" then
        showCandy(tonumber(a1.candy) or 0)
        return
    end

    if a1.kind == "square" then
        local text = a1.text
        u62 = u62 + 1

        ToastNotifications.CreateToast(u62, "Halloween Event", text, HalloweenData.images.button, Color3.new(1, 1, 1), 7)

        return
    end

    if a1.kind == "reward" then
        local v1 = a1.source .. " reward"
        local name = a1.name
        u62 = u62 + 1

        ToastNotifications.CreateToast(u62, v1, name, HalloweenData.images.button, Color3.new(1, 1, 1), 7)

        return
    end

    if a1.kind == "announce" then
        local text_2 = a1.text
        u62 = u62 + 1

        ToastNotifications.CreateToast(u62, "Golden Gobstopper", text_2, HalloweenData.images.button, Color3.new(1, 1, 1), 7)

        return
    end

    if a1.kind == "special" then
        local MapAlert2 = ReplicatedStorage:FindFirstChild("MapAlert2")

        if MapAlert2 then
            SoundService:PlayLocalSound(MapAlert2)
        end

        local name_2 = a1.name
        u62 = u62 + 1

        ToastNotifications.CreateToast(u62, "Special drop", name_2, HalloweenData.images.button, Color3.new(1, 1, 1), 7)
    end
end)

local v1 = workspace:WaitForChild("HalloweenPickups")
local u84 = {}
local u85 = {}
local u86 = 0

v1.ChildAdded:Connect(function(a1) -- Line: 117; upvalues: u84 (val)
    if a1:IsA("Model") and not u84[a1] then
        u84[a1] = (a1:GetPivot())
    end
end)

v1.ChildRemoved:Connect(function(a1) -- Line: 123; upvalues: u84 (val), u85 (val)
    u84[a1] = nil
    u85[a1] = nil
end)

for i, v in ipairs(v1:GetChildren()) do
    if v:IsA("Model") and not u84[v] then
        u84[v] = (v:GetPivot())
    end
end

local function flight(a1, a2, a3) -- Line: 134
    local v1 = a1:GetAttribute("ThrowFrom")
    local Attribute = a1:GetAttribute("ThrowAt")

    if typeof(v1) == "Vector3" and type(Attribute) == "number" then
        local v2 = (a3 - Attribute) / 0.7

        if v2 >= 1 then
            return nil
        end

        v2 = math.max(v2, 0)
        local Position = a2.Position
        local v3 = 8 + (Position - v1).Magnitude * 0.25
        local v4 = (v1:Lerp(Position, v2)) + (Vector3.new(0, v3 * 4 * v2 * (1 - v2), 0))

        return (a2 - Position + v4) * CFrame.Angles(v2 * 7, v2 * 3, 0)
    end

    return nil
end

RunService.Heartbeat:Connect(function(a1)
    -- Line: 150
    -- upvalues: u84 (val), flight (val), u85 (val), u86 (ref), u56 (val)
    local v1, v2, v3, v4
    local ServerTimeNow = workspace:GetServerTimeNow()

    for k, v in pairs(u84) do
        v2 = flight(k, v, ServerTimeNow)

        if v2 then
            k:PivotTo(v2)

            u85[k] = true
        elseif u85[k] then
            u85[k] = nil
            k:PivotTo(v)
        end
    end

    u86 = u86 + a1

    if u86 < 0.03333333333333333 then
        return
    end

    u86 = 0
    local CurrentCamera = workspace.CurrentCamera
    local Position = CurrentCamera and CurrentCamera.CFrame.Position
    local v5 = os.clock()

    for k2, i in pairs(u84) do
        if k2.PrimaryPart and not u85[k2] and k2:GetAttribute("Pickup") ~= "Toffee Track Link" then
            if not Position or (i.Position - Position).Magnitude < 400 then
                v3 = (i.Position.X + i.Position.Z) * 0.1
                v4 = u56[k2:GetAttribute("Pickup")] and math.sin(v5 * 1.6 + v3) * 0.35
                    or 0
                v1 = i * CFrame.new(0, v4, 0) * (CFrame.Angles(0, (v5 + v3) * 0.6, 0))

                k2:PivotTo(v1)
            end
        end
    end
end)
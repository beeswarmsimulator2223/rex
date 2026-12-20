-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.FreecamMarkers
-- Decompile time: 3.27 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local FreecamRemote = ReplicatedStorage:WaitForChild("FreecamRemote")
local LocalPlayer = Players.LocalPlayer
local Camera = script:WaitForChild("Camera")
local u26 = CFrame.new()
local Folder = Instance.new("Folder")
Folder.Name = "FreecamMarkers"
Folder.Parent = Workspace
local u31 = {}

local function getOrCreateMarker(a1) -- Line: 17; upvalues: u31 (val), Camera (val), Folder (val)
    local v1 = u31[a1]

    if v1 then
        return v1
    end

    v1 = Camera:Clone()
    v1.Name = "FreecamMarker_" .. a1.Name
    v1.Anchored = true
    v1.CanCollide = false
    v1.CastShadow = false
    v1.Parent = Folder
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Size = UDim2.new(0, 200, 0, 40)
    BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.Parent = v1
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.Text = a1.Name
    TextLabel.TextColor3 = Color3.fromRGB(0, 255, 76)
    TextLabel.TextSize = 30
    TextLabel.Font = Enum.Font.RobotoMono
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.Parent = BillboardGui
    u31[a1] = {part = v1}

    return u31[a1]
end

FreecamRemote.OnClientEvent:Connect(function(a1, a2)
    -- Line: 57
    -- upvalues: LocalPlayer (val), getOrCreateMarker (val), u26 (val), u31 (val)
    if a1 == LocalPlayer then
        return
    end

    if a2 then
        (getOrCreateMarker(a1)).part:PivotTo(a2 * u26)
        return
    end

    local v1 = u31[a1]

    if v1 then
        v1.part:Destroy()

        u31[a1] = nil
    end
end)

Players.PlayerRemoving:Connect(function(a1) -- Line: 49; upvalues: u31 (val)
    local v1 = u31[a1]

    if v1 then
        v1.part:Destroy()

        u31[a1] = nil
    end
end)
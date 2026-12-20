-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.VehicleSwitcher
-- Decompile time: 16.79 ms

local u0 = {Name = "VehicleSwitcher"}
local u6 = Color3.fromRGB(255, 200, 60)
local u11 = Color3.fromRGB(230, 230, 235)
local u16 = Color3.fromRGB(110, 110, 120)
local u21 = Color3.fromRGB(40, 40, 48)
local u22 = nil
local u23 = nil
local u24 = nil
local u25 = nil
local u26 = nil
local u27 = nil
local u28 = nil
local u29 = nil
local u30 = nil

local function getVehicles() -- Line: 20
    local v1 = {}

    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        table.insert(v1, v)
    end

    return v1
end

local function hullBoundingBox(a1) -- Line: 28
    local Position, v1, v2, v3
    local Hull = a1:FindFirstChild("Hull")

    if not Hull then
        return nil
    end

    local v4 = nil
    local v5 = nil

    for i, v in ipairs(Hull:GetDescendants()) do
        if v:IsA("BasePart") then
            Position = v.Position
            v1 = v.Size * 0.5
            v2 = Position - v1
            v3 = Position + v1

            if v4 then
                v4 = Vector3.new(math.min(v4.X, v2.X), math.min(v4.Y, v2.Y), (math.min(v4.Z, v2.Z)))
                v5 = Vector3.new(math.max(v5.X, v3.X), math.max(v5.Y, v3.Y), (math.max(v5.Z, v3.Z)))
            else
                v4 = v2
                v5 = v3
            end
        end
    end

    if not v4 then
        return nil
    end

    local v6 = (v4 + v5) * 0.5
    local v7 = v5 - v4
    v5 = a1:GetBoundingBox()

    return (CFrame.new(v6)) * (v5 - v5.Position), v7
end

local function frameModel(a1) -- Line: 51; upvalues: hullBoundingBox (val), u24 (ref), u25 (ref)
    local v1, v2 = hullBoundingBox(a1)

    if not v1 then
        local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
        v1 = BoundingBox
        v2 = BoundingBox_2
    end

    local v3 = v2.Magnitude * 0.5
    local v4 = v1.Position + v1.LookVector * -(v3 * 2.5)
        + Vector3.new(0, v3 * 0.25, 0)
    v3 = CFrame.lookAt(v4, v1.Position)
    u24.cameraPos = v4
    u24.cameraRot = Vector2.new(v3:ToEulerAnglesYXZ())
    local CurrentCamera = workspace.CurrentCamera or u25
    CurrentCamera.CFrame = v3
end

local function go(a1) -- Line: 64; upvalues: getVehicles (val), u22 (ref), u23 (ref), frameModel (val), u30 (ref)
    local v1 = getVehicles()

    if #v1 == 0 then
        return
    end

    u22 = (a1 - 1) % #v1 + 1
    local v2 = v1[u22]
    u23.Text = v2.Name:gsub("Chassis", ""):upper()

    frameModel(v2)

    if u30 then
        u30(v2)
    end
end

local function frm(a1, a2, a3) -- Line: 74
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = a2 or Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = a3 or 0
    Frame.BorderSizePixel = 0
    Frame.Parent = a1

    return Frame
end

function u0.new(a1, a2, a3, a4)
    -- Line: 83
    -- upvalues: u24 (ref), u25 (ref), u21 (val), u26 (ref), u29 (ref), u16 (val), u27 (ref), u23 (ref), u11 (val)
    -- upvalues: u28 (ref), u6 (val), u0 (val)
    u24 = a2
    u25 = a3
    local v1 = Instance.new("Frame")
    v1.BackgroundColor3 = u21 or Color3.new(0, 0, 0)
    v1.BackgroundTransparency = 0
    v1.BorderSizePixel = 0
    v1.Parent = a1
    v1.Size = UDim2.new(0, 1, 0, 40)
    v1.LayoutOrder = a4
    v1.AnchorPoint = Vector2.new(0, 0.5)
    v1.Position = UDim2.new(0, 0, 0.5, 0)
    local v2 = Color3.new()
    v1 = Instance.new("Frame")
    v1.BackgroundColor3 = v2 or Color3.new(0, 0, 0)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.Parent = a1
    v1.Size = UDim2.new(0, 270, 1, 0)
    v1.LayoutOrder = a4 + 1
    u26 = v1
    u29 = Instance.new("TextLabel")
    u29.BackgroundTransparency = 1
    u29.Text = "VEH"
    u29.TextSize = 9
    u29.TextColor3 = u16
    u29.Font = Enum.Font.GothamBold
    u29.TextXAlignment = Enum.TextXAlignment.Left
    u29.TextYAlignment = Enum.TextYAlignment.Center
    u29.Size = UDim2.new(0, 30, 0.38, 0)
    u29.Position = UDim2.new(0, 0, 0.06, 0)
    u29.Parent = v1
    u27 = Instance.new("TextButton")
    u27.BackgroundTransparency = 1
    u27.BorderSizePixel = 0
    u27.Size = UDim2.new(0, 24, 0, 34)
    u27.Position = UDim2.new(0, 0, 0.5, 0)
    u27.AnchorPoint = Vector2.new(0, 0.5)
    u27.Text = "<"
    u27.TextColor3 = u16
    u27.Font = Enum.Font.GothamBold
    u27.TextSize = 14
    u27.AutoButtonColor = false
    u27.Parent = v1
    u23 = Instance.new("TextLabel")
    u23.BackgroundTransparency = 1
    u23.Text = "-"
    u23.TextSize = 14
    u23.TextColor3 = u11
    u23.Font = Enum.Font.GothamBold
    u23.TextXAlignment = Enum.TextXAlignment.Center
    u23.TextYAlignment = Enum.TextYAlignment.Center
    u23.TextTruncate = Enum.TextTruncate.AtEnd
    u23.Size = UDim2.new(0, 200, 0, 34)
    u23.Position = UDim2.new(0, 32, 0.5, 0)
    u23.AnchorPoint = Vector2.new(0, 0.5)
    u23.Parent = v1
    u28 = Instance.new("TextButton")
    u28.BackgroundTransparency = 1
    u28.BorderSizePixel = 0
    u28.Size = UDim2.new(0, 24, 0, 34)
    u28.Position = UDim2.new(0, 240, 0.5, 0)
    u28.AnchorPoint = Vector2.new(0, 0.5)
    u28.Text = ">"
    u28.TextColor3 = u16
    u28.Font = Enum.Font.GothamBold
    u28.TextSize = 14
    u28.AutoButtonColor = false
    u28.Parent = v1

    local function hover(a1, a2) -- Line: 150; upvalues: u6 (upval), u16 (upval)
        a1.TextColor3 = a2 and u6 or u16
    end

    u27.MouseEnter:Connect(function() -- Line: 151; upvalues: u27 (upval), u6 (upval), u16 (upval)
        u27.TextColor3 = u6 or u16
    end)

    u27.MouseLeave:Connect(function() -- Line: 152; upvalues: u27 (upval), u16 (upval)
        u27.TextColor3 = u16
    end)

    u28.MouseEnter:Connect(function() -- Line: 153; upvalues: u28 (upval), u6 (upval), u16 (upval)
        u28.TextColor3 = u6 or u16
    end)

    u28.MouseLeave:Connect(function() -- Line: 154; upvalues: u28 (upval), u16 (upval)
        u28.TextColor3 = u16
    end)

    u27.MouseButton1Click:Connect(u0.Prev)
    u28.MouseButton1Click:Connect(u0.Next)

    return u0
end

function u0.SetSelectCallback(a1) -- Line: 162; upvalues: u30 (ref)
    u30 = a1
end

function u0.Next() -- Line: 166; upvalues: getVehicles (val), go (val), u22 (ref)
    if #getVehicles() == 0 then
        return
    end

    go((u22 or 0) + 1)
end

function u0.Prev() -- Line: 172; upvalues: getVehicles (val), go (val), u22 (ref)
    if #getVehicles() == 0 then
        return
    end

    go((u22 or 2) - 1)
end

function u0.SetVisible(a1) -- Line: 178; upvalues: u26 (ref), u22 (ref), u30 (ref), u23 (ref)
    if u26 then
        u26.Visible = a1
    end

    if not a1 then
        u22 = nil
        u30 = nil

        if u23 then
            u23.Text = "-"
        end
    end
end

return u0
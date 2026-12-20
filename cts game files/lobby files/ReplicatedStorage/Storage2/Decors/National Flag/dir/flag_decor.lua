-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["National Flag"].dir.flag_decor
-- Decompile time: 12.60 ms

local openMenu
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local u25 = Players.LocalPlayer:WaitForChild("PlayerGui")
local Parent = script.Parent
local FlagPicker = Parent:WaitForChild("FlagPicker")
FlagPicker.Enabled = false
FlagPicker.Parent = u25
local Frame = FlagPicker:WaitForChild("Frame")

Frame:WaitForChild("TextLabel")

local TextButton = Frame:WaitForChild("TextButton")
local ScrollingFrame = Frame:WaitForChild("ScrollingFrame")
local Extra = u25:WaitForChild("Extra")
local u60 = script:WaitForChild("Button"):Clone()
u60.Visible = false
local to = u60:FindFirstChild("to")

if to then
    to.Value = Parent:FindFirstAncestorOfClass("Model") or Parent
end

u60.Parent = Extra
local change = Parent:WaitForChild("change", 5)

local function linkTo(a1) -- Line: 34; upvalues: Parent (val)
    a1:SetAttribute("flagdecorui", true)

    local ObjectValue = Instance.new("ObjectValue")
    ObjectValue.Name = "node"
    ObjectValue.Value = Parent
    ObjectValue.Parent = a1
end

local v1 = u60

v1:SetAttribute("flagdecorui", true)

local ObjectValue = Instance.new("ObjectValue")
ObjectValue.Name = "node"
ObjectValue.Value = Parent
ObjectValue.Parent = v1
v1 = FlagPicker

v1:SetAttribute("flagdecorui", true)

local ObjectValue_2 = Instance.new("ObjectValue")
ObjectValue_2.Name = "node"
ObjectValue_2.Value = Parent
ObjectValue_2.Parent = v1

local function sweepOrphans(a1) -- Line: 44
    local node

    for k, v in pairs(a1:GetChildren()) do
        if v:GetAttribute("flagdecorui") then
            node = v:FindFirstChild("node")

            if not node or not node.Value or not node.Value:IsDescendantOf(workspace) then
                v:Destroy()
            end
        end
    end
end

local u102 = 0
local u103 = false

local function anyMenuOpen() -- Line: 59; upvalues: u25 (val)
    for k, v in pairs(u25:GetChildren()) do
        if v:GetAttribute("flagdecorui") and v:IsA("ScreenGui") and v.Enabled then
            return true
        end
    end

    return false
end

local function getRoot(a1) -- Line: 68
    local SurfaceGui = a1:FindFirstChild("SurfaceGui")
    return SurfaceGui and SurfaceGui:FindFirstChild("Flag")
end

local function applyFlag() -- Line: 73; upvalues: Parent (val)
    local SurfaceGui = Parent:FindFirstChild("SurfaceGui")
    local v1 = SurfaceGui and SurfaceGui:FindFirstChild("Flag")
    local Flags = v1 and v1:FindFirstChild("Flags")
    local Selected = v1 and v1:FindFirstChild("Selected")

    if Flags and Selected then
        v1 = Parent:GetAttribute("Flag")
        local v2 = v1 and Flags:FindFirstChild(v1)

        if v2 and v2:IsA("GuiObject") then
            Selected.Image = v2.Image
            Selected.Visible = true

            return
        end

        Selected.Image = ""
        Selected.Visible = false
    end
end

function openMenu()
    -- Line: 100
    -- upvalues: ScrollingFrame (val), Parent (val), openMenu (val), u103 (ref), FlagPicker (ref)
    local Frame, ImageButton, TextLabel, UICorner, v1, v2
    workspace:SetAttribute("flagboardshowing", true)

    for i, j in ScrollingFrame:GetChildren() do
        if j:IsA("GuiObject") then
            j:Destroy()
        end
    end

    local SurfaceGui = Parent:FindFirstChild("SurfaceGui")
    local u29 = SurfaceGui

    if u29 then
        u29 = SurfaceGui:FindFirstChild("Flag")
    end

    local Flags = u29 and u29:FindFirstChild("Flags")

    if not Flags then
        return
    end

    local Attribute = Parent:GetAttribute("Flag")

    for k, n in Flags:GetChildren() do
        if n:IsA("ImageLabel") or n:IsA("ImageButton") then
            Frame = Instance.new("Frame")
            Frame.Name = n.Name
            Frame.BackgroundTransparency = 1
            Frame.Parent = ScrollingFrame
            ImageButton = Instance.new("ImageButton")
            ImageButton.Size = UDim2.new(1, 0, 1, -16)
            ImageButton.Position = UDim2.fromOffset(0, 0)
            ImageButton.Image = n.Image
            ImageButton.ScaleType = Enum.ScaleType.Fit
            ImageButton.BackgroundColor3 = Color3.fromRGB(32, 35, 40)
            ImageButton.BorderSizePixel = 0
            ImageButton.AutoButtonColor = false
            ImageButton.Parent = Frame
            UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 2)
            UICorner.Parent = ImageButton
            v1 = n.Name == Attribute
            TextLabel = Instance.new("TextLabel")
            TextLabel.AnchorPoint = Vector2.new(0.5, 1)
            TextLabel.Position = UDim2.new(0.5, 0, 1, 0)
            TextLabel.Size = UDim2.new(1, 0, 0, 14)
            TextLabel.BackgroundTransparency = 1
            TextLabel.Font = v1 and Enum.Font.GothamBlack or Enum.Font.GothamBold
            TextLabel.Text = n.Name
            TextLabel.TextSize = if not v1 then 12 else 13
            v2 = v1 and Color3.fromRGB(255, 200, 60) or Color3.fromRGB(240, 240, 245)
            TextLabel.TextColor3 = v2
            TextLabel.TextStrokeTransparency = 0.6
            TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.Parent = Frame

            ImageButton.Activated:Connect(function()
                -- Line: 151
                -- upvalues: Parent (upval), n (val), u29 (val), openMenu (upval)
                Parent:SetAttribute("Flag", n.Name)
                game.ReplicatedStorage.updflag:FireServer(u29, n.Name)
                openMenu()
            end)
        end
    end

    u103 = true
    FlagPicker.Enabled = true
end

TextButton.Activated:Connect(function() -- Line: 91; upvalues: u103 (ref), FlagPicker (ref), anyMenuOpen (val)
    u103 = false

    if FlagPicker then
        FlagPicker.Enabled = false
    end

    workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
end)

u60.Activated:Connect(function()
    -- Line: 165
    -- upvalues: u103 (ref), FlagPicker (ref), anyMenuOpen (val), openMenu (val)
    game.ReplicatedStorage.closeall:Fire()

    if not u103 then
        openMenu()
        return
    end

    u103 = false

    if FlagPicker then
        FlagPicker.Enabled = false
    end

    workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
end)

local u122 = false

local function setHover(a1) -- Line: 177; upvalues: u122 (ref), anyMenuOpen (val)
    u122 = a1
    workspace:SetAttribute("flagboardshowing", a1 or anyMenuOpen())
end

u60.MouseEnter:Connect(function() -- Line: 183; upvalues: u122 (ref)
    u122 = true
    workspace:SetAttribute("flagboardshowing", true)
end)

u60.MouseLeave:Connect(function() -- Line: 186; upvalues: u122 (ref), anyMenuOpen (val)
    u122 = false
    workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
end)

local u143 = RunService.RenderStepped:Connect(function()
    -- Line: 190
    -- upvalues: Workspace (val), u102 (ref), sweepOrphans (val), Extra (val), u25 (val), Parent (val), change (val)
    -- upvalues: u60 (ref), u122 (ref), anyMenuOpen (val), CollectionService (val), u103 (ref), FlagPicker (ref)
    -- upvalues: Frame (val)
    local _workspace
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    if 1 < os.clock() - u102 then
        u102 = os.clock()
        sweepOrphans(Extra)
        sweepOrphans(u25)
    end

    local Position = CurrentCamera.CFrame.Position
    local v1 = (Position - Parent.Position).Magnitude <= 7
    local WorldPosition = change and change.WorldPosition or Parent.Position
    local v2, v3 = CurrentCamera:WorldToViewportPoint(WorldPosition)

    if not v1 or not v3 or not (0 < v2.Z) then
        u60.Visible = false

        if u122 then
            u122 = false
            workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
        end
    else
        u60.Position = UDim2.fromOffset(v2.X, v2.Y)
        u60.Visible = true
    end

    v3 = false

    for k, v in pairs(CollectionService:GetTagged("FlagNode")) do
        _workspace = workspace

        if v:IsDescendantOf(_workspace) and (Position - v.Position).Magnitude <= 7 then
            v3 = true
            break
        end
    end

    if not v3 and workspace:GetAttribute("flagboardshowing") then
        workspace:SetAttribute("flagboardshowing", false)
    end

    if u103 then
        if not v1 then
            u103 = false

            if FlagPicker then
                FlagPicker.Enabled = false
            end

            workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))

            return
        end

        local v4, v5 = CurrentCamera:WorldToViewportPoint(WorldPosition + CurrentCamera.CFrame.RightVector * 1)

        if v5 and 0 < v4.Z then
            Frame.Visible = true
            Frame.Position = UDim2.fromOffset(v4.X, v4.Y)

            return
        end

        Frame.Visible = false
    end
end)
Parent.Destroying:Connect(function()
    -- Line: 246
    -- upvalues: u103 (ref), FlagPicker (ref), anyMenuOpen (val), u122 (ref), u143 (ref), u60 (ref)
    u103 = false

    if FlagPicker then
        FlagPicker.Enabled = false
    end

    workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))

    if u122 then
        u122 = false
        workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
    end

    if u143 then
        u143:Disconnect()

        u143 = nil
    end

    if u60 then
        u60:Destroy()

        u60 = nil
    end

    if FlagPicker then
        FlagPicker:Destroy()

        FlagPicker = nil
    end
end)

Parent.AncestryChanged:Connect(function()
    -- Line: 266
    -- upvalues: Parent (val), u103 (ref), FlagPicker (ref), anyMenuOpen (val), u122 (ref), u143 (ref), u60 (ref)
    if not Parent:IsDescendantOf(workspace) then
        u103 = false

        if FlagPicker then
            FlagPicker.Enabled = false
        end

        workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))

        if u122 then
            u122 = false
            workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
        end

        if u143 then
            u143:Disconnect()

            u143 = nil
        end

        if u60 then
            u60:Destroy()

            u60 = nil
        end

        if FlagPicker then
            FlagPicker:Destroy()

            FlagPicker = nil
        end
    end
end)

;(Parent:GetAttributeChangedSignal("Flag")):Connect(applyFlag)
applyFlag()

game.ReplicatedStorage.closeall.Event:Connect(function()
    -- Line: 275
    -- upvalues: u103 (ref), FlagPicker (ref), anyMenuOpen (val)
    u103 = false

    if FlagPicker then
        FlagPicker.Enabled = false
    end

    workspace:SetAttribute("flagboardshowing", (anyMenuOpen()))
end)
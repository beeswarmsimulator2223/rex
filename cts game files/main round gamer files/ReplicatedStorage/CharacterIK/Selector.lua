-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Selector
-- Decompile time: 32.76 ms

local u0 = {}
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local P = Enum.KeyCode.P
local u16 = Color3.fromRGB(14, 15, 19)
local u21 = Color3.fromRGB(24, 26, 32)
local u26 = Color3.fromRGB(255, 255, 255)
local u31 = Color3.fromRGB(255, 196, 92)
local MontserratBold = Enum.Font.MontserratBold
local SourceSansSemibold = Enum.Font.SourceSansSemibold

local function make(a1, a2, a3) -- Line: 24
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function stroke(a1, a2, a3, a4) -- Line: 33
    local v1 = {
        Color = a2,
        Thickness = a3,
        Transparency = a4 or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    local v2 = Instance.new("UIStroke")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function portrait(a1, a2) -- Line: 38; types: a1: userdata, a2: userdata
    local v1 = a1:Clone()
    v1.Parent = a2
    local HumanoidRootPart = v1:FindFirstChild("HumanoidRootPart") or v1.PrimaryPart
    local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
    local LookVector = HumanoidRootPart and HumanoidRootPart.CFrame.LookVector
        or Vector3.new(0, 0, -1)
    local Position = HumanoidRootPart and HumanoidRootPart.Position or BoundingBox.Position
    local v2 = Vector3.new(Position.X, BoundingBox.Position.Y + BoundingBox_2.Y * 0.3, Position.Z)
    local v3 = Instance.new("Camera")

    for i, j in {FieldOfView = 28} do
        v3[i] = j
    end

    v3.Parent = a2
    v3.CFrame = CFrame.lookAt(v2 + LookVector * BoundingBox_2.Y * 0.85 + Vector3.new(0, BoundingBox_2.Y * 0.04, 0), v2)
    a2.CurrentCamera = v3
end

function u0.start(a1)
    -- Line: 51
    -- upvalues: Players (val), u0 (val), u16 (val), MontserratBold (val), u26 (val), u21 (val), u31 (val)
    -- upvalues: portrait (val), SourceSansSemibold (val), UserInputService (val), P (val)
    -- types: a1: userdata
    local LocalPlayer = Players.LocalPlayer
    local Net = require(a1:WaitForChild("Net"))
    local Roster = a1:WaitForChild("Roster", 15)

    if not Roster then
        return
    end

    local v1 = {
        Name = "CharacterSelect",
        ResetOnSpawn = false,
        DisplayOrder = 50,
        IgnoreGuiInset = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local v2 = Instance.new("ScreenGui")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = PlayerGui
    local u36 = {}

    local function on(a1, a2) -- Line: 63; upvalues: u36 (val)
        table.insert(u36, (a1:Connect(a2)))
    end

    v2.Destroying:Connect(function() -- Line: 66; upvalues: u36 (val), LocalPlayer (val), u0 (upval), a1 (val)
        for i, j in u36 do
            j:Disconnect()
        end

        if LocalPlayer.Parent then
            task.defer(u0.start, a1)
        end
    end)

    local v3 = {
        Name = "Open",
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "CHARACTERS",
        TextSize = 14,
        Visible = false,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 16, 1, -16),
        Size = UDim2.fromOffset(150, 36),
        BackgroundColor3 = u16,
        Font = MontserratBold,
        TextColor3 = u26,
    }
    local u66 = Instance.new("TextButton")

    for k, n in v3 do
        u66[k] = n
    end

    u66.Parent = v2
    local v4 = {
        Thickness = 1,
        Transparency = 0.65,
        Color = u26,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    local v5 = Instance.new("UIStroke")

    for m, i5 in v4 do
        v5[m] = i5
    end

    v5.Parent = u66
    v5 = {
        Name = "Panel",
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.62, 0.62),
        BackgroundColor3 = u16,
    }
    local u115 = Instance.new("Frame")

    for i6, i7 in v5 do
        u115[i6] = i7
    end

    u115.Parent = v2
    v5 = {MinSize = Vector2.new(360, 300), MaxSize = Vector2.new(980, 640)}
    v2 = Instance.new("UISizeConstraint")

    for i8, i9 in v5 do
        v2[i8] = i9
    end

    v2.Parent = u115
    local v6 = {
        Thickness = 1,
        Transparency = 0.75,
        Color = u26,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    v4 = Instance.new("UIStroke")

    for i10, i11 in v6 do
        v4[i10] = i11
    end

    v4.Parent = u115
    v5 = {
        BackgroundTransparency = 1,
        Text = "CHARACTERS",
        TextSize = 20,
        Position = UDim2.fromOffset(20, 14),
        Size = UDim2.new(1, -160, 0, 30),
        Font = MontserratBold,
        TextColor3 = u26,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local TextLabel = Instance.new("TextLabel")

    for i12, i13 in v5 do
        TextLabel[i12] = i13
    end

    TextLabel.Parent = u115
    v4 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "CLOSE  P",
        TextSize = 13,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -16, 0, 14),
        Size = UDim2.fromOffset(100, 30),
        BackgroundColor3 = u21,
        Font = MontserratBold,
        TextColor3 = u26,
    }
    v5 = Instance.new("TextButton")

    for i14, i15 in v4 do
        v5[i14] = i15
    end

    v5.Parent = u115
    local v7 = {
        Thickness = 1,
        Transparency = 0.7,
        Color = u26,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    v6 = Instance.new("UIStroke")

    for i16, i17 in v7 do
        v6[i16] = i17
    end

    v6.Parent = v5
    v6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Position = UDim2.fromOffset(20, 60),
        Size = UDim2.new(1, -40, 1, -80),
        ScrollBarImageColor3 = u26,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }
    local u272 = Instance.new("ScrollingFrame")

    for i18, i19 in v6 do
        u272[i18] = i19
    end

    u272.Parent = u115
    v6 = {
        CellSize = UDim2.fromOffset(150, 196),
        CellPadding = UDim2.fromOffset(12, 12),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local UIGridLayout = Instance.new("UIGridLayout")

    for i20, i21 in v6 do
        UIGridLayout[i20] = i21
    end

    UIGridLayout.Parent = u272
    local u310 = false

    local function seated() -- Line: 107; upvalues: LocalPlayer (val)
        local Character = LocalPlayer.Character
            and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local Sit = false

        if Character ~= nil then
            Sit = Character.Sit
        end

        return Sit
    end

    local function showOpen() -- Line: 111; upvalues: u66 (val), u310 (ref), LocalPlayer (val), u115 (val)
        local v1 = u310

        if v1 then
            local Character = LocalPlayer.Character
                and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            local Sit = false

            if Character ~= nil then
                Sit = Character.Sit
            end

            v1 = not Sit
        end

        u66.Visible = v1

        if not u66.Visible then
            u115.Visible = false
        end
    end

    local function watchSit(a1)
        -- Line: 117
        -- upvalues: showOpen (val), u36 (val), u66 (val), u310 (ref), LocalPlayer (val), u115 (val)
        local Humanoid = a1:WaitForChild("Humanoid", 10)

        if Humanoid and Humanoid:IsA("Humanoid") then
            table.insert(u36, ((Humanoid:GetPropertyChangedSignal("Sit")):Connect(showOpen)))
        end

        local v1 = u310

        if v1 then
            local Character = LocalPlayer.Character
                and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            local Sit = false

            if Character ~= nil then
                Sit = Character.Sit
            end

            v1 = not Sit
        end

        u66.Visible = v1

        if not u66.Visible then
            u115.Visible = false
        end
    end

    table.insert(u36, (LocalPlayer.CharacterAdded:Connect(watchSit)))

    if LocalPlayer.Character then
        task.spawn(watchSit, LocalPlayer.Character)
    end

    local u331 = {}

    local function current() -- Line: 130; upvalues: LocalPlayer (val), Roster (val)
        local Attribute = LocalPlayer:GetAttribute("IKCharacter")

        if typeof(Attribute) == "string" and Attribute ~= "" then
            return Attribute
        end

        return Roster:GetAttribute("Default")
    end

    local function outline()
        -- Line: 137
        -- upvalues: LocalPlayer (val), Roster (val), u331 (val), u31 (upval), u26 (upval)
        local Attribute = LocalPlayer:GetAttribute("IKCharacter")
        local v1 = if typeof(Attribute) ~= "string" then
            Roster:GetAttribute("Default")
        else
            if Attribute == "" then Roster:GetAttribute("Default") else Attribute
        local v2 = nil
        local v3 = nil

        for i, j in u331, v2, v3 do
            j.stroke.Color = not (i ~= v1) and u31 or u26
            j.stroke.Thickness = if i ~= v1 then 1 else 2
            j.stroke.Transparency = if i ~= v1 then 0.8 else 0
        end
    end

    local function build()
        -- Line: 145
        -- upvalues: u331 (val), Roster (val), u21 (upval), u272 (val), portrait (upval), SourceSansSemibold (upval)
        -- upvalues: u26 (upval), Net (val), LocalPlayer (val), u115 (val), u310 (ref), u66 (val), outline (val)
        local v1, v2, v3

        for i, j in u331 do
            j.frame:Destroy()
        end

        table.clear(u331)

        local v4 = {}

        for k, n in Roster:GetChildren() do
            if n:IsA("Model") then
                table.insert(v4, n)
            end
        end

        table.sort(
            v4,
            function(a1, a2) -- Line: 156
                local v1 = a1:GetAttribute("Order") or (1 / 0)
                local v2 = a2:GetAttribute("Order") or (1 / 0)

                if v1 ~= v2 then
                    return v1 < v2
                end

                return a1.Name < a2.Name
            end
        )

        local v5 = nil
        local v6 = nil

        for m, i5 in v4, v5, v6 do
            v2 = {
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                Name = i5.Name,
                LayoutOrder = m,
                BackgroundColor3 = u21,
            }
            local u81 = Instance.new("TextButton")

            for i6, i7 in v2 do
                u81[i6] = i7
            end

            u81.Parent = u272
            v3 = {
                BorderSizePixel = 0,
                LightDirection = Vector3.new(-0.4000000059604645, -1, -0.6000000238418579),
                Size = UDim2.fromOffset(150, 150),
                BackgroundColor3 = Color3.fromRGB(32, 35, 43),
                Ambient = Color3.fromRGB(150, 150, 160),
                LightColor = Color3.fromRGB(255, 250, 240),
            }
            v2 = Instance.new("ViewportFrame")

            for i8, i9 in v3 do
                v2[i8] = i9
            end

            v2.Parent = u81
            pcall(portrait, i5, v2)

            v3 = {
                BackgroundTransparency = 1,
                TextSize = 16,
                Position = UDim2.fromOffset(0, 150),
                Size = UDim2.new(1, 0, 0, 46),
                Font = SourceSansSemibold,
                Text = string.upper(i5:GetAttribute("DisplayName") or i5.Name),
                TextColor3 = u26,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            v2 = Instance.new("TextLabel")

            for i10, i11 in v3 do
                v2[i10] = i11
            end

            v2.Parent = u81
            v1 = {
                Thickness = 1,
                Transparency = 0.8,
                Color = u26,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }
            v3 = Instance.new("UIStroke")

            for i12, i13 in v1 do
                v3[i12] = i13
            end

            v3.Parent = u81
            u81.MouseEnter:Connect(function() -- Line: 178; upvalues: u81 (val)
                u81.BackgroundColor3 = Color3.fromRGB(34, 37, 45)
            end)

            u81.MouseLeave:Connect(function() -- Line: 181; upvalues: u81 (val), u21 (upval)
                u81.BackgroundColor3 = u21
            end)

            u81.Activated:Connect(function()
                -- Line: 184
                -- upvalues: Net (upval), i5 (val), LocalPlayer (upval), Roster (upval), u115 (upval)
                local IKChoose = Net.get("IKChoose")

                if IKChoose then
                    local Name = i5.Name
                    local Attribute = LocalPlayer:GetAttribute("IKCharacter")

                    if Name
                        ~= (if typeof(Attribute) ~= "string" then
                            Roster:GetAttribute("Default")
                        else
                            if Attribute == "" then Roster:GetAttribute("Default") else Attribute) then
                        IKChoose:FireServer(i5.Name)
                    end
                end

                u115.Visible = false
            end)

            u331[i5.Name] = {frame = u81, stroke = v3}
        end

        u310 = #v4 >= 2
        v5 = u310

        if v5 then
            local Character = LocalPlayer.Character
                and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            local Sit = false

            if Character ~= nil then
                Sit = Character.Sit
            end

            v5 = not Sit
        end

        u66.Visible = v5

        if not u66.Visible then
            u115.Visible = false
        end

        outline()
    end

    u66.Activated:Connect(function() -- Line: 198; upvalues: u66 (val), u115 (val)
        if u66.Visible then
            u115.Visible = not u115.Visible
        end
    end)

    v5.Activated:Connect(function() -- Line: 204; upvalues: u115 (val)
        u115.Visible = false
    end)

    table.insert(
        u36,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 207; upvalues: P (upval), u66 (val), u115 (val)
            if not a2 and a1.KeyCode == P and u66.Visible then
                u115.Visible = not u115.Visible
            end
        end))
    )

    local u368 = false

    local function rebuildSoon() -- Line: 213; upvalues: u368 (ref), build (val)
        if u368 then
            return
        end

        u368 = true
        task.delay(
            0.2,
            function() -- Line: 218; upvalues: u368 (upval), build (upval)
                u368 = false
                build()
            end
        )
    end

    table.insert(u36, (Roster.ChildAdded:Connect(rebuildSoon)))
    table.insert(u36, (Roster.ChildRemoved:Connect(rebuildSoon)))
    table.insert(u36, ((LocalPlayer:GetAttributeChangedSignal("IKCharacter")):Connect(outline)))
    table.insert(u36, ((Roster:GetAttributeChangedSignal("Default")):Connect(outline)))
    build()
end

return u0
-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.QMessage
-- Decompile time: 11.87 ms

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Message5 = ReplicatedStorage:WaitForChild("Message5")
local ToastNotifications = require(ReplicatedStorage:WaitForChild("ToastNotifications"))
local LocalPlayer = Players.LocalPlayer
local u40 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u45 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Italic)
local u49 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local u54 = Color3.fromRGB(15, 15, 15)
local u59 = Color3.fromRGB(200, 200, 200)

local function new(a1, a2, a3) -- Line: 26
    local v1 = Instance.new(a1)

    for k, v in pairs(a2) do
        v1[k] = v
    end

    v1.Parent = a3

    return v1
end

local function theme() -- Line: 35; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(189, 203, 255)
end

local u62 = nil

local function getHolder() -- Line: 42; upvalues: u62 (ref), LocalPlayer (val)
    if u62 and u62.Parent and u62.Parent.Parent then
        return u62
    end

    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local v1 = Instance.new("ScreenGui")

    for k, v in pairs({Name = "Announcements", DisplayOrder = 2147483646, IgnoreGuiInset = true, ResetOnSpawn = false}) do
        v1[k] = v
    end

    v1.Parent = PlayerGui
    local u35 = Instance.new("UIScale")

    for k2, i in pairs({}) do
        u35[k2] = i
    end

    u35.Parent = v1

    local function fit() -- Line: 56; upvalues: u35 (val)
        local CurrentCamera = workspace.CurrentCamera
        local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
            or Vector2.new(1920, 1080)
        u35.Scale = math.min(math.clamp(ViewportSize.Y / 1080, 0.6, 1.6), ViewportSize.X * 0.9 / 1160)
    end

    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
    u35.Scale = math.min(math.clamp(ViewportSize.Y / 1080, 0.6, 1.6), ViewportSize.X * 0.9 / 1160)

    if workspace.CurrentCamera then
        (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)
    end

    local v2 = {
        Name = "Cards",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -96),
        Size = UDim2.fromOffset(1160, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v3 = Instance.new("Frame")

    for k3, j in pairs(v2) do
        v3[k3] = j
    end

    v3.Parent = v1
    u62 = v3
    u35.Parent = u62
    v3 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
    }
    v2 = u62
    local v4 = Instance.new("UIListLayout")

    for k4, k5 in pairs(v3) do
        v4[k4] = k5
    end

    v4.Parent = v2

    return u62
end

local u64 = 0

local function card(a1, a2)
    -- Line: 94
    -- upvalues: getHolder (val), ReplicatedStorage (val), u64 (ref), u49 (val), TextService (val), u54 (val), u40 (val)
    -- upvalues: u59 (val), u45 (val), TweenService (val), SoundService (val)
    local v1 = getHolder()
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(189, 203, 255)
    u64 = u64 + 1
    local u22 = 20

    pcall(function() -- Line: 105; upvalues: a1 (val), u49 (upval), u22 (ref), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = a1
        GetTextBoundsParams.Font = u49
        GetTextBoundsParams.Size = 17
        GetTextBoundsParams.Width = 890
        u22 = math.ceil((TextService:GetTextBoundsAsync(GetTextBoundsParams)).Y)
    end)

    local v2 = math.max(64, u22 + 28)
    local v3 = {
        Name = "Message",
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
        GroupTransparency = 1,
        LayoutOrder = u64,
        BackgroundColor3 = u54,
        Size = UDim2.fromOffset(1160, v2),
    }
    local u42 = Instance.new("CanvasGroup")

    for k, v in pairs(v3) do
        u42[k] = v
    end

    u42.Parent = v1
    local v4 = {
        Name = "Wash",
        BorderSizePixel = 0,
        BackgroundColor3 = Value,
        Size = UDim2.fromScale(1, 1),
    }
    v3 = Instance.new("Frame")

    for k2, i in pairs(v4) do
        v3[k2] = i
    end

    v3.Parent = u42
    v4 = {}
    local new = NumberSequence.new
    local v5 = {
        NumberSequenceKeypoint.new(0, 0.72),
        NumberSequenceKeypoint.new(0.6, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    }
    v4.Transparency = new(v5)
    local UIGradient = Instance.new("UIGradient")

    for k3, j in pairs(v4) do
        UIGradient[k3] = j
    end

    UIGradient.Parent = v3
    v4 = {
        Name = "Edge",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6),
    }
    v3 = Instance.new("Frame")

    for k4, k5 in pairs(v4) do
        v3[k4] = k5
    end

    v3.Parent = u42
    local v6 = {
        Thickness = 3,
        Color = Color3.new(1, 1, 1),
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    v4 = Instance.new("UIStroke")

    for k6, n in pairs(v6) do
        v4[k6] = n
    end

    v4.Parent = v3
    v6 = {Rotation = -13}
    local new_2 = ColorSequence.new
    local v7 = {
        ColorSequenceKeypoint.new(0, Value),
        ColorSequenceKeypoint.new(0.3, Value),
        ColorSequenceKeypoint.new(0.7, u54),
        (ColorSequenceKeypoint.new(1, u54)),
    }
    v6.Color = new_2(v7)
    v3 = Instance.new("UIGradient")

    for k7, m in pairs(v6) do
        v3[k7] = m
    end

    v3.Parent = v4
    v6 = {
        Name = "Text",
        BackgroundTransparency = 1,
        TextSize = 17,
        TextWrapped = true,
        ZIndex = 2,
        Position = UDim2.fromOffset(14, 0),
        Size = UDim2.fromOffset(890, v2),
        FontFace = u49,
        TextColor3 = Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Text = a1,
    }
    v4 = Instance.new("TextLabel")

    for k8, i5 in pairs(v6) do
        v4[k8] = i5
    end

    v4.Parent = u42

    if a2.system == true then
        v6 = nil
    else
        v5 = {
            Name = "Face",
            BorderSizePixel = 0,
            ZIndex = 2,
            BackgroundColor3 = Color3.fromRGB(42, 42, 42),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -12, 0.5, 0),
            Size = UDim2.fromOffset(40, 40),
        }
        v7 = tonumber(a2.id)
            and ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format((tonumber(a2.id)))
            or ""
        v5.Image = v7
        v6 = Instance.new("ImageLabel")

        for k9, i6 in pairs(v5) do
            v6[k9] = i6
        end

        v6.Parent = u42

        if not v6 then
            v6 = nil
        end
    end

    v5 = {Name = "Display", BackgroundTransparency = 1, TextSize = 14, ZIndex = 2}
    v7 = v2 and Vector2.new(1, 0.5) or Vector2.new(1, 1)
    v5.AnchorPoint = v7
    v7 = v2 and UDim2.new(1, -14, 0.5, 0) or UDim2.new(1, -62, 0.5, 1)
    v5.Position = v7
    v5.Size = UDim2.fromOffset(if not v2 then 178 else 228, 17)
    v5.FontFace = u40
    v5.TextColor3 = Color3.new(1, 1, 1)
    v5.TextXAlignment = Enum.TextXAlignment.Right
    v5.TextTruncate = Enum.TextTruncate.AtEnd
    v5.Text = string.upper((tostring(a2.display or a2.name or "")))
    local TextLabel = Instance.new("TextLabel")

    for k10, i7 in pairs(v5) do
        TextLabel[k10] = i7
    end

    TextLabel.Parent = u42
    v5 = if a2.role ~= "DEV" then if a2.role ~= "MOD" then nil else "MOD" else "DEV"

    if v5 then
        local u402 = 178
        pcall(function() -- Line: 213; upvalues: a2 (val), u40 (upval), u402 (ref), TextService (upval)
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
            GetTextBoundsParams.Text = string.upper((tostring(a2.display or a2.name or "")))
            GetTextBoundsParams.Font = u40
            GetTextBoundsParams.Size = 14
            GetTextBoundsParams.Width = 178
            u402 = math.min(math.ceil((TextService:GetTextBoundsAsync(GetTextBoundsParams)).X), 178)
        end)

        local v8 = {
            Name = "Role",
            BorderSizePixel = 0,
            ZIndex = 2,
            BackgroundColor3 = not (v5 ~= "DEV") and Value or u59,
            AnchorPoint = Vector2.new(1, 1),
        }
        v8.Position = UDim2.new(1, -62 - u402 - 6, 0.5, 0)
        v8.Size = UDim2.fromOffset(0, 15)
        v8.AutomaticSize = Enum.AutomaticSize.X
        local v9 = Instance.new("Frame")

        for k11, i8 in pairs(v8) do
            v9[k11] = i8
        end

        v9.Parent = u42
        v8 = {PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}
        local UIPadding = Instance.new("UIPadding")

        for k12, i9 in pairs(v8) do
            UIPadding[k12] = i9
        end

        UIPadding.Parent = v9
        v8 = {
            BackgroundTransparency = 1,
            TextSize = 10,
            ZIndex = 3,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            FontFace = u40,
            TextColor3 = Color3.fromRGB(10, 10, 10),
            Text = v5,
        }
        local TextLabel_2 = Instance.new("TextLabel")

        for k13, i10 in pairs(v8) do
            TextLabel_2[k13] = i10
        end

        TextLabel_2.Parent = v9
    end

    if not v2 then
        v7 = {
            Name = "User",
            BackgroundTransparency = 1,
            TextSize = 11,
            ZIndex = 2,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -62, 0.5, 2),
            Size = UDim2.fromOffset(178, 14),
            FontFace = u45,
            TextColor3 = u59,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = "@" .. tostring(a2.name or ""),
        }
        v5 = Instance.new("TextLabel")

        for k14, i11 in pairs(v7) do
            v5[k14] = i11
        end

        v5.Parent = u42
    end

    v2 = {}

    for i2, i12 in ipairs(v1:GetChildren()) do
        if i12:IsA("CanvasGroup") and i12:GetAttribute("closing") ~= true then
            table.insert(v2, i12)
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 271
            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    local function close(a1) -- Line: 275; upvalues: TweenService (upval)
        if a1.Parent and not a1:GetAttribute("closing") then
            a1:SetAttribute("closing", true)

            local v1 = TweenService:Create(
                a1,
                TweenInfo.new(0.4, Enum.EasingStyle.Quad),
                {GroupTransparency = 1}
            )
            v1.Completed:Connect(function() -- Line: 281; upvalues: a1 (val)
                a1:Destroy()
            end)

            v1:Play()
        end
    end

    v7 = #v2 - 3

    for i13 = 1, v7 do
        close(v2[i13])
    end

    v2 = ReplicatedStorage:FindFirstChild("ToastSound")

    if v2 and v2:IsA("Sound") then
        v1 = v2:Clone()
        v1.SoundGroup = SoundService:FindFirstChild("Unaffected") or nil
        v1.Parent = u42

        v1:Play()
    end

    TweenService:Create(
        u42,
        TweenInfo.new(0.25, Enum.EasingStyle.Quad),
        {GroupTransparency = 0}
    ):Play()

    task.delay(
        math.clamp(#a1 * 0.06 + 8, 8, 20),
        function() -- Line: 302; upvalues: close (val), u42 (val)
            close(u42)
        end
    )

    return v6
end

Message5.OnClientEvent:Connect(function(a1, a2, a3, a4) -- Line: 309; upvalues: card (val), ToastNotifications (val)
    if not a2 then
        warn("QMESSAGE:", "ARG #2 NIL")
        return
    end

    local success, err = pcall(function()
        -- Line: 315
        -- upvalues: a4 (val), a2 (val), card (upval), ToastNotifications (upval), a1 (val), a3 (val)
        if type(a4) == "table" and type(a2) == "string" then
            card(a2, a4)
            return
        end

        ToastNotifications.CreateToast(math.floor((tick()) * 1000), a1 or "Server Message", a2, a3 or "rbxassetid://3944670656", Color3.fromRGB(255, 149, 0), 20, true)
    end)

    if not success then
        warn("QMESSAGE:", err)
    end
end)
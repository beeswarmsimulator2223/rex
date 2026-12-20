-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.CameraUI
-- Decompile time: 18.71 ms

local v1
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u24 = (function(a1, a2) -- Line: 10; types: a1: userdata, a2: string
    local v1 = a1:FindFirstChildOfClass(a2)

    while true do
        if not v1 then
            v1 = v2.ChildAdded:Wait()
            continue
        end

        if v1.ClassName == a2 then
            break
        end

        v1 = v2.ChildAdded:Wait()
    end

    return v1
end)(LocalPlayer, "PlayerGui")
local u31 = UDim2.new(0, 326, 0, 58)
local u38 = UDim2.new(0, 80, 0, 58)
local u43 = Color3.fromRGB(32, 32, 32)
local u48 = Color3.fromRGB(200, 200, 200)

local function create(a1) -- Line: 27; types: a1: string
    return function(a1_2) -- Line: 28; upvalues: a1 (val)
        local v1 = Instance.new(a1)
        local Parent = a1_2.Parent
        a1_2.Parent = nil

        for k, v in pairs(a1_2) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end
end

local u50 = false
local u51 = nil
local u52 = nil
local u53 = nil
local u54 = nil
local u55 = nil

local function initializeUI()
    -- Line: 53
    -- upvalues: u50 (ref), u51 (ref), u38 (val), u43 (val), u48 (val), u24 (val), u52 (ref), u53 (ref), u54 (ref)
    -- upvalues: u55 (ref)
    assert(not u50)

    local u4 = "ScreenGui"
    local v1 = {
        Name = "RbxCameraUI",
        AutoLocalize = false,
        Enabled = true,
        DisplayOrder = -1,
        IgnoreGuiInset = false,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local u14 = "ImageLabel"
    local v2 = {
        Name = "Toast",
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, 0, 0, 8),
        Size = u38,
        Image = "rbxasset://textures/ui/Camera/CameraToast9Slice.png",
        ImageColor3 = u43,
        ImageRectSize = Vector2.new(6, 6),
        ImageTransparency = 1,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(3, 3, 3, 3),
        ClipsDescendants = true,
    }
    local u47 = "Frame"
    local v3 = {
        Name = "IconBuffer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 80, 1, 0),
    }
    local u65 = "ImageLabel"
    local v4 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        ZIndex = 2,
        Image = "rbxasset://textures/ui/Camera/CameraToastIcon.png",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 48, 0, 48),
        ImageColor3 = u48,
    }
    v3[1] = (function(a1) -- Line: 28; upvalues: u65 (val)
        local v1 = Instance.new(u65)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v4)
    local v5 = (function(a1) -- Line: 28; upvalues: u47 (val)
        local v1 = Instance.new(u47)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v3)
    local u87 = "Frame"
    local v6 = {
        Name = "TextBuffer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 80, 0, 0),
        Size = UDim2.new(1, -80, 1, 0),
        ClipsDescendants = true,
    }
    local u106 = "TextLabel"
    local v7 = {
        Name = "Upper",
        BackgroundTransparency = 1,
        Text = "Camera control enabled",
        TextTransparency = 1,
        TextSize = 19,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 0, 19),
        Font = Enum.Font.GothamSemibold,
        TextColor3 = u48,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v4 = (function(a1) -- Line: 28; upvalues: u106 (val)
        local v1 = Instance.new(u106)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v7)
    local u130 = "TextLabel"
    local v8 = {
        Name = "Lower",
        BackgroundTransparency = 1,
        Text = "Right mouse button to toggle",
        TextTransparency = 1,
        TextSize = 15,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.new(0, 0, 0.5, 3),
        Size = UDim2.new(1, 0, 0, 15),
        Font = Enum.Font.Gotham,
        TextColor3 = u48,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v6[1] = v4
    v6[2] = (function(a1) -- Line: 28; upvalues: u130 (val)
        local v1 = Instance.new(u130)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v8)
    v2[1] = v5
    v2[2] = (function(a1) -- Line: 28; upvalues: u87 (val)
        local v1 = Instance.new(u87)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v6)
    v1[1] = ((function(a1) -- Line: 28; upvalues: u14 (val)
        local v1 = Instance.new(u14)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v2))
    v1.Parent = u24
    u51 = (function(a1) -- Line: 28; upvalues: u4 (val)
        local v1 = Instance.new(u4)
        local Parent = a1.Parent
        a1.Parent = nil

        for k, v in pairs(a1) do
            if type(k) ~= "string" then
                v.Parent = v1
            else
                v1[k] = v
            end
        end

        v1.Parent = Parent

        return v1
    end)(v1)
    u52 = u51.Toast
    u53 = u52.IconBuffer.Icon
    u54 = u52.TextBuffer.Upper
    u55 = u52.TextBuffer.Lower
    u50 = true
end

local u57 = {}

function u57.setCameraModeToastEnabled(a1)
    -- Line: 156
    -- upvalues: u50 (ref), initializeUI (val), u52 (ref), u57 (val)
    -- types: a1: boolean
    if not a1 and not u50 then
        return
    end

    if not u50 then
        initializeUI()
    end

    u52.Visible = a1

    if not a1 then
        u57.setCameraModeToastOpen(false)
    end
end

local u63 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function u57.setCameraModeToastOpen(a1)
    -- Line: 173
    -- upvalues: u50 (ref), TweenService (val), u52 (ref), u63 (val), u31 (val), u38 (val), u53 (ref), u54 (ref)
    -- upvalues: u55 (ref)
    -- types: a1: boolean
    assert(u50)

    local v1 = u52
    local v2 = {Size = a1 and u31 or u38}
    v2.ImageTransparency = if not a1 then 1 else 0.4

    TweenService:Create(v1, u63, v2):Play()

    v1 = u53
    TweenService:Create(
        v1,
        u63,
        {ImageTransparency = if not a1 then 1 else 0}
    ):Play()

    v1 = u54
    TweenService:Create(
        v1,
        u63,
        {TextTransparency = if not a1 then 1 else 0}
    ):Play()

    v1 = u55
    TweenService:Create(
        v1,
        u63,
        {TextTransparency = if not a1 then 1 else 0}
    ):Play()
end

return u57
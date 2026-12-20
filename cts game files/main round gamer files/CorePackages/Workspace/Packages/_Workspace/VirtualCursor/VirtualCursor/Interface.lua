-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.Interface
-- Decompile time: 18.63 ms

local VirtualCursor = script:FindFirstAncestor("VirtualCursor")
local Parent = VirtualCursor.Parent
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local VRService = game:GetService("VRService")
local RobloxGui = CoreGui.RobloxGui
local Properties = require(VirtualCursor.Properties)
local u25 = {}
local u26 = {
    Default = "rbxasset://textures/ui/VirtualCursor/cursorDefault.png",
    Hover = "rbxasset://textures/ui/VirtualCursor/cursorHover.png",
    Pressed = "rbxasset://textures/ui/VirtualCursor/cursorPressed.png",
    Arrow = "rbxasset://textures/ui/VirtualCursor/cursorArrow.png",
}
local u27 = nil
local u28 = nil
local u29 = nil
local u30 = nil
local u31 = nil
local u32 = nil
local u33 = nil
local u34 = {Default = 2, Activated = 1.7}

local function getCursorSize(a1) -- Line: 43; upvalues: u34 (val), Properties (val)
    local v1 = u34[a1] * Properties.CursorRadius
    return UDim2.fromOffset(v1, v1)
end

local function setCursorHighlight(a1) -- Line: 48; upvalues: u28 (ref)
    if a1 then
        u28.Image = "rbxasset://textures/ui/VirtualCursor/cursorHover.png"
        return
    end

    u28.Image = "rbxasset://textures/ui/VirtualCursor/cursorDefault.png"
end

local function setCursorPosition(a1) -- Line: 56; upvalues: u28 (ref)
    u28.Position = UDim2.fromOffset(a1.x, a1.y)
end

local function getOrCreateVirtualCursorContainer()
    -- Line: 60
    -- upvalues: u27 (ref), u28 (ref), u34 (val), Properties (val), CoreGui (val), u29 (ref), TweenService (val)
    -- upvalues: u30 (ref)
    if u27 == nil then
        u27 = Instance.new("ScreenGui")
        u27.Enabled = false
        u27.IgnoreGuiInset = true
        u27.DisplayOrder = (1 / 0)
        u27.OnTopOfCoreBlur = true
        u27.Name = "VirtualCursorGui"
        u28 = Instance.new("ImageLabel")
        u28.Active = false
        u28.AnchorPoint = Vector2.new(0.5, 0.5)
        local v1 = u28
        local v2 = u34.Default * Properties.CursorRadius
        v1.Size = UDim2.fromOffset(v2, v2)
        u28.Image = "rbxasset://textures/ui/VirtualCursor/cursorDefault.png"
        u28.Visible = false
        u28.BackgroundTransparency = 1
        u28.Transparency = 1
        u28.Parent = u27
        u27.Parent = CoreGui
        v1 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
        local v3 = u28
        local v4 = {}
        local v5 = u34.Activated * Properties.CursorRadius
        v4.Size = UDim2.fromOffset(v5, v5)
        u29 = TweenService:Create(v3, v1, v4)
        v3 = u28
        v4 = {}
        v5 = u34.Default * Properties.CursorRadius
        v4.Size = UDim2.fromOffset(v5, v5)
        u30 = TweenService:Create(v3, v1, v4)
    end

    return u27
end

local function tweenCursorOpacity(a1)
    -- Line: 91
    -- upvalues: u33 (ref), u32 (ref), TweenService (val), u28 (ref), getOrCreateVirtualCursorContainer (val)
    if u33 then
        u33:Disconnect()

        u33 = nil
    end

    local v1 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
    u32 = TweenService:Create(
        u28,
        v1,
        {ImageTransparency = if not a1 then 1 else 0}
    )
    u33 = u32.Completed:Connect(function()
        -- Line: 100
        -- upvalues: u28 (upval), a1 (val), getOrCreateVirtualCursorContainer (upval)
        u28.Visible = a1
        getOrCreateVirtualCursorContainer().Enabled = a1
    end)

    u32:Play()
end

local function tweenCursorPosition(a1) -- Line: 108; upvalues: u31 (ref), TweenService (val), u28 (ref)
    local v1 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
    u31 = TweenService:Create(
        u28,
        v1,
        {Position = UDim2.fromOffset(a1.x, a1.y)}
    )

    u31:Play()
end

function u25.GetCursorSize(a1, a2) -- Line: 115; upvalues: getCursorSize (val)
    return getCursorSize(a2)
end

function u25.PlayCursorTweenActivate(a1) -- Line: 119; upvalues: u29 (ref)
    u29:Play()
end

function u25.PlayCursorTweenDefault(a1) -- Line: 123; upvalues: u30 (ref)
    u30:Play()
end

function u25.SetCursorHighlight(a1, a2) -- Line: 127; upvalues: u28 (ref), u26 (val)
    if a2 then
        u28.Image = u26.Hover
        return
    end

    u28.Image = u26.Default
end

function u25.SetCursorPosition(a1, a2) -- Line: 131; upvalues: u28 (ref)
    u28.Position = UDim2.fromOffset(a2.x, a2.y)
end

function u25.TweenCursorPosition(a1, a2) -- Line: 135; upvalues: tweenCursorPosition (val)
    tweenCursorPosition(a2)
end

function u25.TweenCursorOpacity(a1, a2) -- Line: 139; upvalues: tweenCursorOpacity (val)
    tweenCursorOpacity(a2)
end

function u25.SetArrow(a1, a2, a3) -- Line: 143; upvalues: u28 (ref)
    if a2 ~= -1 then
        if a3 == 0 then
            u28.Rotation = 270
        end
    elseif a3 == 0 then
        u28.Rotation = 90
    elseif a3 == 0 then
        u28.Rotation = 270
    end

    if a2 ~= 0 then
        if a2 == 0 then
            u28.Rotation = 180
        end
    elseif a3 == 1 then
        u28.Rotation = 0
    elseif a2 == 0 then
        u28.Rotation = 180
    end

    u28.Image = "rbxasset://textures/ui/VirtualCursor/cursorArrow.png"
end

function u25.EnableUI(a1, a2)
    -- Line: 159
    -- upvalues: VRService (val), getOrCreateVirtualCursorContainer (val), u28 (ref), u34 (val), Properties (val)
    -- upvalues: u25 (val)
    local v1 = not VRService.VREnabled
    getOrCreateVirtualCursorContainer().Enabled = v1
    local v2 = u28
    local v3 = u34.Default * Properties.CursorRadius
    v2.Size = UDim2.fromOffset(v3, v3)
    u28.Position = UDim2.fromOffset(a2.x, a2.y)
    u28.Visible = v1

    u25:TweenCursorOpacity(true)
end

function u25.DisableUI(a1) -- Line: 170; upvalues: u28 (ref), u26 (val), u25 (val)
    u28.Image = u26.Default
    u25:TweenCursorOpacity(false)
end

return u25
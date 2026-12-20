-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Controllers.CursorController
-- Decompile time: 10.52 ms

local VirtualCursorModular = script:FindFirstAncestor("VirtualCursorModular")
local Parent = VirtualCursorModular.Parent
local TweenService = game:GetService("TweenService")
local VRService = game:GetService("VRService")
local CoreGui = game:GetService("CoreGui")
local Properties = require(VirtualCursorModular.Properties)
local u24 = {}
u24.__index = u24
local u26 = {Default = 2, Hover = 2, Pressed = 1.7, Arrow = 2}

function u24.new() -- Line: 43; upvalues: Properties (val), CoreGui (val), TweenService (val), u24 (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Enabled = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = (1 / 0)
    ScreenGui.OnTopOfCoreBlur = true
    ScreenGui.Name = "CursorContainer"
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Active = false
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Size = UDim2.fromOffset(2 * Properties.CursorRadius, 2 * Properties.CursorRadius)
    ImageLabel.Image = "rbxasset://textures/ui/VirtualCursor/cursorDefault.png"
    ImageLabel.Visible = false
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Parent = ScreenGui
    ScreenGui.Parent = CoreGui
    local v1 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)

    return (setmetatable(
        {
            _enabled = false,
            _cursor = ImageLabel,
            _cursorContainer = ScreenGui,
            _activeSelectionTweenIn = TweenService:Create(
                ImageLabel,
                v1,
                {
                    Size = UDim2.fromOffset(1.7 * Properties.CursorRadius, 1.7 * Properties.CursorRadius),
                }
            ),
            _activeSelectionTweenOut = TweenService:Create(
                ImageLabel,
                v1,
                {
                    Size = UDim2.fromOffset(2 * Properties.CursorRadius, 2 * Properties.CursorRadius),
                }
            ),
        },
        u24
    ))
end

function u24:Destroy() -- Line: 92
    self._cursorContainer:Destroy()
    self._activeSelectionTweenIn:Destroy()
    self._activeSelectionTweenOut:Destroy()

    if self._activePreviewPositionTween then
        self._activePreviewPositionTween:Destroy()
    end

    local _activeOpacityTweenCompletedConnection = self._activeOpacityTweenCompletedConnection

    if _activeOpacityTweenCompletedConnection then
        _activeOpacityTweenCompletedConnection:Disconnect()

        self._activeOpacityTweenCompletedConnection = nil
    end
end

function u24:SetCursorSize(a2) -- Line: 109; upvalues: u26 (val), Properties (val); types: self: table, a2: string
    local v1 = u26[a2] * Properties.CursorRadius
    self._cursor.Size = UDim2.fromOffset(v1, v1)
end

function u24.PlayTweenActivate(a1) -- Line: 114
    a1._activeSelectionTweenIn:Play()
end

function u24.PlayTweenDefault(a1) -- Line: 118
    a1._activeSelectionTweenOut:Play()
end

function u24:SetHighlight(a2) -- Line: 122; types: self: table, a2: boolean
    if a2 then
        self._cursor.Image = "rbxasset://textures/ui/VirtualCursor/cursorHover.png"
        return
    end

    self._cursor.Image = "rbxasset://textures/ui/VirtualCursor/cursorDefault.png"
end

function u24:SetPosition(a2) -- Line: 130; types: self: table, a2: userdata
    self._cursor.Position = UDim2.fromOffset(a2.X, a2.Y)
end

function u24.GetCursorScreenGuiOffset(a1) -- Line: 134
    return a1._cursorContainer.AbsolutePosition
end

function u24.TweenPosition(a1, a2) -- Line: 138; upvalues: TweenService (val); types: a1: table, a2: userdata
    a1._activePreviewPositionTween = TweenService:Create(
        a1._cursor,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {Position = UDim2.fromOffset(a2.X, a2.Y)}
    )
    a1._activePreviewPositionTween:Play()
end

function u24:TweenOpacity(a2) -- Line: 145; upvalues: TweenService (val); types: self: table, a2: boolean
    local _activeOpacityTweenCompletedConnection = self._activeOpacityTweenCompletedConnection

    if _activeOpacityTweenCompletedConnection then
        _activeOpacityTweenCompletedConnection:Disconnect()

        self._activeOpacityTweenCompletedConnection = nil
    end

    local v1 = TweenService:Create(
        self._cursor,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {ImageTransparency = if not a2 then 1 else 0}
    )
    self._activeOpacityTweenCompletedConnection = v1.Completed:Connect(function()
        -- Line: 158
        -- upvalues: self (val), a2 (val)
        self._cursor.Visible = a2
        self._cursorContainer.Enabled = a2
    end)

    v1:Play()
end

function u24.SetArrow(a1, a2, a3) -- Line: 166; types: a1: table, a2: number, a3: number
    if a2 ~= -1 then
        if a3 == 0 then
            a1._cursor.Rotation = 270
        end
    elseif a3 == 0 then
        a1._cursor.Rotation = 90
    elseif a3 == 0 then
        a1._cursor.Rotation = 270
    end

    if a2 ~= 0 then
        if a2 == 0 then
            a1._cursor.Rotation = 180
        end
    elseif a3 == 1 then
        a1._cursor.Rotation = 0
    elseif a2 == 0 then
        a1._cursor.Rotation = 180
    end

    a1._cursor.Image = "rbxasset://textures/ui/VirtualCursor/cursorArrow.png"
end

function u24.GetEnabled(a1) -- Line: 182
    return a1._enabled
end

function u24.Enable(a1, a2) -- Line: 186; upvalues: VRService (val); types: a1: table, a2: userdata
    if VRService.VREnabled then
        return
    end

    local v1 = not VRService.VREnabled
    a1._cursorContainer.Enabled = v1

    a1:SetCursorSize("Default")
    a1:SetPosition(a2)

    a1._cursor.Visible = v1
    a1:TweenOpacity(true)

    a1._enabled = true
end

function u24.Disable(a1) -- Line: 202
    a1:SetHighlight(false)
    a1:TweenOpacity(false)

    a1._enabled = false
end

return u24
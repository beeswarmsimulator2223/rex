-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.MouseYayHeliTest.YokeSystem
-- Decompile time: 13.77 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {}
u5.__index = u5

function u5.new(a1) -- Line: 6; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1._camera = a1.camera
    v1._maxRadius = a1.maxRadius or 0.45
    v1._returnSpeed = a1.returnSpeed or 1
    v1._x = 0
    v1._y = 0
    v1._enabled = false
    v1._frozen = false
    v1._gui = nil
    v1._centerDot = nil
    v1._mouseDot = nil

    return v1
end

function u5:_createGui() -- Line: 25
    local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "YokeDisplay"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = false
    ScreenGui.Parent = PlayerGui
    local v1 = Instance.new("Frame")
    v1.Name = "CenterDot"
    v1.Size = UDim2.new(0, 12, 0, 12)
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v1.BackgroundTransparency = 0.2
    v1.BorderSizePixel = 0
    v1.Parent = ScreenGui
    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(1, 0)
    local Frame = Instance.new("Frame")
    Frame.Name = "MouseDot"
    Frame.Size = UDim2.new(0, 20, 0, 20)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local Frame_2 = Instance.new("Frame")
    Frame_2.Size = UDim2.new(1, 0, 0, 2)
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.Size = UDim2.new(0, 2, 1, 0)
    Frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_3.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame_3.BorderSizePixel = 0
    Frame_3.Parent = Frame
    self._gui = ScreenGui
    self._centerDot = v1
    self._mouseDot = Frame
end

function u5:_destroyGui() -- Line: 75
    if self._gui then
        self._gui:Destroy()

        self._gui = nil
        self._centerDot = nil
        self._mouseDot = nil
    end
end

function u5.Enable(a1) -- Line: 84; upvalues: UserInputService (val)
    a1._enabled = true
    a1._x = 0
    a1._y = 0
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

    if a1._gui then
        a1._gui.Enabled = true
    end
end

function u5.Disable(a1) -- Line: 94; upvalues: UserInputService (val)
    a1._enabled = false
    a1._x = 0
    a1._y = 0
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

    if a1._gui then
        a1._gui.Enabled = false
    end
end

function u5.IsEnabled(a1) -- Line: 104
    return a1._enabled
end

function u5.Freeze(a1) -- Line: 108
    a1._frozen = true
end

function u5.Unfreeze(a1) -- Line: 112
    a1._frozen = false
end

function u5.Update(a1, a2, a3) -- Line: 116; upvalues: UserInputService (val)
    if not a1._enabled then
        return
    end

    local MouseDelta = UserInputService:GetMouseDelta()
    local ViewportSize = a1._camera.ViewportSize
    local v1 = ViewportSize.X / 2
    local v2 = ViewportSize.Y / 2

    if not a1._frozen then
        a1._x = a1._x + MouseDelta.X / v1
        a1._y = a1._y + MouseDelta.Y / v2
    end

    local YOKE_RETURN_SPEED = a3 and a3.YOKE_RETURN_SPEED or a1._returnSpeed
    local v3 = 1 - math.exp(-YOKE_RETURN_SPEED * a2)
    a1._x = a1._x - a1._x * v3
    a1._y = a1._y - a1._y * v3
    local v4 = math.sqrt(a1._x * a1._x + a1._y * a1._y)

    if v4 > 1 then
        a1._x = a1._x / v4
        a1._y = a1._y / v4
    end

    if not a1._gui then
        return
    end

    a1._centerDot.Position = UDim2.new(0, v1, 0, v2)
    a1._mouseDot.Position = UDim2.new(0, v1 + a1._x * v1 * a1._maxRadius, 0, v2 + a1._y * v2 * a1._maxRadius)
end

function u5.GetX(a1) -- Line: 148
    return a1._x
end

function u5.GetY(a1) -- Line: 152
    return a1._y
end

local function applyCurve(a1, a2) -- Line: 156
    return (math.sign(a1)) * math.abs(a1) ^ a2
end

local function getBankAngle(a1) -- Line: 160
    local RightVector = a1.RightVector
    return (math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))
end

function u5.GetControlVector(a1, a2, a3, a4, a5, a6) -- Line: 165
    local GAIN_MULT = a2 and a2.GAIN_MULT or 1
    local BASE_PITCH_GAIN = a2 and a2.BASE_PITCH_GAIN or 2
    local BASE_ROLL_GAIN = a2 and a2.BASE_ROLL_GAIN or 1
    local MOUSE_PITCH_GAIN_MULTIPLIER = a2 and a2.MOUSE_PITCH_GAIN_MULTIPLIER or 1
    local MOUSE_ROLL_GAIN_MULTIPLIER = a2 and a2.MOUSE_ROLL_GAIN_MULTIPLIER or 1
    local MOUSE_CURVE = a2 and a2.MOUSE_CURVE or 0.6
    local YOKE_PITCH_SCALE = a2 and a2.YOKE_PITCH_SCALE or 0.5
    local STUDS_PER_METER = a2 and a2.STUDS_PER_METER or 3.57
    local YOKE_COORD_GAIN = a2 and a2.YOKE_COORD_GAIN or 0.6
    local v1 = -a1._y
    local v2 = (math.sign(v1)) * math.abs(v1) ^ MOUSE_CURVE
    local v3 = -a1._x
    v1 = (math.sign(v3)) * math.abs(v3) ^ MOUSE_CURVE
    local v4 = v2 * BASE_PITCH_GAIN * GAIN_MULT * MOUSE_PITCH_GAIN_MULTIPLIER * YOKE_PITCH_SCALE
    v2 = v1 * BASE_ROLL_GAIN * GAIN_MULT * MOUSE_ROLL_GAIN_MULTIPLIER
    v1 = math.max(a3.AssemblyLinearVelocity.Magnitude / STUDS_PER_METER, 1)
    local RightVector = a3.CFrame.RightVector
    local v5 = (math.sin((math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))))
        * YOKE_COORD_GAIN
        * math.clamp(10 / v1, 0.2, 2)
    local v6 = math.clamp(v1 / 15, 0, 1)

    return (Vector3.new(math.clamp(v4, -a4, a4), math.clamp(v5 * v6 + v2 * 0.3 * (1 - v6), -a6, a6), (math.clamp(v2, -a5, a5))))
end

function u5.Start(a1) -- Line: 197
    a1:_createGui()
end

function u5:Destroy() -- Line: 201
    self:_destroyGui()
end

return u5
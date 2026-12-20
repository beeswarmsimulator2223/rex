-- Script path: game:GetService("ReplicatedStorage").PlaneHi.MouseYayPlane.YokeSystem
-- Decompile time: 16.08 ms

local UserInputService = game:GetService("UserInputService")
local LocalPlayer = game:GetService("Players").LocalPlayer

local function lockMouse() -- Line: 6; upvalues: LocalPlayer (val), UserInputService (val)
    if LocalPlayer and LocalPlayer:GetAttribute("MouseFree") == true then
        return
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
end

local u12 = {}
u12.__index = u12

function u12.new(a1) -- Line: 14; upvalues: u12 (val)
    local v1 = setmetatable(
        {},
        u12
    )
    v1._camera = a1.camera
    v1._maxRadius = a1.maxRadius or 0.45
    v1._returnSpeed = a1.returnSpeed or 0
    v1._deadzone = math.clamp(a1.deadzone or 0.05, 0, 0.5)
    v1._x = 0
    v1._y = 0
    v1._enabled = false
    v1._frozen = false
    v1._gui = nil
    v1._centerDot = nil
    v1._mouseDot = nil

    return v1
end

function u12:_createGui() -- Line: 40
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

function u12:_destroyGui() -- Line: 90
    if self._gui then
        self._gui:Destroy()

        self._gui = nil
        self._centerDot = nil
        self._mouseDot = nil
    end
end

function u12.Enable(a1) -- Line: 99; upvalues: LocalPlayer (val), UserInputService (val)
    a1._enabled = true
    a1._x = 0
    a1._y = 0

    if not LocalPlayer or LocalPlayer:GetAttribute("MouseFree") ~= true then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    end

    if a1._gui then
        a1._gui.Enabled = true
    end
end

function u12.Disable(a1) -- Line: 109; upvalues: LocalPlayer (val), UserInputService (val)
    a1._enabled = false
    a1._x = 0
    a1._y = 0

    if not LocalPlayer or LocalPlayer:GetAttribute("MouseFree") ~= true then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    end

    if a1._gui then
        a1._gui.Enabled = false
    end
end

function u12.IsEnabled(a1) -- Line: 119
    return a1._enabled
end

function u12.Freeze(a1) -- Line: 123
    a1._frozen = true
end

function u12.Unfreeze(a1) -- Line: 127
    a1._frozen = false
end

function u12.Update(a1, a2, a3, a4) -- Line: 133; upvalues: UserInputService (val)
    debug.profilebegin("Plane.YokeSystem:Update")

    if not a1._enabled then
        debug.profileend()
        return
    end

    local MouseDelta = UserInputService:GetMouseDelta()
    local ViewportSize = a1._camera.ViewportSize
    local v1 = ViewportSize.X / 2
    local v2 = ViewportSize.Y / 2

    if not a1._frozen and not a4 then
        local YOKE_SENSITIVITY = a3 and a3.YOKE_SENSITIVITY or 1
        a1._x = a1._x + MouseDelta.X / v1 * YOKE_SENSITIVITY
        a1._y = a1._y + MouseDelta.Y / v2 * YOKE_SENSITIVITY
    end

    local YOKE_RETURN_SPEED = a3 and a3.YOKE_RETURN_SPEED
        or a3 and not (a3.YOKE_LAW ~= "direct") and a1._returnSpeed or 2.5

    if YOKE_RETURN_SPEED and YOKE_RETURN_SPEED > 0 then
        local v3 = 1 - math.exp(-YOKE_RETURN_SPEED * a2)
        a1._x = a1._x - a1._x * v3
        a1._y = a1._y - a1._y * v3
    end

    a1._x = math.clamp(a1._x, -1, 1)
    a1._y = math.clamp(a1._y, -1, 1)

    if not a1._gui then
        debug.profileend()
        return
    end

    a1._centerDot.Position = UDim2.new(0, v1, 0, v2)
    a1._mouseDot.Position = UDim2.new(0, v1 + a1._x * v1 * a1._maxRadius, 0, v2 + a1._y * v2 * a1._maxRadius)

    debug.profileend()
end

function u12.GetX(a1) -- Line: 191
    return a1._x
end

function u12.GetY(a1) -- Line: 195
    return a1._y
end

local function shapeAxis(a1, a2, a3) -- Line: 212
    local v1 = math.abs(a1)

    if v1 <= a2 then
        return 0
    end

    v1 = (v1 - a2) / math.max(1 - a2, 0.001)

    return (math.sign(a1)) * v1 ^ a3
end

local function getBankAngle(a1) -- Line: 219
    local RightVector = a1.RightVector
    return (math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))
end

function u12.GetStick(a1, a2) -- Line: 227
    local v1
    local YOKE_EXPO = a2 and a2.YOKE_EXPO or 1.6
    local v2 = -a1._y
    local v3 = a1._deadzone or 0
    local v4 = math.abs(v2)

    if not (v4 <= v3) then
        v4 = (v4 - v3) / math.max(1 - v3, 0.001)
        v1 = (math.sign(v2)) * v4 ^ YOKE_EXPO
    else
        v1 = 0
    end

    v3 = -a1._x
    v4 = a1._deadzone or 0
    local v5 = math.abs(v3)

    if v5 <= v4 then
        return v1, 0
    end

    v5 = (v5 - v4) / math.max(1 - v4, 0.001)

    return v1, (math.sign(v3)) * v5 ^ YOKE_EXPO
end

function u12.GetControlVector(a1, a2, a3, a4, a5, a6, a7) -- Line: 235
    local v1
    local GAIN_MULT = a2 and a2.GAIN_MULT or 1
    local BASE_PITCH_GAIN = a2 and a2.BASE_PITCH_GAIN or 2
    local BASE_ROLL_GAIN = a2 and a2.BASE_ROLL_GAIN or 1
    local MOUSE_PITCH_GAIN_MULTIPLIER = a2 and a2.MOUSE_PITCH_GAIN_MULTIPLIER or 1
    local MOUSE_ROLL_GAIN_MULTIPLIER = a2 and a2.MOUSE_ROLL_GAIN_MULTIPLIER or 1
    local YOKE_EXPO = a2 and a2.YOKE_EXPO or 1.6
    local YOKE_PITCH_SCALE = a2 and a2.YOKE_PITCH_SCALE or 0.5
    local STUDS_PER_METER = a2 and a2.STUDS_PER_METER or 3.57
    local YOKE_COORD_GAIN = a2 and a2.YOKE_COORD_GAIN or 0.6
    local v2 = -a1._y
    local v3 = a1._deadzone or 0
    local v4 = math.abs(v2)

    if not (v4 <= v3) then
        v4 = (v4 - v3) / math.max(1 - v3, 0.001)
        v1 = (math.sign(v2)) * v4 ^ YOKE_EXPO
    else
        v1 = 0
    end

    v3 = -a1._x
    v4 = a1._deadzone or 0
    local v5 = math.abs(v3)

    if not (v5 <= v4) then
        v5 = (v5 - v4) / math.max(1 - v4, 0.001)
        v2 = (math.sign(v3)) * v5 ^ YOKE_EXPO
    else
        v2 = 0
    end

    local v6 = v1 * BASE_PITCH_GAIN * GAIN_MULT * MOUSE_PITCH_GAIN_MULTIPLIER * YOKE_PITCH_SCALE
    v1 = v2 * BASE_ROLL_GAIN * GAIN_MULT * MOUSE_ROLL_GAIN_MULTIPLIER
    v2 = math.max(a3.AssemblyLinearVelocity.Magnitude / STUDS_PER_METER, 1)
    local RightVector = a3.CFrame.RightVector
    local v7 = (math.sin((math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))))
        * YOKE_COORD_GAIN
        * math.clamp(10 / v2, 0.2, 2)
    local v8 = math.clamp(v2 / 15, 0, 1)
    v2 = v1 * 0.3 * (1 - v8)
    local v9 = v7 * v8 + v2
    local v10 = math.clamp(a7 or 0, -1, 1)

    if v10 ~= 0 then
        v9 = v9 * (1 - math.abs(v10)) + v10
    end

    return (Vector3.new(math.clamp(v6, -a4, a4), math.clamp(v9, -a6, a6), (math.clamp(v1, -a5, a5))))
end

function u12.Start(a1) -- Line: 287
    a1:_createGui()
end

function u12:Destroy() -- Line: 291
    self:_destroyGui()
end

return u12
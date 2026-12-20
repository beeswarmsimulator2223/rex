-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.InputCapture
-- Decompile time: 13.40 ms

local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local v1 = {}
local Value = Enum.ContextActionPriority.High.Value
local u13 = {
    W = 0,
    A = 0,
    S = 0,
    D = 0,
    E = 0,
    Q = 0,
    U = 0,
    H = 0,
    J = 0,
    K = 0,
    I = 0,
    Y = 0,
    Up = 0,
    Down = 0,
}
local u14 = {ButtonX = 0, ButtonY = 0, ButtonL2 = 0, ButtonR2 = 0}
u14.Thumbstick1 = Vector2.new()
u14.Thumbstick2 = Vector2.new()
local u19 = {MouseWheel = 0}
u19.Delta = Vector2.new()

local function thumbCurve(a1) -- Line: 12
    local function fc(a1) -- Line: 14
        return (math.exp(2 * a1) - 1) / 6.38905609893065
    end

    local function fd(a1) -- Line: 15
        return (math.exp(2 * ((a1 - 0.15) / 0.85)) - 1) / 6.38905609893065
    end

    return (math.sign(a1))
        * math.clamp(((math.exp(2 * (((math.abs(a1)) - 0.15) / 0.85))) - 1) / 6.38905609893065, 0, 1)
end

function v1.GetVel(a1, a2, a3) -- Line: 19; upvalues: u13 (val), thumbCurve (val), u14 (val), UserInputService (val)
    local v1 = math.clamp(a2 + a1 * (u13.Up - u13.Down) * 0.75, 0.01, 50)
    local v2 = Vector3.new(thumbCurve(u14.Thumbstick1.X), (thumbCurve(u14.ButtonR2)) - thumbCurve(u14.ButtonL2), (thumbCurve(-u14.Thumbstick1.Y)))
    local v3 = Vector3.new(u13.D - u13.A + u13.K - u13.H, u13.E - u13.Q + u13.I - u13.Y, u13.S - u13.W + u13.J - u13.U)
    local v4 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    local v5 = v2 + v3

    return v5 * (v1 * (if not v4 then 1 else 0.25)), v1
end

function v1.GetPan() -- Line: 31; upvalues: thumbCurve (val), u14 (val), UserInputService (val), u19 (val)
    local v1 = Vector2.new(thumbCurve(u14.Thumbstick2.Y), (thumbCurve(-u14.Thumbstick2.X)))
        * 0.39269908169872414
    local v2 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)
    local v3 = Vector2.new()

    if not v2 then
        v3 = u19.Delta * 0.04908738521234052
        u19.Delta = Vector2.new()
    end

    return v1 + v3
end

function v1.GetFov() -- Line: 44; upvalues: u14 (val), u19 (val)
    local v1 = (u14.ButtonX - u14.ButtonY) * 0.25 + u19.MouseWheel * 0.25
    u19.MouseWheel = 0

    return v1
end

function v1.IsDown(a1) -- Line: 50; upvalues: UserInputService (val)
    return UserInputService:IsKeyDown(a1)
end

function v1.Start() -- Line: 54; upvalues: u13 (val), u14 (val), u19 (val), ContextActionService (val), Value (val)
    local W = Enum.KeyCode.W
    local A = Enum.KeyCode.A
    local S = Enum.KeyCode.S
    local D = Enum.KeyCode.D
    local E = Enum.KeyCode.E
    local Q = Enum.KeyCode.Q
    local Up = Enum.KeyCode.Up
    local Down = Enum.KeyCode.Down
    local X = Enum.KeyCode.X
    local Z = Enum.KeyCode.Z

    ContextActionService:BindActionAtPriority(
        "FC_Keys",
        function(a1, a2, a3) -- Line: 55; upvalues: u13 (upval)
            local v1 = u13
            local Name = a3.KeyCode.Name
            v1[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1

            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        W,
        A,
        S,
        D,
        E,
        Q,
        Up,
        Down,
        X,
        Z
    )

    local MouseMovement = Enum.UserInputType.MouseMovement
    ContextActionService:BindActionAtPriority(
        "FC_MPan",
        function(a1, a2, a3) -- Line: 57; upvalues: u19 (upval)
            local Delta = a3.Delta
            u19.Delta = Vector2.new(-Delta.Y, -Delta.X)

            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        MouseMovement
    )

    local MouseWheel = Enum.UserInputType.MouseWheel
    ContextActionService:BindActionAtPriority(
        "FC_MWheel",
        function(a1, a2, a3) -- Line: 60; upvalues: u19 (upval)
            u19[a3.UserInputType.Name] = -a3.Position.Z
            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        MouseWheel
    )

    local ButtonX = Enum.KeyCode.ButtonX
    local ButtonY = Enum.KeyCode.ButtonY

    ContextActionService:BindActionAtPriority(
        "FC_GpBtn",
        function(a1, a2, a3) -- Line: 56; upvalues: u14 (upval)
            local v1 = u14
            local Name = a3.KeyCode.Name
            v1[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1

            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        ButtonX,
        ButtonY
    )

    local ButtonR2 = Enum.KeyCode.ButtonR2
    local ButtonL2 = Enum.KeyCode.ButtonL2

    ContextActionService:BindActionAtPriority(
        "FC_GpTrig",
        function(a1, a2, a3) -- Line: 59; upvalues: u14 (upval)
            u14[a3.KeyCode.Name] = a3.Position.Z
            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        ButtonR2,
        ButtonL2
    )

    local Thumbstick1 = Enum.KeyCode.Thumbstick1
    local Thumbstick2 = Enum.KeyCode.Thumbstick2

    ContextActionService:BindActionAtPriority(
        "FC_GpThumb",
        function(a1, a2, a3) -- Line: 58; upvalues: u14 (upval)
            u14[a3.KeyCode.Name] = a3.Position
            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        Thumbstick1,
        Thumbstick2
    )
end

function v1.Stop() -- Line: 69; upvalues: u13 (val), u14 (val), u19 (val), ContextActionService (val)
    for k, v in pairs(u13) do
        u13[k] = v * 0
    end

    for k2, i in pairs(u14) do
        u14[k2] = i * 0
    end

    for k3, j in pairs(u19) do
        u19[k3] = j * 0
    end

    ContextActionService:UnbindAction("FC_Keys")
    ContextActionService:UnbindAction("FC_MPan")
    ContextActionService:UnbindAction("FC_MWheel")
    ContextActionService:UnbindAction("FC_GpBtn")
    ContextActionService:UnbindAction("FC_GpTrig")
    ContextActionService:UnbindAction("FC_GpThumb")
end

return v1
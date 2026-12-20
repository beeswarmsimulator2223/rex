-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.FreeCamera.FreeCamera
-- Decompile time: 80.19 ms

local abs = math.abs
local clamp = math.clamp
local exp = math.exp
local rad = math.rad
local sign = math.sign
local sqrt = math.sqrt
local tan = math.tan
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local GameSettings = UserSettings().GameSettings
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u54 = nil
local u55 = nil
local CurrentCamera = Workspace.CurrentCamera

;(Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 67
    -- upvalues: Workspace (val), CurrentCamera (ref)
    local CurrentCamera_2 = Workspace.CurrentCamera

    if CurrentCamera_2 then
        CurrentCamera = CurrentCamera_2
    end
end)

local u66 = nil
local u67 = nil
local u68 = nil
local success, err = pcall(function() -- Line: 80
    return UserSettings():IsUserFeatureEnabled("UserExitFreecamBreaksWithShiftlock")
end)
local u74 = success and err
local success_2, err_2 = pcall(function() -- Line: 88
    return UserSettings():IsUserFeatureEnabled("UserShowGuiHideToggles")
end)
local u80 = success_2 and err_2
local success_3, err_3 = pcall(function() -- Line: 96
    return UserSettings():IsUserFeatureEnabled("UserFixFreecamDeltaTimeCalculation")
end)
local u86 = success_3 and err_3
local success_4, err_4 = pcall(function() -- Line: 104
    return UserSettings():IsUserFeatureEnabled("UserFixFreecamGuiChangeVisibility2")
end)
local u92 = success_4 and err_4
local success_5, err_5 = pcall(function() -- Line: 112
    return UserSettings():IsUserFeatureEnabled("UserFreecamControlSpeed")
end)
local u98 = success_5 and err_5
local success_6, err_6 = pcall(function() -- Line: 120
    return UserSettings():IsUserFeatureEnabled("UserFreecamTiltControl")
end)
local u104 = success_6 and err_6
local success_7, err_7 = pcall(function() -- Line: 128
    return UserSettings():IsUserFeatureEnabled("UserFreecamSmoothnessControl")
end)
local u110 = success_7 and err_7
local success_8, err_8 = pcall(function() -- Line: 136
    return UserSettings():IsUserFeatureEnabled("UserFreecamGuiDestabilization")
end)
local u116 = success_8 and err_8
local success_9, err_9 = pcall(function() -- Line: 144
    return UserSettings():IsUserFeatureEnabled("UserFreecamDepthOfFieldEffect3")
end)
local u122 = success_9 and err_9
local success_10, err_10 = pcall(function() -- Line: 152
    return UserSettings():IsUserFeatureEnabled("UserFreecamPlayerLock2")
end)
local u128 = success_10 and err_10
local success_11, err_11 = pcall(function() -- Line: 160
    return UserSettings():IsUserFeatureEnabled("UserFreecamPlayerLockResetHeight")
end)
local u134 = success_11 and err_11
local success_12, err_12 = pcall(function() -- Line: 168
    return UserSettings():IsUserFeatureEnabled("UserFreecamCustomGui")
end)
local u140 = success_12 and err_12
local Value_2 = Enum.ContextActionPriority.Low.Value
local Value = Enum.ContextActionPriority.High.Value
local u145 = {Enum.KeyCode.LeftShift, Enum.KeyCode.P}
local u148 = {[Enum.KeyCode.Z] = true, [Enum.KeyCode.C] = true}
local u153 = {[Enum.KeyCode.ButtonL1] = true, [Enum.KeyCode.ButtonR1] = true}
local u158 = {[Enum.KeyCode.BackSlash] = true}
local u161 = {[Enum.KeyCode.Slash] = true}
local u164 = {[Enum.KeyCode.R] = true, [Enum.KeyCode.T] = true}
local u169 = {[Enum.KeyCode.G] = true}
local u172 = {[Enum.KeyCode.X] = true}
local u175 = {[Enum.KeyCode.L] = true}
local u182 = Vector2.new(0.75, 1) * 8
local u183 = 1.5
local u184 = 1
local u185 = 4
local u186 = 1
local u187 = {}
local u188 = 0
local u189 = {}
local u190 = nil
local u191 = nil
local u192 = nil
local u193 = nil
local u194 = nil
local u195 = false
local u196 = 20
local u197 = 0
local u198 = {}
local u199 = 1
local u200 = nil
local u201 = false
local u202 = false
local u203 = {}
u203.__index = u203

function u203.new(a1, a2) -- Line: 267; upvalues: u203 (val)
    local v1 = setmetatable(
        {},
        u203
    )
    v1.f = a1
    v1.p = a2
    v1.v = a2 * 0

    return v1
end

function u203:Update(a2, a3) -- Line: 275; upvalues: exp (val)
    local v1 = self.f * 2 * 3.141592653589793
    local p = self.p
    local v = self.v
    local v2 = a3 - p
    local v3 = exp(-v1 * a2)
    local v4 = a3 + (v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - v) + v) * v3
    self.p = v4
    self.v = v5

    return v4
end

function u203:SetFreq(a2) -- Line: 292
    self.f = a2
end

function u203:Reset(a2) -- Line: 296
    self.p = a2
    self.v = a2 * 0
end

local u210 = Vector3.new()
local u217 = if not u104 then Vector2.new() else Vector3.new()
local u218 = 0
local u225 = u203.new(u183, (Vector3.new()))
local u231 = u203.new(u184, Vector2.new())
local u236 = u203.new(u185, 0)
local u241 = u203.new(u186, 0)
local u242 = {}

local function fCurve(a1) -- Line: 325; upvalues: exp (val)
    return (exp(2 * a1) - 1) / 6.38905609893065
end

local function fDeadzone(a1) -- Line: 329; upvalues: exp (val)
    return (exp(2 * ((a1 - 0.15) / 0.85)) - 1) / 6.38905609893065
end

local function thumbstickCurve(a1) -- Line: 333; upvalues: sign (val), abs (val), exp (val), clamp (val)
    return (sign(a1)) * clamp((exp(2 * ((abs(a1) - 0.15) / 0.85)) - 1) / 6.38905609893065, 0, 1)
end

local u254 = {
    ButtonX = 0,
    ButtonY = 0,
    DPadDown = 0,
    DPadUp = 0,
    DPadLeft = 0,
    DPadRight = 0,
    ButtonL2 = 0,
    ButtonR2 = 0,
    ButtonL1 = 0,
    ButtonR1 = 0,
}
u254.Thumbstick1 = Vector2.new()
u254.Thumbstick2 = Vector2.new()
local u259 = {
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
    Left = 0,
    Right = 0,
    LeftShift = 0,
    RightShift = 0,
    Z = 0,
    C = 0,
    Comma = 0,
    Period = 0,
    LeftBracket = 0,
    RightBracket = 0,
    Semicolon = 0,
    Quote = 0,
    V = 0,
    B = 0,
    N = 0,
    M = 0,
    BackSlash = 0,
    Minus = 0,
    Equals = 0,
    Slash = 0,
    R = 0,
    T = 0,
    G = 0,
    X = 0,
    L = 0,
}
local u299 = {MouseWheel = 0}
u299.Delta = Vector2.new()
local u306 = Vector2.new(1, 1) * 0.04908738521234052
local u307 = u306 / 60
local u312 = Vector2.new(1, 1) * 0.39269908169872414
local u313 = {
    FarIntensity = {ADJ = 0.1, MIN = 0, MAX = 1},
    NearIntensity = {ADJ = 0.1, MIN = 0, MAX = 1},
    FocusDistance = {ADJ = 20, MIN = 0, MAX = 200},
    FocusRadius = {ADJ = 5, MIN = 0, MAX = 50},
}
local u318 = 1
local u319 = 1
local u320 = 1

function u242.Vel(a1)
    -- Line: 448
    -- upvalues: u98 (ref), u318 (ref), u259 (val), u254 (val), clamp (val), thumbstickCurve (ref)
    -- upvalues: UserInputService (val)
    u318 = if not u98 then
        clamp(u318 + a1 * (u259.Up - u259.Down) * 0.75, 0.01, 4)
    else
        clamp(u318 + a1 * (u259.Up - u259.Down + u254.DPadUp - u254.DPadDown) * 0.75, 0.01, 4)
    local v1 = (Vector3.new(thumbstickCurve(u254.Thumbstick1.X), (thumbstickCurve(u254.ButtonR2)) - thumbstickCurve(u254.ButtonL2), (thumbstickCurve(-u254.Thumbstick1.Y))))
        * Vector3.new(1, 1, 1)
    local v2 = (Vector3.new(u259.D - u259.A + u259.K - u259.H, u259.E - u259.Q + u259.I - u259.Y, u259.S - u259.W + u259.J - u259.U))
        * Vector3.new(1, 1, 1)
    local v3 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    local v4 = v1 + v2

    return v4 * (u318 * (if not v3 then 1 else 0.25))
end

function u242.Pan(a1)
    -- Line: 471
    -- upvalues: thumbstickCurve (ref), u254 (val), u312 (val), u299 (val), u306 (val), u86 (ref), u307 (val)
    local v1 = (Vector2.new(thumbstickCurve(u254.Thumbstick2.Y), thumbstickCurve(-u254.Thumbstick2.X)))
        * u312
    local v2 = u299.Delta * u306

    if u86 and a1 > 0 then
        v2 = u299.Delta / a1 * u307
    end

    u299.Delta = Vector2.new()

    return v1 + v2
end

function u242.Fov(a1)
    -- Line: 486
    -- upvalues: u98 (ref), u320 (ref), u259 (val), u254 (val), clamp (val), u299 (val), u86 (ref)
    if u98 then
        u320 = clamp(u320 + a1 * (u259.Right - u259.Left + u254.DPadRight - u254.DPadLeft) * 0.75, 0.01, 4)
    end

    local v1 = (u254.ButtonX - u254.ButtonY) * 0.25
    local v2 = u299.MouseWheel * 1

    if u86 and a1 > 0 then
        v2 = u299.MouseWheel / a1 * 0.016666666666666666
    end

    u299.MouseWheel = 0

    if u98 then
        return (v1 + v2) * u320
    end

    return v1 + v2
end

function u242.Roll(a1) -- Line: 505; upvalues: u319 (ref), u259 (val), clamp (val), u254 (val)
    u319 = clamp(u319 + a1 * (u259.Period - u259.Comma) * 0.75, 0.01, 4)
    return ((u254.ButtonR1 - u254.ButtonL1) * 1 + (u259.C - u259.Z) * 1) * u319
end

function u242.SpringControl(a1)
    -- Line: 514
    -- upvalues: u122 (ref), UserInputService (val), u183 (ref), u259 (val), clamp (val), u225 (val), u184 (ref)
    -- upvalues: u231 (val), u185 (ref), u236 (val), u186 (ref), u241 (val)
    if not u122 then
        u183 = clamp(u183 + a1 * (u259.RightBracket - u259.LeftBracket) * 0.75, 0.01, 10)
        u225:SetFreq(u183)

        u184 = clamp(u184 + a1 * (u259.Quote - u259.Semicolon) * 0.75, 0.01, 10)
        u231:SetFreq(u184)

        u185 = clamp(u185 + a1 * (u259.B - u259.V) * 0.75, 0.01, 10)
        u236:SetFreq(u185)

        u186 = clamp(u186 + a1 * (u259.M - u259.N) * 0.75, 0.01, 10)
        u241:SetFreq(u186)

        return
    end

    local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    local v2 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

    if not v1 and not v2 then
        u183 = clamp(u183 + a1 * (u259.RightBracket - u259.LeftBracket) * 0.75, 0.01, 10)
        u225:SetFreq(u183)

        u184 = clamp(u184 + a1 * (u259.Quote - u259.Semicolon) * 0.75, 0.01, 10)
        u231:SetFreq(u184)

        u185 = clamp(u185 + a1 * (u259.B - u259.V) * 0.75, 0.01, 10)
        u236:SetFreq(u185)

        u186 = clamp(u186 + a1 * (u259.M - u259.N) * 0.75, 0.01, 10)
        u241:SetFreq(u186)
    end
end

function u242.DoF(a1) -- Line: 537; upvalues: UserInputService (val), u66 (ref), u259 (val), u313 (val), clamp (val)
    local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    local v2 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

    if v1 then
        u66.FarIntensity = clamp(u66.FarIntensity + a1 * (u259.RightBracket - u259.LeftBracket) * u313.FarIntensity.ADJ, u313.FarIntensity.MIN, u313.FarIntensity.MAX)
        u66.InFocusRadius = clamp(u66.InFocusRadius + a1 * (u259.Equals - u259.Minus) * u313.FocusRadius.ADJ, u313.FocusRadius.MIN, u313.FocusRadius.MAX)

        return
    end

    if v2 then
        u66.NearIntensity = clamp(u66.NearIntensity + a1 * (u259.RightBracket - u259.LeftBracket) * u313.NearIntensity.ADJ, u313.NearIntensity.MIN, u313.NearIntensity.MAX)
        return
    end

    u66.FocusDistance = clamp(u66.FocusDistance + a1 * (u259.Equals - u259.Minus) * u313.FocusDistance.ADJ, u313.FocusDistance.MIN, u313.FocusDistance.MAX)
end

local function resetKeys(a1, a2) -- Line: 568
    for k, v in pairs(a1) do
        if a2[k.Name] then
            a2[k.Name] = 0
        end
    end
end

local function handleDoubleTapReset(a1)
    -- Line: 576
    -- upvalues: u187 (val), u188 (ref), u217 (ref), u241 (val), u122 (ref), u153 (val), u254 (val), u148 (val)
    -- upvalues: u259 (val)
    local v1 = os.clock()
    local v2 = u187[a1]
    local v3 = v2 and v1 - v2 or -1

    if v2 and v3 <= 0.25 and 0.1 <= v1 - u188 then
        u217 = Vector3.new(u217.x, u217.y, 0)
        u241:Reset(0)

        if not u122 then
            u254.ButtonL1 = 0
            u254.ButtonR1 = 0
            u259.C = 0
            u259.Z = 0
        else
            local v4 = u254

            for k, v in pairs(u153) do
                if v4[k.Name] then
                    v4[k.Name] = 0
                end
            end

            v4 = u259

            for k2, i in pairs(u148) do
                if v4[k2.Name] then
                    v4[k2.Name] = 0
                end
            end
        end

        u188 = v1
    end

    u187[a1] = v1
end

local function findPlayerLockRootPart(a1) -- Line: 601; upvalues: u198 (ref), u199 (ref), u195 (ref)
    if u198 then
        local v1 = #u198

        if not (v1 < 1) then
            local Character, Humanoid, v2
            v1 = #u198
            local v3 = a1

            for i = 1, v1 do
                u199 = (u199 - 1 + v3) % #u198 + 1
                v2 = u198[u199]
                Character = v2 and v2.Character

                if Character then
                    Humanoid = Character:FindFirstChildOfClass("Humanoid")

                    if Humanoid and Humanoid.RootPart then
                        return Humanoid.RootPart
                    end
                end

                if v3 == 0 then
                    v3 = 1
                end
            end

            u195 = false

            return nil
        end
    end

    return nil
end

local function Keypress(a1, a2, a3)
    -- Line: 628
    -- upvalues: u259 (val), u104 (ref), u148 (val), handleDoubleTapReset (val), u122 (ref), u158 (val), u66 (ref)
    -- upvalues: u189 (ref), CurrentCamera (ref), Lighting (val), u191 (ref), u192 (ref), u128 (ref), u161 (val)
    -- upvalues: u195 (ref), u196 (ref), u134 (ref), u197 (ref), u200 (ref), findPlayerLockRootPart (val), u164 (val)
    -- upvalues: u198 (ref), u140 (ref), u169 (val), u55 (ref), u172 (val), u201 (ref), u68 (ref), u175 (val)
    -- upvalues: u202 (ref), StarterGui (val)
    local v1
    local Name = a3.KeyCode.Name
    u259[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1

    if u104 and u148[a3.KeyCode] and a3.UserInputState == Enum.UserInputState.Begin then
        handleDoubleTapReset(a3.KeyCode)
    end

    if u122 and u158[a3.KeyCode] and a3.UserInputState == Enum.UserInputState.Begin then
        if u66.Enabled then
            for i, v in ipairs(u189) do
                if v.Parent then
                    v.Enabled = true
                end
            end

            if u191 then
                u191:Disconnect()

                u191 = nil
            end

            if u192 then
                u192:Disconnect()

                u192 = nil
            end

            u189 = {}
        else
            u189 = {}

            for i2, i3 in ipairs(CurrentCamera:GetChildren()) do
                if i3:IsA("DepthOfFieldEffect") and i3.Enabled then
                    u189[#u189 + 1] = i3
                    i3.Enabled = false
                end
            end

            for i4, j in ipairs(Lighting:GetChildren()) do
                if j:IsA("DepthOfFieldEffect") and j.Enabled then
                    u189[#u189 + 1] = j
                    j.Enabled = false
                end
            end

            u191 = CurrentCamera.ChildAdded:Connect(function(a1) -- Line: 654; upvalues: u189 (upval)
                if a1:IsA("DepthOfFieldEffect") and a1.Enabled then
                    u189[#u189 + 1] = a1
                    a1.Enabled = false
                end
            end)
            u192 = Lighting.ChildAdded:Connect(function(a1) -- Line: 660; upvalues: u189 (upval)
                if a1:IsA("DepthOfFieldEffect") and a1.Enabled then
                    u189[#u189 + 1] = a1
                    a1.Enabled = false
                end
            end)
        end

        u66.Enabled = not u66.Enabled
        v1 = u259

        for k, k2 in pairs(u158) do
            if v1[k.Name] then
                v1[k.Name] = 0
            end
        end
    end

    if u128 then
        if u161[a3.KeyCode] and a3.UserInputState == Enum.UserInputState.Begin then
            u195 = not u195

            if u195 then
                u196 = 20

                if u134 then
                    u197 = 0
                end

                u200 = findPlayerLockRootPart(0)
            end

            v1 = u259

            for k3, n in pairs(u161) do
                if v1[k3.Name] then
                    v1[k3.Name] = 0
                end
            end
        end

        if u164[a3.KeyCode] and a3.UserInputState == Enum.UserInputState.Begin then
            if u195 and #u198 > 0 then
                u200 = findPlayerLockRootPart(u259.T - u259.R)
            end

            v1 = u259

            for k4, m in pairs(u164) do
                if v1[k4.Name] then
                    v1[k4.Name] = 0
                end
            end
        end
    end

    if u140 then
        if u169[a3.keyCode] and a3.UserInputState == Enum.UserInputState.Begin then
            if u55 and u55.Parent then
                u55.Enabled = not u55.Enabled
            end

            v1 = u259

            for k5, i5 in pairs(u169) do
                if v1[k5.Name] then
                    v1[k5.Name] = 0
                end
            end
        end

        if u172[a3.keyCode] and a3.UserInputState == Enum.UserInputState.Begin then
            u201 = not u201

            if u68 then
                for k6, i6 in pairs((u68.getScreenGuis())) do
                    if i6.Parent and i6 ~= u55 then
                        i6.Enabled = u201
                    end
                end
            end

            v1 = u259

            for k7, i7 in pairs(u172) do
                if v1[k7.Name] then
                    v1[k7.Name] = 0
                end
            end
        end

        if u175[a3.keyCode] and a3.UserInputState == Enum.UserInputState.Begin then
            u202 = not u202
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, u202)

            v1 = u259

            for k8, i8 in pairs(u175) do
                if v1[k8.Name] then
                    v1[k8.Name] = 0
                end
            end
        end
    end

    return Enum.ContextActionResult.Sink
end

local function GpButton(a1, a2, a3)
    -- Line: 741
    -- upvalues: u254 (val), u104 (ref), u153 (val), handleDoubleTapReset (val)
    local Name = a3.KeyCode.Name
    u254[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1

    if u104 and u153[a3.KeyCode] and a3.UserInputState == Enum.UserInputState.Begin then
        handleDoubleTapReset(a3.KeyCode)
    end

    return Enum.ContextActionResult.Sink
end

local function MousePan(a1, a2, a3) -- Line: 753; upvalues: u299 (val)
    local Delta = a3.Delta
    u299.Delta = Vector2.new(-Delta.y, -Delta.x)

    return Enum.ContextActionResult.Sink
end

local function Thumb(a1, a2, a3) -- Line: 759; upvalues: u254 (val)
    u254[a3.KeyCode.Name] = a3.Position
    return Enum.ContextActionResult.Sink
end

local function Trigger(a1, a2, a3) -- Line: 764; upvalues: u254 (val)
    u254[a3.KeyCode.Name] = a3.Position.z
    return Enum.ContextActionResult.Sink
end

local function MouseWheel(a1, a2, a3) -- Line: 769; upvalues: u299 (val)
    u299[a3.UserInputType.Name] = -a3.Position.z
    return Enum.ContextActionResult.Sink
end

local function Zero(a1) -- Line: 774
    for k, v in pairs(a1) do
        a1[k] = v * 0
    end
end

function u242.StartCapture()
    -- Line: 780
    -- upvalues: u98 (ref), ContextActionService (val), Keypress (val), Value (val), GpButton (val), u104 (ref)
    -- upvalues: u110 (ref), u122 (ref), u128 (ref), u140 (ref), MousePan (val), MouseWheel (val), Trigger (val)
    -- upvalues: Thumb (val)
    if not u98 then
        ContextActionService:BindActionAtPriority("FreecamKeyboard", Keypress, false, Value, Enum.KeyCode.W, Enum.KeyCode.U, Enum.KeyCode.A, Enum.KeyCode.H, Enum.KeyCode.S, Enum.KeyCode.J, Enum.KeyCode.D, Enum.KeyCode.K, Enum.KeyCode.E, Enum.KeyCode.I, Enum.KeyCode.Q, Enum.KeyCode.Y, Enum.KeyCode.Up, Enum.KeyCode.Down)
    else
        ContextActionService:BindActionAtPriority("FreecamKeyboard", Keypress, false, Value, Enum.KeyCode.W, Enum.KeyCode.U, Enum.KeyCode.A, Enum.KeyCode.H, Enum.KeyCode.S, Enum.KeyCode.J, Enum.KeyCode.D, Enum.KeyCode.K, Enum.KeyCode.E, Enum.KeyCode.I, Enum.KeyCode.Q, Enum.KeyCode.Y)
        ContextActionService:BindActionAtPriority("FreecamKeyboardControlSpeed", Keypress, false, Value, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right)
        ContextActionService:BindActionAtPriority("FreecamGamepadControlSpeed", GpButton, false, Value, Enum.KeyCode.DPadUp, Enum.KeyCode.DPadDown, Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight)
    end

    if u104 then
        ContextActionService:BindActionAtPriority("FreecamKeyboardTiltControl", Keypress, false, Value, Enum.KeyCode.Z, Enum.KeyCode.C)
        ContextActionService:BindActionAtPriority("FreecamGamepadTiltControl", GpButton, false, Value, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
        ContextActionService:BindActionAtPriority("FreecamKeyboardTiltControlSpeed", Keypress, false, Value, Enum.KeyCode.Comma, Enum.KeyCode.Period)

        if u110 then
            ContextActionService:BindActionAtPriority("FreecamKeyboardSmoothnessControl", Keypress, false, Value, Enum.KeyCode.LeftBracket, Enum.KeyCode.RightBracket, Enum.KeyCode.Semicolon, Enum.KeyCode.Quote, Enum.KeyCode.V, Enum.KeyCode.B, Enum.KeyCode.N, Enum.KeyCode.M)
        end
    end

    if u122 then
        ContextActionService:BindActionAtPriority("FreecamKeyboardDoFToggle", Keypress, false, Value, Enum.KeyCode.BackSlash)
        ContextActionService:BindActionAtPriority("FreecamKeyboardDoFControls", Keypress, false, Value, Enum.KeyCode.Minus, Enum.KeyCode.Equals)
    end

    if u128 then
        ContextActionService:BindActionAtPriority("FreecamKeyboardPlayerLockToggle", Keypress, false, Value, Enum.KeyCode.Slash)
        ContextActionService:BindActionAtPriority("FreecamKeyboardPlayerLockSwitch", Keypress, false, Value, Enum.KeyCode.R, Enum.KeyCode.T)
    end

    if u140 then
        ContextActionService:BindActionAtPriority("FreecamKeyboardCustomGuiToggle", Keypress, false, Value, Enum.KeyCode.G)
        ContextActionService:BindActionAtPriority("FreecamKeyboardPlayerGuiToggle", Keypress, false, Value, Enum.KeyCode.X)
        ContextActionService:BindActionAtPriority("FreecamKeyboardLeaderboardToggle", Keypress, false, Value, Enum.KeyCode.L)
    end

    ContextActionService:BindActionAtPriority("FreecamMousePan", MousePan, false, Value, Enum.UserInputType.MouseMovement)
    ContextActionService:BindActionAtPriority("FreecamMouseWheel", MouseWheel, false, Value, Enum.UserInputType.MouseWheel)
    ContextActionService:BindActionAtPriority("FreecamGamepadButton", GpButton, false, Value, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonY)
    ContextActionService:BindActionAtPriority("FreecamGamepadTrigger", Trigger, false, Value, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2)
    ContextActionService:BindActionAtPriority("FreecamGamepadThumbstick", Thumb, false, Value, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2)
end

function u242.StopCapture()
    -- Line: 860
    -- upvalues: u140 (ref), u318 (ref), u98 (ref), u320 (ref), u104 (ref), u319 (ref), u254 (val), u259 (val)
    -- upvalues: u299 (val), ContextActionService (val), u110 (ref), u122 (ref), u128 (ref)
    if not u140 then
        u318 = 1

        if u98 then
            u320 = 1
        end

        if u104 then
            u319 = 1
        end
    end

    local v1 = u254

    for k, v in pairs(v1) do
        v1[k] = v * 0
    end

    v1 = u259

    for k2, i in pairs(v1) do
        v1[k2] = i * 0
    end

    v1 = u299

    for k3, j in pairs(v1) do
        v1[k3] = j * 0
    end

    ContextActionService:UnbindAction("FreecamKeyboard")

    if u98 then
        ContextActionService:UnbindAction("FreecamKeyboardControlSpeed")
        ContextActionService:UnbindAction("FreecamGamepadControlSpeed")
    end

    if u104 then
        ContextActionService:UnbindAction("FreecamKeyboardTiltControl")
        ContextActionService:UnbindAction("FreecamGamepadTiltControl")
        ContextActionService:UnbindAction("FreecamKeyboardTiltControlSpeed")

        if u110 then
            ContextActionService:UnbindAction("FreecamKeyboardSmoothnessControl")
        end
    end

    if u122 then
        ContextActionService:UnbindAction("FreecamKeyboardDoFToggle")
        ContextActionService:UnbindAction("FreecamKeyboardDoFControls")
    end

    if u128 then
        ContextActionService:UnbindAction("FreecamKeyboardPlayerLockToggle")
        ContextActionService:UnbindAction("FreecamKeyboardPlayerLockSwitch")
    end

    if u140 then
        ContextActionService:UnbindAction("FreecamKeyboardCustomGuiToggle")
        ContextActionService:UnbindAction("FreecamKeyboardPlayerGuiToggle")
        ContextActionService:UnbindAction("FreecamKeyboardLeaderboardToggle")
    end

    ContextActionService:UnbindAction("FreecamMousePan")
    ContextActionService:UnbindAction("FreecamMouseWheel")
    ContextActionService:UnbindAction("FreecamGamepadButton")
    ContextActionService:UnbindAction("FreecamGamepadTrigger")
    ContextActionService:UnbindAction("FreecamGamepadThumbstick")
end

function u242.getNavSpeed() -- Line: 906; upvalues: u318 (ref)
    return u318
end

function u242.getFovSpeed() -- Line: 910; upvalues: u320 (ref)
    return u320
end

function u242.getRollSpeed() -- Line: 914; upvalues: u319 (ref)
    return u319
end

local function StepFreecam(a1)
    -- Line: 922
    -- upvalues: u110 (ref), u242 (val), u122 (ref), u66 (ref), u225 (val), u231 (val), u236 (val), u104 (ref)
    -- upvalues: u241 (val), u218 (ref), rad (val), tan (val), sqrt (val), clamp (val), u182 (val), u217 (ref)
    -- upvalues: u210 (ref), u128 (ref), u195 (ref), u200 (ref), u196 (ref), u197 (ref), u140 (ref), u67 (ref)
    -- upvalues: u55 (ref), u183 (ref), u184 (ref), u185 (ref), u186 (ref), u98 (ref), u198 (ref), u199 (ref)
    -- upvalues: CurrentCamera (ref)
    local v1, v2, v3

    if u110 then
        u242.SpringControl(a1)
    end

    if u122 and u66 and u66.Parent then
        u242.DoF(a1)
    end

    local v4 = u225:Update(a1, (u242.Vel(a1)))
    local v5 = u231:Update(a1, (u242.Pan(a1)))
    local v6 = u236:Update(a1, (u242.Fov(a1)))
    local v7 = nil

    if u104 then
        v7 = u241:Update(a1, (u242.Roll(a1)))
    end

    local v8 = sqrt(0.7002075382097097 / tan((rad(u218 / 2))))
    u218 = clamp(u218 + v6 * 300 * (a1 / v8), 1, 120)

    if not u104 then
        u217 = u217 + v5 * u182 * (a1 / v8)
        u217 = Vector2.new(clamp(u217.x, -1.5707963267948966, 1.5707963267948966), u217.y % 6.283185307179586)
        v1 = (CFrame.new(u210)) * CFrame.fromOrientation(u217.x, u217.y, 0)
            * CFrame.new(v4 * Vector3.new(64, 64, 64) * a1)
    else
        v2 = v5 * u182 * (a1 / v8)
        u217 = u217 + Vector3.new(v2.X, v2.Y, v7 * -1.5707963267948966 * (a1 / v8))
        u217 = if not u110 then
            Vector3.new(clamp(u217.x, -1.5707963267948966, 1.5707963267948966), u217.y % 6.283185307179586, u217.z)
        else
            Vector3.new(u217.x % 6.283185307179586, u217.y % 6.283185307179586, u217.z % 6.283185307179586)
        v1 = (CFrame.new(u210))
            * CFrame.fromOrientation(u217.x, u217.y, u217.z)
            * CFrame.new(v4 * Vector3.new(64, 64, 64) * a1)
    end

    if u128 and u195 and u200 then
        v2 = v4.Z * 64 * a1
        v3 = v4.Y * 64 * a1
        u196 = clamp(u196 + v2, 5, 50)
        u197 = clamp(u197 + v3, -10, 10)
        local new_2 = CFrame.new
        local v9 = u197
        v1 = (new_2(u200.Position + Vector3.new(0, v9, 0)))
            * (if not u104 then
                CFrame.fromOrientation(u217.x, u217.y, 0)
            else
                CFrame.fromOrientation(u217.x, u217.y, u217.z))
            * CFrame.new(0, 0, u196)
    end

    if u140 and u67 and u67.Parent and u55 and u55.Parent and u55.Enabled then
        v2 = ""

        if a1 > 0 then
            v3 = (v1.p - u210) / a1
            v2 = v2
                .. string.format("Velocity: (%.1f, %.1f, %.1f)\n", v3.X, v3.Y, v3.Z)
        end

        v2 = v2 .. string.format("FOV: %.1f\n", u218)

        if u104 then
            v2 = v2 .. string.format("Tilt: %.1f°\n", (math.deg(u217.z)))
        end

        if u110 then
            v2 = (((v2 .. string.format("Stiffness (Vel): %.1f\n", u183))
                .. string.format("Stiffness (Pan): %.1f\n", u184))
                .. string.format("Stiffness (FOV): %.1f\n", u185))
                .. string.format("Stiffness (Roll): %.1f\n", u186)
        end

        if u98 then
            v2 = ((v2 .. string.format("Movement Speed: %.1f\n", u242.getNavSpeed()))
                .. string.format("Zoom Speed: %.1f\n", u242.getFovSpeed()))
                .. string.format("Tilt Speed: %.1f\n", u242.getRollSpeed())
        end

        if u122 then
            v2 = if not u66 then
                v2 .. string.format("Custom Depth Of Field: Off\n")
            else
                if not u66.Parent then
                    v2 .. string.format("Custom Depth Of Field: Off\n")
                else
                    if not u66.Enabled then
                        v2 .. string.format("Custom Depth Of Field: Off\n")
                    else
                        ((((v2 .. string.format("Custom Depth Of Field: On\n"))
                            .. string.format("Custom Depth Of Field Near Intensity: %.1f\n", u66.NearIntensity))
                            .. string.format("Custom Depth Of Field Far Intensity: %.1f\n", u66.FarIntensity))
                            .. string.format("Custom Depth Of Field Focus Distance: %.1f\n", u66.FocusDistance))
                            .. string.format("Custom Depth Of Field Focus Radius: %.1f\n", u66.InFocusRadius)
        end

        if u128 then
            v2 = if not u195 then
                v2 .. string.format("Player Lock: Off\n")
            else
                if not (#u198 > 0) then
                    v2 .. string.format("Player Lock: Off\n")
                else
                    v2 .. string.format("Player Lock: %s\n", u198[u199].Name)
        end

        u67.Text = v2
    end

    u210 = v1.p
    CurrentCamera.CFrame = v1
    CurrentCamera.Focus = v1
    CurrentCamera.FieldOfView = u218
end

local function CheckMouseLockAvailability() -- Line: 1038; upvalues: Players (val), GameSettings (val)
    local DevEnableMouseLock = Players.LocalPlayer.DevEnableMouseLock
    local v1 = Players.LocalPlayer.DevComputerMovementMode
        == Enum.DevComputerMovementMode.Scriptable
    local v2 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
    local v3 = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove

    return DevEnableMouseLock and v2 and not v3 and not v1
end

u68 = {}
local u401 = nil
local u402 = nil
local u403 = nil
local u404 = nil
local u405 = nil
local u406 = nil
local u407 = {}
local u408 = {Backpack = true, Chat = true, Health = true, PlayerList = true}
local u409 = {BadgesNotificationsActive = true, PointsNotificationsActive = true}

function u68.Push()
    -- Line: 1071
    -- upvalues: u408 (val), StarterGui (val), u409 (val), LocalPlayer (ref), u407 (ref), u92 (ref), u190 (ref)
    -- upvalues: u140 (ref), u201 (ref), u406 (ref), CurrentCamera (ref), u403 (ref), u405 (ref), u404 (ref), u402 (ref)
    -- upvalues: UserInputService (val), u74 (ref), Players (val), GameSettings (val), u401 (ref)
    local v1

    for k in pairs(u408) do
        v1 = Enum.CoreGuiType[k]
        u408[k] = (StarterGui:GetCoreGuiEnabled(v1))

        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k], false)
    end

    for k2 in pairs(u409) do
        u409[k2] = (StarterGui:GetCore(k2))
        StarterGui:SetCore(k2, false)
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for k3, v in pairs(PlayerGui:GetChildren()) do
            if v:IsA("ScreenGui") and v.Enabled then
                u407[#u407 + 1] = v
                v.Enabled = false
            end
        end

        if u92 then
            u190 = PlayerGui.ChildAdded:Connect(function(a1)
                -- Line: 1089
                -- upvalues: u407 (upval), u140 (upval), u201 (upval)
                if a1:IsA("ScreenGui") and a1.Enabled then
                    u407[#u407 + 1] = a1

                    if u140 then
                        a1.Enabled = u201
                        return
                    end

                    a1.Enabled = false
                end
            end)
        end
    end

    u406 = CurrentCamera.FieldOfView
    CurrentCamera.FieldOfView = 70
    u403 = CurrentCamera.CameraType
    CurrentCamera.CameraType = Enum.CameraType.Custom
    u405 = CurrentCamera.CFrame
    u404 = CurrentCamera.Focus
    u402 = UserInputService.MouseIconEnabled
    UserInputService.MouseIconEnabled = false

    if not u74 then
        u401 = UserInputService.MouseBehavior
    else
        local DevEnableMouseLock = Players.LocalPlayer.DevEnableMouseLock
        local v2 = Players.LocalPlayer.DevComputerMovementMode
            == Enum.DevComputerMovementMode.Scriptable
        local v3 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
        local v4 = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
        u401 = if not DevEnableMouseLock or not v3 or v4 or v2 then
            UserInputService.MouseBehavior
        else
            Enum.MouseBehavior.Default
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end

function u68.Pop()
    -- Line: 1123
    -- upvalues: u408 (val), StarterGui (val), u409 (val), u407 (ref), u140 (ref), u55 (ref), u92 (ref), u190 (ref)
    -- upvalues: CurrentCamera (ref), u406 (ref), u403 (ref), u405 (ref), u404 (ref), UserInputService (val), u402 (ref)
    -- upvalues: u401 (ref)
    for k, v in pairs(u408) do
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k], v)
    end

    for k2, i in pairs(u409) do
        StarterGui:SetCore(k2, i)
    end

    for k3, j in pairs(u407) do
        if not u140 then
            if j.Parent then
                j.Enabled = true
            end
        elseif j.Parent and j ~= u55 then
            j.Enabled = true
        end
    end

    if u92 then
        if u190 then
            u190:Disconnect()

            u190 = nil
        end

        u407 = {}
    end

    CurrentCamera.FieldOfView = u406
    u406 = nil
    CurrentCamera.CameraType = u403
    u403 = nil
    CurrentCamera.CFrame = u405
    u405 = nil
    CurrentCamera.Focus = u404
    u404 = nil
    UserInputService.MouseIconEnabled = u402
    u402 = nil
    UserInputService.MouseBehavior = u401
    u401 = nil
end

function u68.getScreenGuis() -- Line: 1169; upvalues: u407 (ref)
    return u407
end

local function removePlayerFromList(a1) -- Line: 1174; upvalues: u198 (ref), u199 (ref), u195 (ref)
    local v1

    for i, v in ipairs(u198) do
        if v == a1 then
            table.remove(u198, i)

            if u199 == i and u195 then
                u195 = false
                u199 = 1
            end

            if i < u199 then
                u199 = u199 - 1
            end

            v1 = u199

            if not (#u198 < v1) and not (u199 < 1) then
                break
            end

            u199 = 1

            return
        end
    end
end

local function initializePlayerList()
    -- Line: 1198
    -- upvalues: u198 (ref), Players (val), LocalPlayer (ref), u199 (ref), u193 (ref), u194 (ref)
    -- upvalues: removePlayerFromList (val)
    u198 = Players:GetPlayers()

    for i, v in ipairs(u198) do
        if v == LocalPlayer then
            u199 = i
            break
        end
    end

    u193 = Players.PlayerAdded:Connect(function(a1) -- Line: 1208; upvalues: u198 (upval)
        table.insert(u198, a1)
    end)
    u194 = Players.PlayerRemoving:Connect(removePlayerFromList)
end

local function StartFreecam()
    -- Line: 1215
    -- upvalues: u128 (ref), initializePlayerList (val), u116 (ref), u80 (ref), CurrentCamera (ref), u104 (ref)
    -- upvalues: u217 (ref), u210 (ref), u218 (ref), u225 (val), u231 (val), u236 (val), u241 (val), u140 (ref)
    -- upvalues: u110 (ref), u183 (ref), u184 (ref), u185 (ref), u186 (ref), u54 (ref), LocalPlayer (ref), u55 (ref)
    -- upvalues: u67 (ref), u68 (ref), u122 (ref), u66 (ref), RunService (val), StepFreecam (val), u242 (val)
    if u128 then
        initializePlayerList()
    end

    if not u116 and u80 then
        script:SetAttribute("FreecamEnabled", true)
    end

    local CFrame_2 = CurrentCamera.CFrame
    u217 = if not u104 then
        Vector2.new(CFrame_2:toEulerAnglesYXZ())
    else
        Vector3.new((CFrame_2:toEulerAnglesYXZ()))
    u210 = CFrame_2.p
    u218 = CurrentCamera.FieldOfView

    u225:Reset((Vector3.new()))
    u231:Reset((Vector2.new()))
    u236:Reset(0)

    if u104 then
        u241:Reset(0)
    end

    if not u140 and u110 then
        u183 = 1.5
        u184 = 1
        u185 = 4
        u186 = 1
    end

    if u140 then
        u54 = LocalPlayer:WaitForChild("PlayerGui")
        u55 = u54:WaitForChild("Freecam")

        if not u67 or not u67.Parent then
            u67 = Instance.new("TextLabel")
            u67.Name = "FreecamCustomGui"
            u67.TextColor3 = Color3.new(1, 1, 1)
            u67.Font = Enum.Font.SourceSansBold
            u67.TextSize = 20
            u67.TextStrokeTransparency = 0
            u67.BackgroundTransparency = 1
            u67.TextWrapped = true
            u67.TextXAlignment = Enum.TextXAlignment.Right
            u67.AutomaticSize = Enum.AutomaticSize.Y
            u67.AnchorPoint = Vector2.new(1, 1)
            u67.Position = UDim2.new(1, -10, 1, -10)
            u67.Size = UDim2.new(0, 400, 0, 0)
            u67.Parent = u55
        end
    end

    u68.Push()

    if u122 then
        if not u66 or not u66.Parent then
            u66 = Instance.new("DepthOfFieldEffect")
            u66.Enabled = false
            u66.Name = "FreecamDepthOfField"
            u66.Parent = CurrentCamera
        end
    end

    RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
    u242.StartCapture()
end

local function StopFreecam()
    -- Line: 1287
    -- upvalues: u116 (ref), u80 (ref), u128 (ref), u193 (ref), u194 (ref), u195 (ref), u199 (ref), u198 (ref)
    -- upvalues: u122 (ref), u66 (ref), u189 (ref), u191 (ref), u192 (ref), u140 (ref), u55 (ref), u201 (ref)
    -- upvalues: u202 (ref), u242 (val), RunService (val), u68 (ref)
    if not u116 and u80 then
        script:SetAttribute("FreecamEnabled", false)
    end

    if u128 then
        if u193 then
            u193:Disconnect()

            u193 = nil
        end

        if u194 then
            u194:Disconnect()

            u194 = nil
        end

        u195 = false
        u199 = 1
        u198 = {}
    end

    if u122 and u66 and u66.Parent then
        if u66.Enabled then
            for i, v in ipairs(u189) do
                if v.Parent then
                    v.Enabled = true
                end
            end

            if u191 then
                u191:Disconnect()

                u191 = nil
            end

            if u192 then
                u192:Disconnect()

                u192 = nil
            end

            u189 = {}
        end

        u66.Enabled = false
    end

    if u140 then
        if u55 and u55.Parent then
            u55.Enabled = false
        end

        u201 = false
        u202 = false
    end

    u242.StopCapture()
    RunService:UnbindFromRenderStep("Freecam")
    u68.Pop()
end

local u429 = false

local function ToggleFreecam() -- Line: 1348; upvalues: u429 (ref), StopFreecam (val), StartFreecam (val), u116 (ref)
    if not u429 then
        StartFreecam()
    else
        StopFreecam()
    end

    u429 = not u429

    if u116 then
        script:SetAttribute("FreecamEnabled", u429)
    end
end

local function CheckMacro(a1)
    -- Line: 1360
    -- upvalues: UserInputService (val), u429 (ref), StopFreecam (val), StartFreecam (val), u116 (ref)
    local v1 = #a1 - 1

    for i = 1, v1 do
        if not UserInputService:IsKeyDown(a1[i]) then
            return
        end
    end

    if not u429 then
        StartFreecam()
    else
        StopFreecam()
    end

    u429 = not u429

    if u116 then
        script:SetAttribute("FreecamEnabled", u429)
    end
end

ContextActionService:BindActionAtPriority(
    "FreecamToggle",
    function(a1, a2, a3) -- Line: 1369; upvalues: u145 (val), CheckMacro (val)
        if a2 == Enum.UserInputState.Begin and a3.KeyCode == u145[#u145] then
            CheckMacro(u145)
        end

        return Enum.ContextActionResult.Pass
    end,
    false,
    Value_2,
    u145[#u145]
)

if u116 or u80 then
    script:SetAttribute("FreecamEnabled", u429)

    ;(script:GetAttributeChangedSignal("FreecamEnabled")):Connect(function()
        -- Line: 1382
        -- upvalues: u429 (ref), StartFreecam (val), StopFreecam (val)
        local Attribute = script:GetAttribute("FreecamEnabled")

        if typeof(Attribute) ~= "boolean" then
            script:SetAttribute("FreecamEnabled", u429)
            return
        end

        if Attribute ~= u429 then
            if Attribute then
                StartFreecam()

                u429 = true

                return
            end

            StopFreecam()

            u429 = false
        end
    end)
end

return {}
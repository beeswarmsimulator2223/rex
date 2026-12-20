-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.CameraInput
-- Decompile time: 30.10 ms

local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local LocalPlayer = Players.LocalPlayer
local Value = Enum.ContextActionPriority.Default.Value
local u33 = Vector2.new(1, 0.77) * 0.008726646259971648
local u38 = Vector2.new(1, 0.77) * 0.12217304763960307
local u43 = Vector2.new(1, 0.66) * 0.017453292519943295
local u48 = Vector2.new(1, 0.77) * 0.06981317007977318
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")
local Event = BindableEvent.Event
local Event_2 = BindableEvent_2.Event

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 31; upvalues: BindableEvent (val)
    if not a2 and a1.UserInputType == Enum.UserInputType.MouseButton2 then
        BindableEvent:Fire()
    end
end)

UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 37; upvalues: BindableEvent_2 (val)
    if a1.UserInputType == Enum.UserInputType.MouseButton2 then
        BindableEvent_2:Fire()
    end
end)

local function thumbstickCurve(a1) -- Line: 48
    local v1 = ((math.exp(((math.abs(a1)) - 0.1) / 0.9 * 2)) - 1) / 6.38905609893065
    return (math.sign(a1)) * math.clamp(v1, 0, 1)
end

local function adjustTouchPitchSensitivity(a1) -- Line: 58; types: a1: userdata
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return a1
    end

    local v1 = CurrentCamera.CFrame:ToEulerAnglesYXZ()

    if 0 <= a1.Y * v1 then
        return a1
    end

    v1 = (1 - ((math.abs(v1)) * 2 / 3.141592653589793) ^ 0.75) * 0.75 + 0.25

    return Vector2.new(1, v1) * a1
end

local function isInDynamicThumbstickArea(a1) -- Line: 79; upvalues: LocalPlayer (val); types: a1: vector
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local TouchGui = PlayerGui and PlayerGui:FindFirstChild("TouchGui")
    local v1 = TouchGui and TouchGui:FindFirstChild("TouchControlFrame")
    local DynamicThumbstickFrame = v1 and v1:FindFirstChild("DynamicThumbstickFrame")

    if not DynamicThumbstickFrame or not TouchGui.Enabled then
        return false
    end

    local AbsolutePosition = DynamicThumbstickFrame.AbsolutePosition
    v1 = AbsolutePosition + DynamicThumbstickFrame.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= a1.X then
        v2 = false

        if AbsolutePosition.Y <= a1.Y then
            v2 = false

            if a1.X <= v1.X then
                v2 = a1.Y <= v1.Y
            end
        end
    end

    return v2
end

local u73 = 0.016666666666666666

RunService.Stepped:Connect(function(a1, a2) -- Line: 104; upvalues: u73 (ref)
    u73 = a2
end)

local v1 = {}
local u80 = {}
local u81 = 0

local function incPanInputCount() -- Line: 114; upvalues: u81 (ref)
    u81 = math.max(0, u81 + 1)
end

local function decPanInputCount() -- Line: 118; upvalues: u81 (ref)
    u81 = math.max(0, u81 - 1)
end

local u84 = {}
u84.Thumbstick2 = Vector2.new()
local u87 = {Left = 0, Right = 0, I = 0, O = 0}
local u88 = {Wheel = 0, Pinch = 0}
u88.Movement = Vector2.new()
u88.Pan = Vector2.new()
local u93 = {Pinch = 0}
u93.Move = Vector2.new()
local BindableEvent_3 = Instance.new("BindableEvent")
v1.gamepadZoomPress = BindableEvent_3.Event
local u100 = nil

local function getGyroDelta() -- Line: 147; upvalues: u100 (ref)
    if u100 == nil then
        local VehicleModuleScripts = game.ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
        local GyroAim = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("GyroAim")

        if not GyroAim then
            return Vector2.zero
        end

        local success, err = pcall(require, GyroAim)
        u100 = success and err or false
    end

    if u100 == false then
        return Vector2.zero
    end

    return u100.getDelta()
end

function v1.getRotationActivated() -- Line: 163; upvalues: u81 (ref), u84 (val)
    local v1 = true

    if not (u81 > 0) then
        v1 = 0 < u84.Thumbstick2.Magnitude
    end

    return v1
end

function v1.getRotation(a1)
    -- Line: 167
    -- upvalues: UserGameSettings (val), u87 (val), u73 (ref), u84 (val), u88 (val), adjustTouchPitchSensitivity (val)
    -- upvalues: u93 (val), u48 (val), u33 (val), u38 (val), u43 (val), UserInputService (val), getGyroDelta (val)
    -- types: a1: boolean?
    local v1 = Vector2.new(1, UserGameSettings:GetCameraYInvertValue())
    local v2 = (Vector2.new(u87.Right - u87.Left, 0)) * u73
    local Thumbstick2 = u84.Thumbstick2
    local Movement = u88.Movement
    local Pan = u88.Pan
    local v3 = adjustTouchPitchSensitivity(u93.Move)

    if a1 then
        v2 = Vector2.new()
    end

    local v4 = v2 * 2.0943951023931953 + Thumbstick2 * u48 + Movement * u33 + Pan * u38
        + v3 * u43
    local zero = Vector2.zero

    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        local v5 = getGyroDelta()
        zero = Vector2.new(v5.X, -v5.Y)
    end

    return v4 * v1 + zero
end

function v1.getZoomDelta() -- Line: 196; upvalues: u87 (val), u88 (val), u93 (val)
    local v1 = u87.O - u87.I
    local v2 = -u88.Wheel + u88.Pinch
    local v3 = -u93.Pinch

    return v1 * 0.1 + v2 * 1 + v3 * 0.04
end

local function thumbstick(a1, a2, a3) -- Line: 204; upvalues: u84 (val), thumbstickCurve (ref)
    local Position = a3.Position
    u84[a3.KeyCode.Name] = (Vector2.new(thumbstickCurve(Position.X), -thumbstickCurve(Position.Y)))
end

local function mouseMovement(a1) -- Line: 209; upvalues: u88 (val)
    local Delta = a1.Delta
    u88.Movement = Vector2.new(Delta.X, Delta.Y)
end

local function mouseWheel(a1, a2, a3) -- Line: 214; upvalues: u88 (val)
    u88.Wheel = a3.Position.Z
    return Enum.ContextActionResult.Pass
end

local function keypress(a1, a2, a3) -- Line: 219; upvalues: u87 (val)
    local Name = a3.KeyCode.Name
    u87[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1
end

local function gamepadZoomPress(a1, a2, a3) -- Line: 223; upvalues: BindableEvent_3 (val)
    if a2 == Enum.UserInputState.Begin then
        BindableEvent_3:Fire()
    end
end

local function resetInputDevices() -- Line: 229; upvalues: u84 (val), u87 (val), u88 (val), u93 (val)
    for k, v in pairs({u84, u87, u88, u93}) do
        for k2, i in pairs(v) do
            if type(i) ~= "boolean" then
                v[k2] = v[k2] * 0
            else
                v[k2] = false
            end
        end
    end
end

local u115 = {}
local u116 = nil
local u117 = nil

local function touchBegan(a1, a2)
    -- Line: 252
    -- upvalues: u116 (ref), isInDynamicThumbstickArea (val), u81 (ref), u115 (ref)
    -- types: a1: userdata, a2: boolean
    assert(a1.UserInputType == Enum.UserInputType.Touch)
    assert(a1.UserInputState == Enum.UserInputState.Begin)

    if u116 == nil and isInDynamicThumbstickArea(a1.Position) and not a2 then
        u116 = a1
        return
    end

    if not a2 then
        u81 = math.max(0, u81 + 1)
    end

    u115[a1] = a2
end

local function touchEnded(a1, a2)
    -- Line: 269
    -- upvalues: u116 (ref), u115 (ref), u117 (ref), u81 (ref)
    -- types: a1: userdata, a2: boolean
    assert(a1.UserInputType == Enum.UserInputType.Touch)
    assert(a1.UserInputState == Enum.UserInputState.End)

    if a1 == u116 then
        u116 = nil
    end

    if u115[a1] == false then
        u117 = nil
        u81 = math.max(0, u81 - 1)
    end

    u115[a1] = nil
end

local function touchChanged(a1, a2) -- Line: 285; upvalues: u116 (ref), u115 (ref), u93 (val), u117 (ref)
    assert(a1.UserInputType == Enum.UserInputType.Touch)
    assert(a1.UserInputState == Enum.UserInputState.Change)

    if a1 == u116 then
        return
    end

    if u115[a1] == nil then
        u115[a1] = a2
    end

    local v1 = {}

    for k, v in pairs(u115) do
        if not v then
            table.insert(v1, k)
        end
    end

    if #v1 == 1 and u115[a1] == false then
        local Delta = a1.Delta
        u93.Move = u93.Move + Vector2.new(Delta.X, Delta.Y)
    end

    if #v1 ~= 2 then
        u117 = nil
        return
    end

    local Magnitude = (v1[1].Position - v1[2].Position).Magnitude

    if u117 then
        u93.Pinch = u93.Pinch + (Magnitude - u117)
    end

    u117 = Magnitude
end

local function resetTouchState() -- Line: 324; upvalues: u115 (ref), u116 (ref), u117 (ref)
    u115 = {}
    u116 = nil
    u117 = nil
end

local function pointerAction(a1, a2, a3, a4) -- Line: 331; upvalues: u88 (val)
    if not a4 then
        u88.Wheel = a1
        u88.Pan = a2
        u88.Pinch = -a3
    end
end

local function inputBegan(a1, a2) -- Line: 339; upvalues: touchBegan (ref), u81 (ref)
    if a1.UserInputType == Enum.UserInputType.Touch then
        touchBegan(a1, a2)
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton2 and not a2 then
        u81 = math.max(0, u81 + 1)
    end
end

local function inputChanged(a1, a2) -- Line: 348; upvalues: touchChanged (ref), u88 (val)
    if a1.UserInputType == Enum.UserInputType.Touch then
        touchChanged(a1, a2)
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = a1.Delta
        u88.Movement = Vector2.new(Delta.X, Delta.Y)
    end
end

local function inputEnded(a1, a2) -- Line: 357; upvalues: touchEnded (ref), u81 (ref)
    if a1.UserInputType == Enum.UserInputType.Touch then
        touchEnded(a1, a2)
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton2 then
        u81 = math.max(0, u81 - 1)
    end
end

local u126 = false

function v1.setInputEnabled(a1)
    -- Line: 368
    -- upvalues: u126 (ref), resetInputDevices (val), resetTouchState (ref), ContextActionService (val)
    -- upvalues: thumbstick (val), Value (val), keypress (val), gamepadZoomPress (val), u80 (ref)
    -- upvalues: UserInputService (val), inputBegan (val), inputChanged (val), inputEnded (val), pointerAction (val)
    if u126 == a1 then
        return
    end

    resetInputDevices()
    resetTouchState()

    if a1 then
        ContextActionService:BindActionAtPriority("RbxCameraThumbstick", thumbstick, false, Value, Enum.KeyCode.Thumbstick2)
        ContextActionService:BindActionAtPriority("RbxCameraKeypress", keypress, false, Value, Enum.KeyCode.Left, Enum.KeyCode.Right, Enum.KeyCode.I, Enum.KeyCode.O)
        ContextActionService:BindAction("RbxCameraGamepadZoom", gamepadZoomPress, false, Enum.KeyCode.ButtonR3)
        table.insert(u80, (UserInputService.InputBegan:Connect(inputBegan)))
        table.insert(u80, (UserInputService.InputChanged:Connect(inputChanged)))
        table.insert(u80, (UserInputService.InputEnded:Connect(inputEnded)))
        table.insert(u80, (UserInputService.PointerAction:Connect(pointerAction)))

        return
    end

    ContextActionService:UnbindAction("RbxCameraThumbstick")
    ContextActionService:UnbindAction("RbxCameraMouseMove")
    ContextActionService:UnbindAction("RbxCameraMouseWheel")
    ContextActionService:UnbindAction("RbxCameraKeypress")

    for k, v in pairs(u80) do
        v:Disconnect()
    end

    u80 = {}
end

function v1.getInputEnabled() -- Line: 422; upvalues: u126 (ref)
    return u126
end

function v1.resetInputForFrameEnd() -- Line: 426; upvalues: u88 (val), u93 (val)
    u88.Movement = Vector2.new()
    u93.Move = Vector2.new()
    u93.Pinch = 0
    u88.Wheel = 0
    u88.Pan = Vector2.new()
    u88.Pinch = 0
end

UserInputService.WindowFocused:Connect(resetInputDevices)
UserInputService.WindowFocusReleased:Connect(resetInputDevices)

local u140 = false
local u141 = false
local u142 = 0

function v1.getHoldPan() -- Line: 446; upvalues: u140 (ref)
    return u140
end

function v1.getTogglePan() -- Line: 450; upvalues: u141 (ref)
    return u141
end

function v1.getPanning() -- Line: 454; upvalues: u141 (ref), u140 (ref)
    return u141 or u140
end

function v1.setTogglePan(a1) -- Line: 458; upvalues: u141 (ref); types: a1: boolean
    u141 = a1
end

local u147 = false
local u148 = nil
local u149 = nil

function v1.enableCameraToggleInput()
    -- Line: 466
    -- upvalues: u147 (ref), u140 (ref), u141 (ref), u148 (ref), u149 (ref), Event (ref), u142 (ref), Event_2 (ref)
    -- upvalues: UserInputService (val)
    if u147 then
        return
    end

    u147 = true
    u140 = false
    u141 = false

    if u148 then
        u148:Disconnect()
    end

    if u149 then
        u149:Disconnect()
    end

    u148 = Event:Connect(function() -- Line: 483; upvalues: u140 (upval), u142 (upval)
        u140 = true
        u142 = tick()
    end)
    u149 = Event_2:Connect(function()
        -- Line: 488
        -- upvalues: u140 (upval), u142 (upval), u141 (upval), UserInputService (upval)
        u140 = false

        if tick() - u142 < 0.3 then
            if u141 or UserInputService:GetMouseDelta().Magnitude < 2 then
                u141 = not u141
            end
        end
    end)
end

function v1.disableCameraToggleInput() -- Line: 496; upvalues: u147 (ref), u148 (ref), u149 (ref)
    if not u147 then
        return
    end

    u147 = false

    if u148 then
        u148:Disconnect()

        u148 = nil
    end

    if u149 then
        u149:Disconnect()

        u149 = nil
    end
end

return v1
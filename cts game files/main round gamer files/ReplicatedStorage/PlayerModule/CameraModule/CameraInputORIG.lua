-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.CameraInputORIG
-- Decompile time: 29.72 ms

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

function v1.getRotationActivated() -- Line: 146; upvalues: u81 (ref), u84 (val)
    local v1 = true

    if not (u81 > 0) then
        v1 = 0 < u84.Thumbstick2.Magnitude
    end

    return v1
end

function v1.getRotation(a1)
    -- Line: 150
    -- upvalues: UserGameSettings (val), u87 (val), u73 (ref), u84 (val), u88 (val), adjustTouchPitchSensitivity (val)
    -- upvalues: u93 (val), u48 (val), u33 (val), u38 (val), u43 (val)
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

    return (v2 * 2.0943951023931953 + Thumbstick2 * u48 + Movement * u33 + Pan * u38
        + v3 * u43)
        * v1
end

function v1.getZoomDelta() -- Line: 173; upvalues: u87 (val), u88 (val), u93 (val)
    local v1 = u87.O - u87.I
    local v2 = -u88.Wheel + u88.Pinch
    local v3 = -u93.Pinch

    return v1 * 0.1 + v2 * 1 + v3 * 0.04
end

local function thumbstick(a1, a2, a3) -- Line: 181; upvalues: u84 (val), thumbstickCurve (ref)
    local Position = a3.Position
    u84[a3.KeyCode.Name] = (Vector2.new(thumbstickCurve(Position.X), -thumbstickCurve(Position.Y)))
end

local function mouseMovement(a1) -- Line: 186; upvalues: u88 (val)
    local Delta = a1.Delta
    u88.Movement = Vector2.new(Delta.X, Delta.Y)
end

local function mouseWheel(a1, a2, a3) -- Line: 191; upvalues: u88 (val)
    u88.Wheel = a3.Position.Z
    return Enum.ContextActionResult.Pass
end

local function keypress(a1, a2, a3) -- Line: 196; upvalues: u87 (val)
    local Name = a3.KeyCode.Name
    u87[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1
end

local function gamepadZoomPress(a1, a2, a3) -- Line: 200; upvalues: BindableEvent_3 (val)
    if a2 == Enum.UserInputState.Begin then
        BindableEvent_3:Fire()
    end
end

local function resetInputDevices() -- Line: 206; upvalues: u84 (val), u87 (val), u88 (val), u93 (val)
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

local u113 = {}
local u114 = nil
local u115 = nil

local function touchBegan(a1, a2)
    -- Line: 229
    -- upvalues: u114 (ref), isInDynamicThumbstickArea (val), u81 (ref), u113 (ref)
    -- types: a1: userdata, a2: boolean
    assert(a1.UserInputType == Enum.UserInputType.Touch)
    assert(a1.UserInputState == Enum.UserInputState.Begin)

    if u114 == nil and isInDynamicThumbstickArea(a1.Position) and not a2 then
        u114 = a1
        return
    end

    if not a2 then
        u81 = math.max(0, u81 + 1)
    end

    u113[a1] = a2
end

local function touchEnded(a1, a2)
    -- Line: 246
    -- upvalues: u114 (ref), u113 (ref), u115 (ref), u81 (ref)
    -- types: a1: userdata, a2: boolean
    assert(a1.UserInputType == Enum.UserInputType.Touch)
    assert(a1.UserInputState == Enum.UserInputState.End)

    if a1 == u114 then
        u114 = nil
    end

    if u113[a1] == false then
        u115 = nil
        u81 = math.max(0, u81 - 1)
    end

    u113[a1] = nil
end

local function touchChanged(a1, a2) -- Line: 262; upvalues: u114 (ref), u113 (ref), u93 (val), u115 (ref)
    assert(a1.UserInputType == Enum.UserInputType.Touch)
    assert(a1.UserInputState == Enum.UserInputState.Change)

    if a1 == u114 then
        return
    end

    if u113[a1] == nil then
        u113[a1] = a2
    end

    local v1 = {}

    for k, v in pairs(u113) do
        if not v then
            table.insert(v1, k)
        end
    end

    if #v1 == 1 and u113[a1] == false then
        local Delta = a1.Delta
        u93.Move = u93.Move + Vector2.new(Delta.X, Delta.Y)
    end

    if #v1 ~= 2 then
        u115 = nil
        return
    end

    local Magnitude = (v1[1].Position - v1[2].Position).Magnitude

    if u115 then
        u93.Pinch = u93.Pinch + (Magnitude - u115)
    end

    u115 = Magnitude
end

local function resetTouchState() -- Line: 301; upvalues: u113 (ref), u114 (ref), u115 (ref)
    u113 = {}
    u114 = nil
    u115 = nil
end

local function pointerAction(a1, a2, a3, a4) -- Line: 308; upvalues: u88 (val)
    if not a4 then
        u88.Wheel = a1
        u88.Pan = a2
        u88.Pinch = -a3
    end
end

local function inputBegan(a1, a2) -- Line: 316; upvalues: touchBegan (ref), u81 (ref)
    if a1.UserInputType == Enum.UserInputType.Touch then
        touchBegan(a1, a2)
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton2 and not a2 then
        u81 = math.max(0, u81 + 1)
    end
end

local function inputChanged(a1, a2) -- Line: 325; upvalues: touchChanged (ref), u88 (val)
    if a1.UserInputType == Enum.UserInputType.Touch then
        touchChanged(a1, a2)
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = a1.Delta
        u88.Movement = Vector2.new(Delta.X, Delta.Y)
    end
end

local function inputEnded(a1, a2) -- Line: 334; upvalues: touchEnded (ref), u81 (ref)
    if a1.UserInputType == Enum.UserInputType.Touch then
        touchEnded(a1, a2)
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton2 then
        u81 = math.max(0, u81 - 1)
    end
end

local u124 = false

function v1.setInputEnabled(a1)
    -- Line: 345
    -- upvalues: u124 (ref), resetInputDevices (val), resetTouchState (ref), ContextActionService (val)
    -- upvalues: thumbstick (val), Value (val), keypress (val), gamepadZoomPress (val), u80 (ref)
    -- upvalues: UserInputService (val), inputBegan (val), inputChanged (val), inputEnded (val), pointerAction (val)
    if u124 == a1 then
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

function v1.getInputEnabled() -- Line: 399; upvalues: u124 (ref)
    return u124
end

function v1.resetInputForFrameEnd() -- Line: 403; upvalues: u88 (val), u93 (val)
    u88.Movement = Vector2.new()
    u93.Move = Vector2.new()
    u93.Pinch = 0
    u88.Wheel = 0
    u88.Pan = Vector2.new()
    u88.Pinch = 0
end

UserInputService.WindowFocused:Connect(resetInputDevices)
UserInputService.WindowFocusReleased:Connect(resetInputDevices)

local u138 = false
local u139 = false
local u140 = 0

function v1.getHoldPan() -- Line: 423; upvalues: u138 (ref)
    return u138
end

function v1.getTogglePan() -- Line: 427; upvalues: u139 (ref)
    return u139
end

function v1.getPanning() -- Line: 431; upvalues: u139 (ref), u138 (ref)
    return u139 or u138
end

function v1.setTogglePan(a1) -- Line: 435; upvalues: u139 (ref); types: a1: boolean
    u139 = a1
end

local u145 = false
local u146 = nil
local u147 = nil

function v1.enableCameraToggleInput()
    -- Line: 443
    -- upvalues: u145 (ref), u138 (ref), u139 (ref), u146 (ref), u147 (ref), Event (ref), u140 (ref), Event_2 (ref)
    -- upvalues: UserInputService (val)
    if u145 then
        return
    end

    u145 = true
    u138 = false
    u139 = false

    if u146 then
        u146:Disconnect()
    end

    if u147 then
        u147:Disconnect()
    end

    u146 = Event:Connect(function() -- Line: 460; upvalues: u138 (upval), u140 (upval)
        u138 = true
        u140 = tick()
    end)
    u147 = Event_2:Connect(function()
        -- Line: 465
        -- upvalues: u138 (upval), u140 (upval), u139 (upval), UserInputService (upval)
        u138 = false

        if tick() - u140 < 0.3 then
            if u139 or UserInputService:GetMouseDelta().Magnitude < 2 then
                u139 = not u139
            end
        end
    end)
end

function v1.disableCameraToggleInput() -- Line: 473; upvalues: u145 (ref), u146 (ref), u147 (ref)
    if not u145 then
        return
    end

    u145 = false

    if u146 then
        u146:Disconnect()

        u146 = nil
    end

    if u147 then
        u147:Disconnect()

        u147 = nil
    end
end

return v1
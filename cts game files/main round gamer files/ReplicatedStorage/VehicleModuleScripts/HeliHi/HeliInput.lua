-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.HeliInput
-- Decompile time: 33.53 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u25 = {}
u25.__index = u25
local Gamepad1 = Enum.UserInputType.Gamepad1
local u27 = {}
u27.helipitchdown = {pc = {Enum.KeyCode.W}}
u27.helipitchup = {pc = {Enum.KeyCode.S}}
u27.helirollleft = {pc = {Enum.KeyCode.A}}
u27.helirollright = {pc = {Enum.KeyCode.D}}
u27.heliyawleft = {pc = {Enum.KeyCode.Q}}
u27.heliyawright = {pc = {Enum.KeyCode.E}}
u27.helicollectiveup = {pc = {Enum.KeyCode.LeftShift}}
u27.helicollectivedown = {pc = {Enum.KeyCode.LeftControl}}
u27.helihover = {pc = {Enum.KeyCode.H}, console = {Enum.KeyCode.ButtonB}}
u27.heliyoke = {pc = {Enum.KeyCode.Y}}
u27.helifreelook = {pc = {Enum.KeyCode.C}, console = {Enum.KeyCode.DPadDown}}
u27.helicockpit = {pc = {Enum.KeyCode.V}, console = {Enum.KeyCode.DPadRight}}
u27.helizoom = {pc = {Enum.UserInputType.MouseButton2}, console = {Enum.KeyCode.ButtonL2}}
local u75 = {}

for i in u27 do
    table.insert(u75, i)
end

local u103 = nil
local defaultkeybinds = ReplicatedStorage:WaitForChild("defaultkeybinds", 5)
local success, err = pcall(require, defaultkeybinds)

if success and type(err) == "table" and type(err.helicopter) == "table" then
    local v1
    u103 = {}

    for j, k in err.helicopter do
        if k.bindings then
            v1 = {pc = k.bindings.pc, console = k.bindings.console}
            u103[j] = v1
        end
    end
end

local TextChatService = game:GetService("TextChatService")

local function chatFocused() -- Line: 49; upvalues: TextChatService (val)
    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    local v1 = false

    if ChatInputBarConfiguration ~= nil then
        v1 = ChatInputBarConfiguration.IsFocused == true
    end

    return v1
end

local function inputSuppressed()
    -- Line: 54
    -- upvalues: UserInputService (val), TextChatService (val), InputPriority (val)
    local v1 = true

    if UserInputService:GetFocusedTextBox() == nil then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v1 = false

        if ChatInputBarConfiguration ~= nil then
            v1 = ChatInputBarConfiguration.IsFocused == true
        end

        if not v1 then
            v1 = InputPriority.active()
        end
    end

    return v1
end

local function rawInputDown(a1) -- Line: 58; upvalues: UserInputService (val), Gamepad1 (val)
    if typeof(a1) ~= "EnumItem" then
        return false
    end

    if a1.EnumType ~= Enum.KeyCode then
        if a1.EnumType == Enum.UserInputType then
            return UserInputService:IsMouseButtonPressed(a1)
        end

        return false
    end

    local Name = a1.Name

    if not Name:match("^Button") and not Name:match("^DPad") and not Name:match("^Thumbstick") then
        return UserInputService:IsKeyDown(a1)
    end

    return UserInputService:IsGamepadButtonDown(Gamepad1, a1)
end

local function applyDeadzone(a1, a2) -- Line: 74
    if math.abs(a1) < a2 then
        return 0
    end

    return (a1 - math.sign(a1) * a2) / (1 - a2)
end

local function applyCurve(a1, a2) -- Line: 81
    return (math.sign(a1)) * math.abs(a1) ^ a2
end

local function shapeAxisValue(a1) -- Line: 85
    local v1
    return (math.sign(if not ((math.abs(a1)) < 0.15) then (a1 - math.sign(a1) * 0.15) / 0.85 else 0))
        * math.abs(v1) ^ 1.5
end

local function shapeStick(a1) -- Line: 89
    local v1, v2
    local new = Vector2.new
    local X = a1.X
    local v3 = (math.sign(if not ((math.abs(X)) < 0.15) then (X - math.sign(X) * 0.15) / 0.85 else 0))
        * math.abs(v1) ^ 1.5
    local Y = a1.Y

    return new(v3, (math.sign(if not ((math.abs(Y)) < 0.15) then (Y - math.sign(Y) * 0.15) / 0.85 else 0)) * math.abs(v2) ^ 1.5)
end

local function isMobile() -- Line: 93; upvalues: UserInputService (val)
    return shared.isMobile
        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
end

local function keyOf(a1) -- Line: 97
    return not (a1.KeyCode == Enum.KeyCode.Unknown) and a1.KeyCode
        or a1.UserInputType
end

function u25.new() -- Line: 101; upvalues: u25 (val), UserInputService (val), u75 (val)
    local u3 = setmetatable(
        {},
        u25
    )
    u3._held = {}
    u3._pressed = {}
    u3._released = {}
    u3._consumed = {}
    u3._tapBegan = {}
    u3._leftStick = Vector2.zero
    u3._rightStick = Vector2.zero
    u3._joyX = 0
    u3._joyY = 0
    u3._aimTouch = nil
    u3._touchAimDelta = Vector2.zero
    u3._conns = {
        UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 114; upvalues: u3 (val)
            if a1.UserInputType == Enum.UserInputType.Touch then
                if not a2 and u3._aimTouch == nil and not u3:_isJoystickTouch(a1) then
                    u3._aimTouch = a1
                end

                return
            end

            local KeyCode = not (a1.KeyCode == Enum.KeyCode.Unknown) and a1.KeyCode
                or a1.UserInputType

            if a2 then
                u3._consumed[KeyCode] = true
                return
            end

            u3._consumed[KeyCode] = nil
            u3._tapBegan[KeyCode] = true
        end),
        UserInputService.InputChanged:Connect(function(a1) -- Line: 130; upvalues: u3 (val)
            if a1 == u3._aimTouch then
                u3._touchAimDelta = u3._touchAimDelta
                    + Vector2.new(a1.Delta.X, a1.Delta.Y)
            end
        end),
        (UserInputService.InputEnded:Connect(function(a1) -- Line: 135; upvalues: u3 (val)
            if a1.UserInputType == Enum.UserInputType.Touch then
                if a1 == u3._aimTouch then
                    u3._aimTouch = nil
                end

                return
            end

            local _consumed = u3._consumed
            local KeyCode = not (a1.KeyCode == Enum.KeyCode.Unknown) and a1.KeyCode
                or a1.UserInputType
            _consumed[KeyCode] = nil
        end)),
    }

    for i, j in u75 do
        u3._held[j] = (u3:_isDown(j))
    end

    u3:_setupTouchControls()

    return u3
end

function u25:_isJoystickTouch(a2) -- Line: 153
    local _thumbstick = self._thumbstick

    if not _thumbstick then
        return false
    end

    if _thumbstick.moveTouchObject == a2 then
        return true
    end

    local thumbstickFrame = _thumbstick.thumbstickFrame or self._joystickFrame

    if thumbstickFrame and thumbstickFrame.Parent then
        local AbsolutePosition = thumbstickFrame.AbsolutePosition
        local AbsoluteSize = thumbstickFrame.AbsoluteSize
        local Position = a2.Position
        local v1 = false

        if AbsolutePosition.X <= Position.X then
            v1 = false

            if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                v1 = false

                if AbsolutePosition.Y <= Position.Y then
                    v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                end
            end
        end

        return v1
    end

    return false
end

function u25._setupTouchControls(a1) -- Line: 170; upvalues: UserInputService (val), ReplicatedStorage (val)
    local isMobile = shared.isMobile
        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled

    if not isMobile then
        return
    end

    local _shared = shared
    local _shared_2 = shared
    _shared.xTh = 0
    _shared_2.yTh = 0

    task.defer(function() -- Line: 175; upvalues: a1 (val), ReplicatedStorage (upval)
        if a1._destroyed then
            return
        end

        local PlayerGui = game.Players.LocalPlayer.PlayerGui
        local v1 = ReplicatedStorage.TouchControlFrame:Clone()
        local ScreenGui = PlayerGui:FindFirstChild("ScreenGui") or PlayerGui:WaitForChild("ScreenGui", 5)

        if not ScreenGui then
            ScreenGui = Instance.new("ScreenGui")
            ScreenGui.Name = "ScreenGui"
            ScreenGui.IgnoreGuiInset = true
            ScreenGui.Parent = PlayerGui
        end

        v1.Parent = ScreenGui
        local DynamicThumbstick = require(ReplicatedStorage.PlayerModule.ControlModule.DynamicThumbstick)

        DynamicThumbstick.new().Enable(true, true, v1)

        a1._thumbstick = DynamicThumbstick
        a1._joystickFrame = v1

        if a1._destroyed then
            v1:Destroy()
        end
    end)
end

function u25:_inputDown(a2, a3) -- Line: 200; upvalues: rawInputDown (val)
    if self._consumed[a2] then
        return false
    end

    if a3 then
        return a3:isInputDown(a2)
    end

    return rawInputDown(a2)
end

function u25._seqDown(a1, a2, a3) -- Line: 210
    if a2 and #a2 ~= 0 then
        for i, j in a2 do
            if not a1:_inputDown(j, a3) then
                return false
            end
        end

        return true
    end

    return false
end

function u25._seqTapped(a1, a2, a3) -- Line: 222
    if a2 and #a2 ~= 0 then
        local v1
        local v2 = nil
        local v3 = nil
        local v4, v5, v6 = a1, a2, a3

        for i, j in a2, v2, v3 do
            if v4._tapBegan[j] and not v4._consumed[j] then
                v1 = true

                for k, n in v5 do
                    if n ~= j and not v4:_inputDown(n, v6) then
                        v1 = false
                        break
                    end
                end

                if v1 then
                    return true
                end
            end
        end

        return false
    end

    return false
end

function u25._query(a1, a2, a3) -- Line: 243; upvalues: u103 (ref), u27 (val)
    local keybindSystem = _G.keybindSystem

    if keybindSystem and keybindSystem.getBinding then
        local v1
        local v2 = keybindSystem:getBinding(a2)

        if v2 then
            v1 = false

            if #v2.sequence > 0 then
                v1 = a3(a1, v2.sequence, keybindSystem)
            end

            return v1
        end

        v2 = keybindSystem.getCurrentPlatform and keybindSystem:getCurrentPlatform() or "pc"
        v1 = u103 and u103[a2]

        if v1 and v1[v2] and #v1[v2] > 0 then
            return false
        end
    end

    local v3 = u103 and u103[a2] or u27[a2]

    if not v3 then
        return false
    end

    return a3(a1, v3.pc, nil) or a3(a1, v3.console, nil)
end

function u25:_isDown(a2) -- Line: 264
    return self:_query(a2, self._seqDown)
end

function u25.IsDown(a1, a2) -- Line: 268; upvalues: UserInputService (val), TextChatService (val), InputPriority (val)
    local v1 = true

    if UserInputService:GetFocusedTextBox() == nil then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v1 = false

        if ChatInputBarConfiguration ~= nil then
            v1 = ChatInputBarConfiguration.IsFocused == true
        end

        if not v1 then
            v1 = InputPriority.active()
        end
    end

    if v1 then
        return false
    end

    return a1:_isDown(a2)
end

function u25:_pollSticks() -- Line: 275; upvalues: UserInputService (val), Gamepad1 (val)
    local Position, Position_2, X, X_2, Y, Y_2, new, new_2, v1, v2, v3, v4, v5, v6
    self._leftStick = Vector2.zero
    self._rightStick = Vector2.zero

    if not self._joystickFrame then
        v1 = 0
    else
        v5 = shared.xTh or 0
        v1 = (math.sign(if not ((math.abs(v5)) < 0.15) then (v5 - math.sign(v5) * 0.15) / 0.85 else 0))
            * math.abs(v6) ^ 1.5
            or 0
    end

    self._joyX = v1

    if not self._joystickFrame then
        v1 = 0
    else
        v5 = shared.yTh or 0
        v1 = (math.sign(if not ((math.abs(v5)) < 0.15) then (v5 - math.sign(v5) * 0.15) / 0.85 else 0))
            * math.abs(v6) ^ 1.5
            or 0
    end

    self._joyY = v1

    if not UserInputService:GetGamepadConnected(Gamepad1) then
        return
    end

    for i, j in UserInputService:GetGamepadState(Gamepad1) do
        if j.KeyCode == Enum.KeyCode.Thumbstick1 then
            Position = j.Position
            new = Vector2.new
            X = Position.X
            Y = Position.Y
            v4 = math.sign(if not ((math.abs(Y)) < 0.15) then (Y - math.sign(Y) * 0.15) / 0.85 else 0)
            self._leftStick = new((math.sign(if not ((math.abs(X)) < 0.15) then (X - math.sign(X) * 0.15) / 0.85 else 0)) * math.abs(v2) ^ 1.5, v4 * math.abs(v3) ^ 1.5)
        elseif j.KeyCode == Enum.KeyCode.Thumbstick2 then
            Position_2 = j.Position
            new_2 = Vector2.new
            X_2 = Position_2.X
            Y_2 = Position_2.Y
            v4 = math.sign(if not ((math.abs(Y_2)) < 0.15) then (Y_2 - math.sign(Y_2) * 0.15) / 0.85 else 0)
            self._rightStick = new_2((math.sign(if not ((math.abs(X_2)) < 0.15) then (X_2 - math.sign(X_2) * 0.15) / 0.85 else 0)) * math.abs(v2) ^ 1.5, v4 * math.abs(v3) ^ 1.5)
        end
    end
end

function u25.GetAxes(a1) -- Line: 292; upvalues: UserInputService (val), TextChatService (val), InputPriority (val)
    local v1 = true

    if UserInputService:GetFocusedTextBox() == nil then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v1 = false

        if ChatInputBarConfiguration ~= nil then
            v1 = ChatInputBarConfiguration.IsFocused == true
        end

        if not v1 then
            v1 = InputPriority.active()
        end
    end

    if v1 then
        return {pitch = 0, roll = 0, yaw = 0, collective = 0}
    end

    local function axis(a1_2, a2) -- Line: 296; upvalues: a1 (val)
        return (if not a1:_isDown(a1_2) then 0 else 1) - (if not a1:_isDown(a2) then 0 else 1)
    end

    return {
        pitch = (if not a1:_isDown("helipitchup") then 0 else 1)
            - (if not a1:_isDown("helipitchdown") then 0 else 1),
        roll = math.clamp((if not a1:_isDown("helirollleft") then 0 else 1) - (if not a1:_isDown("helirollright") then 0 else 1) - a1._leftStick.X - a1._joyX, -1, 1),
        yaw = (if not a1:_isDown("heliyawleft") then 0 else 1) - (if not a1:_isDown("heliyawright") then 0 else 1),
        collective = math.clamp((if not a1:_isDown("helicollectiveup") then 0 else 1) - (if not a1:_isDown("helicollectivedown") then 0 else 1) + a1._leftStick.Y + a1._joyY, -1, 1),
    }
end

function u25.GetAimTouchDelta(a1)
    -- Line: 307
    -- upvalues: UserInputService (val), TextChatService (val), InputPriority (val)
    local _touchAimDelta = a1._touchAimDelta
    a1._touchAimDelta = Vector2.zero
    local v1 = true

    if UserInputService:GetFocusedTextBox() == nil then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v1 = false

        if ChatInputBarConfiguration ~= nil then
            v1 = ChatInputBarConfiguration.IsFocused == true
        end

        if not v1 then
            v1 = InputPriority.active()
        end
    end

    if v1 then
        return Vector2.zero
    end

    return _touchAimDelta
end

function u25.GetAimStick(a1)
    -- Line: 316
    -- upvalues: UserInputService (val), TextChatService (val), InputPriority (val)
    local v1 = true

    if UserInputService:GetFocusedTextBox() == nil then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v1 = false

        if ChatInputBarConfiguration ~= nil then
            v1 = ChatInputBarConfiguration.IsFocused == true
        end

        if not v1 then
            v1 = InputPriority.active()
        end
    end

    if v1 then
        return Vector2.zero
    end

    return a1._rightStick
end

function u25.OnPressed(a1, a2, a3) -- Line: 323
    local v1 = a1._pressed[a2]

    if not v1 then
        a1._pressed[a2] = {}
    end

    table.insert(v1, a3)
end

function u25.OnReleased(a1, a2, a3) -- Line: 332
    local v1 = a1._released[a2]

    if not v1 then
        a1._released[a2] = {}
    end

    table.insert(v1, a3)
end

function u25._fire(a1, a2) -- Line: 341
    if a2 then
        for i, j in a2 do
            task.spawn(j)
        end
    end
end

function u25.Update(a1)
    -- Line: 349
    -- upvalues: UserInputService (val), TextChatService (val), InputPriority (val), u75 (val)
    local _seqTapped, v1, v2
    a1:_pollSticks()

    local v3 = true

    if UserInputService:GetFocusedTextBox() == nil then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        v3 = false

        if ChatInputBarConfiguration ~= nil then
            v3 = ChatInputBarConfiguration.IsFocused == true
        end

        if not v3 then
            v3 = InputPriority.active()
        end
    end

    local v4 = nil
    local v5 = nil

    for i, j in u75, v4, v5 do
        v1 = a1:_isDown(j)

        if a1._held[j] then
            v2 = v1
        elseif (not v1 or v3) and not v3 then
            _seqTapped = a1._seqTapped

            if a1:_query(j, _seqTapped) then
                a1:_fire(a1._pressed[j])
                a1:_fire(a1._released[j])
            end
        end

        if v2 ~= a1._held[j] then
            a1._held[j] = v2

            if not v2 then
                a1:_fire(a1._released[j])
            else
                a1:_fire(a1._pressed[j])
            end
        end
    end

    table.clear(a1._tapBegan)
end

function u25:Destroy() -- Line: 378
    self._destroyed = true

    for i, j in self._conns do
        j:Disconnect()
    end

    table.clear(self._conns)
    table.clear(self._pressed)
    table.clear(self._released)

    if self._joystickFrame then
        self._joystickFrame:Destroy()

        self._joystickFrame = nil
    end
end

return u25
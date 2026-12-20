-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.Input
-- Decompile time: 9.19 ms

local debugPrint = require(script.Parent.debugPrint)
local InputBindingKind = require(script.Parent.InputBindingKind)
local Config = require(script.Parent.Config)
local u15 = {
    [Enum.UserInputType.Keyboard] = true,
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}
local u34 = {}

local function initializeEngineGamepadState() -- Line: 26
    return {onStepConnections = 0, primaryGamepadState = {}}
end

local function getEngineState(a1) -- Line: 35; upvalues: u34 (val)
    if u34[a1] == nil then
        u34[a1] = {onStepConnections = 0, primaryGamepadState = {}}
    end

    return u34[a1]
end

local function updatePrimaryGamepad(a1) -- Line: 43; upvalues: u34 (val)
    if u34[a1] == nil then
        u34[a1] = {onStepConnections = 0, primaryGamepadState = {}}
    end

    local v1 = u34[a1]
    local Gamepad1 = Enum.UserInputType.Gamepad1

    for i, v in ipairs(a1.getNavigationGamepads()) do
        if a1.getGamepadConnected(v) then
            Gamepad1 = v
            break
        end
    end

    local v2 = a1.getGamepadState(Gamepad1)
    v1.primaryGamepadState = {}

    for i2, i3 in ipairs(v2) do
        v1.primaryGamepadState[i3.KeyCode] = i3
    end
end

local function getInputEvent(a1, a2) -- Line: 64; upvalues: debugPrint (val)
    return function(a1_2) -- Line: 65; upvalues: a2 (val), debugPrint (upval), a1 (val)
        if a2(a1_2) then
            debugPrint("[EVENT] Process input: ", a1_2.KeyCode, "-", a1_2.UserInputState)
            a1(a1_2)
        end
    end
end

local function wrapWithGamepadStateListener(a1, a2) -- Line: 73; upvalues: u34 (val), updatePrimaryGamepad (val)
    if u34[a1] == nil then
        u34[a1] = {onStepConnections = 0, primaryGamepadState = {}}
    end

    local u9 = u34[a1]

    if u9.onStepConnections == 0 then
        updatePrimaryGamepad(a1)

        u9.gamepadConnectedConnection = a1.subscribeToGamepadConnected(function()
            -- Line: 78
            -- upvalues: updatePrimaryGamepad (upval), a1 (val)
            updatePrimaryGamepad(a1)
        end)
        u9.gamepadDisconnectedConnection = a1.subscribeToGamepadDisconnected(function()
            -- Line: 81
            -- upvalues: updatePrimaryGamepad (upval), a1 (val)
            updatePrimaryGamepad(a1)
        end)
    end

    u9.onStepConnections = u9.onStepConnections + 1

    return function() -- Line: 87; upvalues: a2 (val), u9 (val)
        a2:Disconnect()

        u9.onStepConnections = u9.onStepConnections - 1

        if u9.onStepConnections == 0 then
            u9.gamepadConnectedConnection:Disconnect()

            u9.gamepadConnectedConnection = nil
            u9.gamepadDisconnectedConnection:Disconnect()

            u9.gamepadDisconnectedConnection = nil
        end
    end
end

local function makeInputBinding(a1) -- Line: 167
    return function(a1_2, a2, a3) -- Line: 168; upvalues: a1 (val)
        local v1 = false

        if typeof(a1_2) == "EnumItem" then
            v1 = a1_2.EnumType == Enum.KeyCode
        end

        assert(v1, "Invalid argument #1: expected a member of Enum.KeyCode")
        assert(typeof(a2) == "function", "Invalid argument #2: expected a function")

        return {kind = a1, keyCode = a1_2, action = a2, meta = a3}
    end
end

local v1 = {
    getUniqueKey = function(a1) -- Line: 191
        if a1.keyCode then
            return (tostring(a1.kind)) .. "-" .. tostring(a1.keyCode)
        end

        return (tostring(a1.kind))
    end,
    connectToEvent = function(a1, a2)
        -- Line: 101
        -- upvalues: Config (val), InputBindingKind (val), u15 (val), debugPrint (val), u34 (val)
        -- upvalues: wrapWithGamepadStateListener (val)
        local function matchesBindingKeyCode(a1_2) -- Line: 102; upvalues: Config (upval), a1 (val)
            if Config.DebugKeyboardBindings then
                local v1 = Config.DebugKeyboardBindings[a1.keyCode] or {}

                if table.find(v1, a1_2.KeyCode) then
                    return true
                end
            end

            return a1_2.KeyCode == a1.keyCode
        end

        if a1.kind == InputBindingKind.Begin then
            local function matchInput(a1_2) -- Line: 114; upvalues: u15 (upval), Config (upval), a1 (val)
                local v1 = u15[a1_2.UserInputType]

                if v1 then
                    v1 = false

                    if a1_2.UserInputState == Enum.UserInputState.Begin then
                        if Config.DebugKeyboardBindings then
                            local v2 = Config.DebugKeyboardBindings[a1.keyCode] or {}

                            if table.find(v2, a1_2.KeyCode) then
                                return true
                            end
                        end

                        v1 = a1_2.KeyCode == a1.keyCode
                    end
                end

                return v1
            end

            local subscribeToInputBegan = a2.subscribeToInputBegan
            local action = a1.action
            local u10 = subscribeToInputBegan(function(a1)
                -- Line: 65
                -- upvalues: matchInput (val), debugPrint (upval), action (val)
                if matchInput(a1) then
                    debugPrint("[EVENT] Process input: ", a1.KeyCode, "-", a1.UserInputState)
                    action(a1)
                end
            end)

            return function() -- Line: 122; upvalues: u10 (val)
                u10:Disconnect()
            end
        end

        if a1.kind == InputBindingKind.End then
            local function matchInput_2(a1_2) -- Line: 126; upvalues: u15 (upval), Config (upval), a1 (val)
                local v1 = u15[a1_2.UserInputType]

                if v1 then
                    v1 = false

                    if a1_2.UserInputState == Enum.UserInputState.End then
                        if Config.DebugKeyboardBindings then
                            local v2 = Config.DebugKeyboardBindings[a1.keyCode] or {}

                            if table.find(v2, a1_2.KeyCode) then
                                return true
                            end
                        end

                        v1 = a1_2.KeyCode == a1.keyCode
                    end
                end

                return v1
            end

            local subscribeToInputEnded = a2.subscribeToInputEnded
            local action_2 = a1.action
            local u19 = subscribeToInputEnded(function(a1)
                -- Line: 65
                -- upvalues: matchInput_2 (val), debugPrint (upval), action_2 (val)
                if matchInput_2(a1) then
                    debugPrint("[EVENT] Process input: ", a1.KeyCode, "-", a1.UserInputState)
                    action_2(a1)
                end
            end)

            return function() -- Line: 134; upvalues: u19 (val)
                u19:Disconnect()
            end
        end

        if a1.kind == InputBindingKind.Step then
            if u34[a2] == nil then
                u34[a2] = {onStepConnections = 0, primaryGamepadState = {}}
            end

            local u31 = u34[a2]

            return (wrapWithGamepadStateListener(
                a2,
                (a2.subscribeToRenderStepped(function(a1_2) -- Line: 140; upvalues: a1 (val), u31 (val)
                    a1.action(u31.primaryGamepadState[a1.keyCode], a1_2)
                end))
            ))
        end

        if a1.kind ~= InputBindingKind.MoveStep then
            return nil
        end

        if u34[a2] == nil then
            u34[a2] = {onStepConnections = 0, primaryGamepadState = {}}
        end

        local u50 = u34[a2]

        return (wrapWithGamepadStateListener(
            a2,
            (a2.subscribeToRenderStepped(function(a1_2) -- Line: 149; upvalues: u50 (val), a1 (val)
                local v1 = {}
                v1[Enum.KeyCode.Thumbstick1] = u50.primaryGamepadState[Enum.KeyCode.Thumbstick1]
                v1[Enum.KeyCode.DPadUp] = u50.primaryGamepadState[Enum.KeyCode.DPadUp]
                v1[Enum.KeyCode.DPadDown] = u50.primaryGamepadState[Enum.KeyCode.DPadDown]
                v1[Enum.KeyCode.DPadLeft] = u50.primaryGamepadState[Enum.KeyCode.DPadLeft]
                v1[Enum.KeyCode.DPadRight] = u50.primaryGamepadState[Enum.KeyCode.DPadRight]

                a1.action(v1, a1_2)
            end))
        ))
    end,
}
local v2 = {}
local Begin = InputBindingKind.Begin

function v2.onBegin(a1, a2, a3) -- Line: 168; upvalues: Begin (val)
    local v1 = false

    if typeof(a1) == "EnumItem" then
        v1 = a1.EnumType == Enum.KeyCode
    end

    assert(v1, "Invalid argument #1: expected a member of Enum.KeyCode")
    assert(typeof(a2) == "function", "Invalid argument #2: expected a function")

    return {kind = Begin, keyCode = a1, action = a2, meta = a3}
end

local End = InputBindingKind.End

function v2.onEnd(a1, a2, a3) -- Line: 168; upvalues: End (val)
    local v1 = false

    if typeof(a1) == "EnumItem" then
        v1 = a1.EnumType == Enum.KeyCode
    end

    assert(v1, "Invalid argument #1: expected a member of Enum.KeyCode")
    assert(typeof(a2) == "function", "Invalid argument #2: expected a function")

    return {kind = End, keyCode = a1, action = a2, meta = a3}
end

local Step = InputBindingKind.Step

function v2.onStep(a1, a2, a3) -- Line: 168; upvalues: Step (val)
    local v1 = false

    if typeof(a1) == "EnumItem" then
        v1 = a1.EnumType == Enum.KeyCode
    end

    assert(v1, "Invalid argument #1: expected a member of Enum.KeyCode")
    assert(typeof(a2) == "function", "Invalid argument #2: expected a function")

    return {kind = Step, keyCode = a1, action = a2, meta = a3}
end

function v2.onMoveStep(a1) -- Line: 184; upvalues: InputBindingKind (val)
    return {kind = InputBindingKind.MoveStep, action = a1}
end

v1.PublicInterface = v2

return v1
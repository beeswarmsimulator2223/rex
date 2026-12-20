-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.Test.MockEngine
-- Decompile time: 7.73 ms

local Parent_3 = script.Parent.Parent.Parent
local Cryo = require(Parent_3.Cryo)
local createSignal = require(script.Parent.Parent.createSignal)
local u13 = {}
u13.__index = u13
local u14 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
    [Enum.UserInputType.Keyboard] = true,
}
local u33 = {
    Enum.KeyCode.Thumbstick2,
    Enum.KeyCode.DPadDown,
    Enum.KeyCode.DPadUp,
    Enum.KeyCode.ButtonL3,
    Enum.KeyCode.ButtonL2,
    Enum.KeyCode.DPadRight,
    Enum.KeyCode.ButtonR1,
    Enum.KeyCode.ButtonSelect,
    Enum.KeyCode.ButtonStart,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.DPadLeft,
    Enum.KeyCode.ButtonR2,
    Enum.KeyCode.ButtonR3,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.Thumbstick1,
    Enum.KeyCode.ButtonB,
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonL1,
}
local u52 = {
    [Enum.KeyCode.DPadUp] = "NextSelectionUp",
    [Enum.KeyCode.Up] = "NextSelectionUp",
    [Enum.KeyCode.DPadDown] = "NextSelectionDown",
    [Enum.KeyCode.Down] = "NextSelectionDown",
    [Enum.KeyCode.DPadLeft] = "NextSelectionLeft",
    [Enum.KeyCode.Left] = "NextSelectionLeft",
    [Enum.KeyCode.DPadRight] = "NextSelectionRight",
    [Enum.KeyCode.Right] = "NextSelectionRight",
}

local function defaultInputObject(a1) -- Line: 53
    return {
        KeyCode = a1,
        Delta = Vector3.new(),
        Position = Vector3.new(),
        UserInputType = Enum.UserInputType.Gamepad1,
        UserInputState = Enum.UserInputState.End,
    }
end

local function wrapDisconnector(a1) -- Line: 64
    return {Disconnect = a1}
end

function u13.new() -- Line: 70; upvalues: createSignal (val), u13 (val), Cryo (val)
    local v1 = {
        __connectedGamepads = {},
        __gamepadStates = {},
        __selectionChangedSignal = createSignal(),
        __inputSignal = createSignal(),
        __renderStepped = createSignal(),
        __gamepadConnected = createSignal(),
        __gamepadDisconnected = createSignal(),
    }
    local u15 = setmetatable(v1, u13)
    v1 = {
        getSelection = function() -- Line: 88; upvalues: u15 (val)
            return u15.__mockSelected
        end,
        setSelection = function(a1) -- Line: 91; upvalues: u15 (val)
            u15.__mockSelected = a1
            u15.__selectionChangedSignal:fire()
        end,
        getGamepadConnected = function(a1) -- Line: 97; upvalues: u15 (val)
            return u15.__connectedGamepads[a1] or false
        end,
        getGamepadState = function(a1) -- Line: 100; upvalues: u15 (val)
            if u15.__gamepadStates[a1] == nil then
                u15:__initializeGamepadState(a1)
            end

            return u15.__gamepadStates[a1]
        end,
        getNavigationGamepads = function(a1) -- Line: 109; upvalues: Cryo (upval), u15 (val)
            return Cryo.Dictionary.keys(u15.__connectedGamepads)
        end,
        subscribeToSelectionChanged = function(a1) -- Line: 112; upvalues: u15 (val)
            return {Disconnect = u15.__selectionChangedSignal:subscribe(a1)}
        end,
        subscribeToInputBegan = function(a1) -- Line: 117; upvalues: u15 (val)
            return {Disconnect = u15.__inputSignal:subscribe(a1)}
        end,
        subscribeToInputChanged = function(a1) -- Line: 122; upvalues: u15 (val)
            return {Disconnect = u15.__inputSignal:subscribe(a1)}
        end,
        subscribeToInputEnded = function(a1) -- Line: 127; upvalues: u15 (val)
            return {Disconnect = u15.__inputSignal:subscribe(a1)}
        end,
        subscribeToRenderStepped = function(a1) -- Line: 132; upvalues: u15 (val)
            return {Disconnect = u15.__renderStepped:subscribe(a1)}
        end,
        subscribeToGamepadConnected = function(a1) -- Line: 137; upvalues: u15 (val)
            return {Disconnect = u15.__gamepadConnected:subscribe(a1)}
        end,
        subscribeToGamepadDisconnected = function(a1) -- Line: 142; upvalues: u15 (val)
            return {Disconnect = u15.__gamepadDisconnected:subscribe(a1)}
        end,
    }
    u15.__interface = v1

    return u15, v1
end

function u13:__initializeGamepadState(a2) -- Line: 154; upvalues: Cryo (val), u33 (val)
    self.__gamepadStates[a2] = (Cryo.List.map(
        u33,
        function(a1) -- Line: 155
            return {
                KeyCode = a1,
                Delta = Vector3.new(),
                Position = Vector3.new(),
                UserInputType = Enum.UserInputType.Gamepad1,
                UserInputState = Enum.UserInputState.End,
            }
        end
    ))
end

function u13.simulateSelectionChanged(a1, a2) -- Line: 160
    a1.__mockSelected = a2
    a1.__selectionChangedSignal:fire()
end

function u13.simulateInput(a1, a2) -- Line: 165; upvalues: Cryo (val), u14 (val), u52 (val)
    local v1 = Cryo.Dictionary.join(
        {
            Delta = Vector3.new(),
            Position = Vector3.new(),
            UserInputType = Enum.UserInputType.Gamepad1,
        },
        a2
    )
    local v2 = false

    if typeof(v1.KeyCode) == "EnumItem" then
        v2 = v1.KeyCode.EnumType == Enum.KeyCode
    end

    assert(v2, "Invalid inputObject.KeyCode: expected a member of Enum.KeyCode")
    assert(u14[v1.UserInputType], "Invalid inputObject.UserInputType")

    local KeyCode = v1.KeyCode
    v2 = u52[KeyCode]

    if v2 ~= nil and a1.__interface.getSelection() ~= nil then
        a1.__interface.setSelection(a1.__interface.getSelection()[v2])
    end

    if v1.UserInputType ~= Enum.UserInputType.Keyboard then
        local UserInputType = v1.UserInputType

        if not a1.__connectedGamepads[UserInputType] then
            a1:connectGamepad(UserInputType)
        end

        local v3 = a1.__gamepadStates[UserInputType]
        local v4 = Cryo.List.findWhere(
            v3,
            function(a1) -- Line: 201; upvalues: KeyCode (val)
                return a1.KeyCode == KeyCode
            end
        )

        if v4 == nil then
            error(("Invalid InputObject: KeyCode %s is not possible on %s"):format(tostring(KeyCode), (tostring(UserInputType))), 2)
        end

        for k, v in pairs(v1) do
            v3[v4][k] = v
        end
    end

    a1.__inputSignal:fire(v1)
end

function u13.renderStep(a1, a2) -- Line: 222
    if a2 == nil then
        a2 = 0.03333333333333333
    end

    a1.__renderStepped:fire(a2)
end

function u13:connectGamepad(a2) -- Line: 230
    local v1 = false

    if typeof(a2) == "EnumItem" then
        v1 = a2.EnumType == Enum.UserInputType
    end

    assert(v1, "Invalid argument #1: expected a member of Enum.UserInputType")

    self.__connectedGamepads[a2] = true
    self:__initializeGamepadState(a2)
    self.__gamepadConnected:fire(a2)
end

function u13.disconnectGamepad(a1, a2) -- Line: 242
    local v1 = false

    if typeof(a2) == "EnumItem" then
        v1 = a2.EnumType == Enum.UserInputType
    end

    assert(v1, "Invalid argument #1: expected a member of Enum.UserInputType")

    a1.__connectedGamepads[a2] = nil
    a1.__gamepadDisconnected:fire(a2)
end

return u13
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useLastInputGroup
-- Decompile time: 1.58 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local InputType = require(Parent.InputType)
local getInputGroup = InputType.getInputGroup
local InputTypeConstants = InputType.InputTypeConstants
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function getInitialInputGroup(a1)
    -- Line: 21
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), InputTypeConstants (val)
    -- types: a1: userdata
    if a1.PreferredInput == Enum.PreferredInput.Gamepad then
        return InputTypeConstants.Gamepad
    end

    if FFlagLuaSupportMicroGamepadPreferredInput
        and a1.PreferredInput == Enum.PreferredInput.MicroGamepad then
        return InputTypeConstants.Gamepad
    end

    if a1.TouchEnabled then
        return InputTypeConstants.Touch
    end

    return InputTypeConstants.MouseAndKeyboard
end

return function(a1)
    -- Line: 37
    -- upvalues: UserInputService (val), React (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    -- upvalues: InputTypeConstants (val), getInputGroup (val)
    -- types: a1: userdata?
    local u2 = a1

    if not u2 then
        u2 = UserInputService
    end

    local v1, u8 = React.useState(function()
        -- Line: 39
        -- upvalues: u2 (val), FFlagLuaSupportMicroGamepadPreferredInput (upval), InputTypeConstants (upval)
        local v1 = u2

        if v1.PreferredInput == Enum.PreferredInput.Gamepad then
            return InputTypeConstants.Gamepad
        end

        if FFlagLuaSupportMicroGamepadPreferredInput
            and v1.PreferredInput == Enum.PreferredInput.MicroGamepad then
            return InputTypeConstants.Gamepad
        end

        if v1.TouchEnabled then
            return InputTypeConstants.Touch
        end

        return InputTypeConstants.MouseAndKeyboard
    end)
    local v2 = {u2}

    React.useEffect(
        function() -- Line: 43; upvalues: u2 (val), u8 (val), getInputGroup (upval)
            local u5 = u2.LastInputTypeChanged:Connect(function(a1)
                -- Line: 44
                -- upvalues: u8 (upval), getInputGroup (upval)
                u8(getInputGroup(a1))
            end)
            return function() -- Line: 47; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v2
    )

    return v1
end
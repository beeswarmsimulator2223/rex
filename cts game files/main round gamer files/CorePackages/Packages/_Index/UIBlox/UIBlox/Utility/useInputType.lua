-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.useInputType
-- Decompile time: 2.59 ms

local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local InputType = require(Parent_2.Enums.InputType)
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection
local u20 = {}
u20[Enum.UserInputType.Gamepad1] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad2] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad3] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad4] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad5] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad6] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad7] = InputType.Gamepad
u20[Enum.UserInputType.Gamepad8] = InputType.Gamepad
u20[Enum.UserInputType.MouseButton1] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.MouseButton2] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.MouseButton3] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.MouseWheel] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.MouseMovement] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.Keyboard] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.TextInput] = InputType.MouseAndKeyboard
u20[Enum.UserInputType.Touch] = InputType.Touch

return function(a1) -- Line: 47; upvalues: UserInputService (val), u20 (val), React (val), useEventConnection (val)
    local u2 = a1

    if not u2 then
        u2 = UserInputService
    end

    local function getLastInputType() -- Line: 50; upvalues: u2 (val), u20 (upval)
        local LastInputType = u2:GetLastInputType()
        return u20[LastInputType]
    end

    local useState = React.useState
    local LastInputType = u2:GetLastInputType()
    local v1, u13 = useState(u20[LastInputType])

    useEventConnection(
        u2.LastInputTypeChanged,
        (React.useCallback(function(a1) -- Line: 58; upvalues: u20 (upval), u13 (val)
            local v1 = u20[a1]

            if v1 ~= nil then
                u13(v1)
            end
        end))
    )

    React.useEffect(
        function() -- Line: 69; upvalues: u13 (val), u2 (val), u20 (upval)
            local LastInputType = u2:GetLastInputType()
            u13(u20[LastInputType])
        end,
        {}
    )

    return v1
end
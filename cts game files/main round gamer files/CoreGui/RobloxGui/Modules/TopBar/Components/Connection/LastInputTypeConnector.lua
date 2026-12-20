-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.LastInputTypeConnector
-- Decompile time: 3.13 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local EventConnection = require(Parent.Parent.Common.EventConnection)
local SetInputType = require(Parent.Actions.SetInputType)
local InputType = require(Parent.Constants).InputType
local v1 = Roact.PureComponent:extend("LastInputTypeConnector")
local u40 = {}
u40[Enum.UserInputType.MouseButton2] = InputType.MouseAndKeyBoard
u40[Enum.UserInputType.MouseButton3] = InputType.MouseAndKeyBoard
u40[Enum.UserInputType.MouseWheel] = InputType.MouseAndKeyBoard
u40[Enum.UserInputType.MouseMovement] = InputType.MouseAndKeyBoard
u40[Enum.UserInputType.Keyboard] = InputType.MouseAndKeyBoard
u40[Enum.UserInputType.Gamepad1] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad2] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad3] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad4] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad5] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad6] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad7] = InputType.Gamepad
u40[Enum.UserInputType.Gamepad8] = InputType.Gamepad
u40[Enum.UserInputType.Touch] = InputType.Touch

function v1.didMount(a1) -- Line: 38; upvalues: u40 (val), UserInputService (val)
    local v1 = u40[UserInputService:GetLastInputType()]

    if v1 then
        a1.props.setInputType(v1)
    end
end

function v1.render(a1) -- Line: 45; upvalues: Roact (val), EventConnection (val), UserInputService (val), u40 (val)
    return Roact.createElement(
        EventConnection,
        {
            event = UserInputService.LastInputTypeChanged,
            callback = function(a1_2) -- Line: 48; upvalues: u40 (upval), a1 (val)
                local v1 = u40[a1_2]

                if v1 then
                    a1.props.setInputType(v1)
                end
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 57; upvalues: SetInputType (val)
        return {
            setInputType = function(a1_2) -- Line: 59; upvalues: a1 (val), SetInputType (upval)
                return a1(SetInputType(a1_2))
            end,
        }
    end
)(v1)
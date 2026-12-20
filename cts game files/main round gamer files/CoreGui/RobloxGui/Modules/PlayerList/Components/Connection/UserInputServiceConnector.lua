-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.UserInputServiceConnector
-- Decompile time: 2.50 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local ClosePlayerDropDown = require(Parent.Actions.ClosePlayerDropDown)
local SetIsUsingGamepad = require(Parent.Actions.SetIsUsingGamepad)
local EventConnection = require(script.Parent.EventConnection)
local v1 = Roact.PureComponent:extend("UserInputServiceConnector")

function v1.render(a1) -- Line: 17; upvalues: Roact (val), EventConnection (val), UserInputService (val)
    return Roact.createFragment({
        InputBeganConnection = Roact.createElement(
            EventConnection,
            {
                event = UserInputService.InputBegan,
                callback = function(a1_2, a2) -- Line: 21; upvalues: a1 (val)
                    if not a1.props.playerDropdownVisible or a2 then
                        return
                    end

                    local UserInputType = a1_2.UserInputType

                    if UserInputType == Enum.UserInputType.Touch
                        or UserInputType == Enum.UserInputType.MouseButton1 then
                        a1.props.closePlayerDropDown()
                    end
                end,
            }
        ),
        LastInputTypeChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = UserInputService.LastInputTypeChanged,
                callback = function(a1_2) -- Line: 37; upvalues: a1 (val)
                    local v1

                    if a1_2.Name:find("Gamepad") ~= nil == a1.props.isUsingGamepad then
                        return
                    end

                    a1.props.setIsUsingGamepad(v1)
                end,
            }
        ),
    })
end

return RoactRodux.connect(
    function(a1) -- Line: 49
        return {
            playerDropdownVisible = a1.playerDropDown.isVisible,
            isUsingGamepad = a1.displayOptions.isUsingGamepad,
        }
    end,
    function(a1) -- Line: 56; upvalues: ClosePlayerDropDown (val), SetIsUsingGamepad (val)
        return {
            closePlayerDropDown = function() -- Line: 58; upvalues: a1 (val), ClosePlayerDropDown (upval)
                return a1(ClosePlayerDropDown())
            end,
            setIsUsingGamepad = function(a1_2) -- Line: 62; upvalues: a1 (val), SetIsUsingGamepad (upval)
                return a1(SetIsUsingGamepad(a1_2))
            end,
        }
    end
)(v1)
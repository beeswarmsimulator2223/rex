-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.LastInputTypeConnector
-- Decompile time: 2.31 ms

local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local UserInputService = game:GetService("UserInputService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local Parent = script.Parent.Parent.Parent
local SetInputType = require(Parent.Actions.SetInputType)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local InputTypeMap = require(Parent.Resources.Constants).InputTypeMap
local v1 = Roact.PureComponent:extend("LastInputTypeConnector")

function v1:updateInputType(a2) -- Line: 19; upvalues: VRService (val), InputTypeMap (val)
    if VRService.VREnabled then
        a2 = InputTypeMap[Enum.UserInputType.MouseMovement]
    end

    if a2 then
        self.props.setInputType(a2)
    end
end

function v1.init(a1) -- Line: 32; upvalues: InputTypeMap (val), UserInputService (val)
    a1:updateInputType(InputTypeMap[(UserInputService:GetLastInputType())])
end

function v1.render(a1)
    -- Line: 37
    -- upvalues: Roact (val), ExternalEventConnection (val), UserInputService (val), InputTypeMap (val)
    return Roact.createElement(
        ExternalEventConnection,
        {
            event = UserInputService.LastInputTypeChanged,
            callback = function(a1_2) -- Line: 40; upvalues: InputTypeMap (upval), a1 (val)
                a1:updateInputType(InputTypeMap[a1_2])
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 47; upvalues: SetInputType (val)
        return {
            setInputType = function(a1_2) -- Line: 49; upvalues: a1 (val), SetInputType (upval)
                return a1(SetInputType(a1_2))
            end,
        }
    end
)(v1)
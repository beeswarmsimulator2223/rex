-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.GuiServiceConnector
-- Decompile time: 1.38 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local SetInspectMenuEnabled = require(Parent.Actions.SetInspectMenuEnabled)
local EventConnection = require(script.Parent.EventConnection)
local v1 = Roact.PureComponent:extend("GuiServiceConnector")

function v1.render(a1) -- Line: 16; upvalues: Roact (val), EventConnection (val), GuiService (val)
    return Roact.createFragment({
        InspectMenuEnabledConnection = Roact.createElement(
            EventConnection,
            {
                event = GuiService.InspectMenuEnabledChangedSignal,
                callback = function(a1_2) -- Line: 20; upvalues: a1 (val)
                    a1.props.setInspectMenuEnabled(a1_2)
                end,
            }
        ),
    })
end

return RoactRodux.connect(
    nil,
    function(a1) -- Line: 27; upvalues: SetInspectMenuEnabled (val)
        return {
            setInspectMenuEnabled = function(a1_2) -- Line: 29; upvalues: a1 (val), SetInspectMenuEnabled (upval)
                return a1(SetInspectMenuEnabled(a1_2))
            end,
        }
    end
)(v1)
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.IGMRespawnControllerBar
-- Decompile time: 1.40 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local IGMControllerBar2 = require(script.Parent.IGMControllerBar2)
local Constants = require(Parent.Resources.Constants)
local withLocalization = require(Parent.Localization.withLocalization)
local v1 = Roact.PureComponent:extend("IGMRespawnControllerBar")
v1.validateProps = t.strictInterface({inputType = t.string})

function v1.render(a1)
    -- Line: 18
    -- upvalues: Constants (val), withLocalization (val), Roact (val), IGMControllerBar2 (val)
    if a1.props.inputType == Constants.InputType.Gamepad then
        return withLocalization({
            cancel = "CoreScripts.InGameMenu.ControllerBar.Cancel",
            respawn = "CoreScripts.InGameMenu.ControllerBar.Respawn",
        })(function(a1) -- Line: 23; upvalues: Roact (upval), IGMControllerBar2 (upval)
            return Roact.createElement(
                IGMControllerBar2,
                {
                    leftHint = {text = a1.cancel, keyCode = Enum.KeyCode.ButtonB},
                    rightHints = {{text = a1.respawn, keyCode = Enum.KeyCode.ButtonA}},
                }
            )
        end)
    end

    return nil
end

return v1
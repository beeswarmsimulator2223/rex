-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.IGMMainPageControllerBar
-- Decompile time: 2.43 ms

local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent_2 = script.Parent.Parent
local IGMControllerBar2 = require(script.Parent.IGMControllerBar2)
local withLocalization = require(Parent_2.Localization.withLocalization)
local v1 = Roact.PureComponent:extend("IGMMainPageControllerBar")
v1.validateProps = t.strictInterface({canCaptureFocus = t.boolean, isMainPageMoreMenuOpen = t.boolean})

function v1.render(a1)
    -- Line: 19
    -- upvalues: withLocalization (val), VRService (val), Roact (val), IGMControllerBar2 (val)
    if a1.props.canCaptureFocus then
        return withLocalization({
            openMoreMenu = "CoreScripts.InGameMenu.ControllerBar.OpenMoreMenu",
            closeMoreMenu = "CoreScripts.InGameMenu.ControllerBar.CloseMoreMenu",
            back = "CoreScripts.InGameMenu.ControllerBar.Back",
            respawnCharacter = "CoreScripts.InGameMenu.ControllerBar.RespawnCharacter",
            leave = "CoreScripts.InGameMenu.ControllerBar.Leave",
        })(function(a1_2) -- Line: 27; upvalues: VRService (upval), a1 (val), Roact (upval), IGMControllerBar2 (upval)
            local v1

            if VRService.VREnabled then
                v1 = {
                    {text = a1_2.respawnCharacter, keyCode = Enum.KeyCode.ButtonY},
                    {text = a1_2.leave, keyCode = Enum.KeyCode.ButtonX},
                }
            else
                v1 = {}
                local v2 = {}
                local closeMoreMenu = a1.props.isMainPageMoreMenuOpen and a1_2.closeMoreMenu
                    or a1_2.openMoreMenu
                v2.text = closeMoreMenu
                v2.keyCode = Enum.KeyCode.ButtonL3
                local v3 = {text = a1_2.respawnCharacter, keyCode = Enum.KeyCode.ButtonY}
                local v4 = {text = a1_2.leave, keyCode = Enum.KeyCode.ButtonX}
                v1[1] = v2
                v1[2] = v3
                v1[3] = v4
            end

            return Roact.createElement(
                IGMControllerBar2,
                {
                    leftHint = {text = a1_2.back, keyCode = Enum.KeyCode.ButtonB},
                    rightHints = v1,
                }
            )
        end)
    end

    return nil
end

return v1
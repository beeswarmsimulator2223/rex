-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.IGMControllerBar
-- Decompile time: 3.75 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local ControllerBar = require(CorePackages.Packages.UIBlox).App.Bar.ControllerBar
local SetControllerBarHeight = require(script.Parent.Parent.Actions.SetControllerBarHeight)
local Parent_2 = script.Parent.Parent
local withLocalization = require(Parent_2.Localization.withLocalization)
local Constants = require(script.Parent.Parent.Resources.Constants)
local v1 = Roact.PureComponent:extend("IGMControllerBar")
local u45 = {
    cancel = "CoreScripts.InGameMenu.ControllerBar.Cancel",
    respawn = "CoreScripts.InGameMenu.ControllerBar.Respawn",
    openMoreMenu = "CoreScripts.InGameMenu.ControllerBar.OpenMoreMenu",
    closeMoreMenu = "CoreScripts.InGameMenu.ControllerBar.CloseMoreMenu",
    back = "CoreScripts.InGameMenu.ControllerBar.Back",
    respawnCharacter = "CoreScripts.InGameMenu.ControllerBar.RespawnCharacter",
    leave = "CoreScripts.InGameMenu.ControllerBar.Leave",
}
v1.validateProps = t.strictInterface({
    isMenuOpen = t.boolean,
    isMainPageMoreMenuOpen = t.boolean,
    currentPage = t.string,
    respawnDialogOpen = t.boolean,
    inputType = t.string,
    screenSize = t.Vector2,
    setControllerBarHeight = t.callback,
})

function v1.didMount(a1) -- Line: 39; upvalues: u45 (val), Constants (val)
    if a1:getHints(u45) then
        a1.props.setControllerBarHeight(Constants.ControllerBarHeight)
        return
    end

    a1.props.setControllerBarHeight(0)
end

function v1.didUpdate(a1) -- Line: 48; upvalues: u45 (val), Constants (val)
    if a1:getHints(u45) then
        a1.props.setControllerBarHeight(Constants.ControllerBarHeight)
        return
    end

    a1.props.setControllerBarHeight(0)
end

function v1.willUnmount(a1) -- Line: 57
    a1.props.setControllerBarHeight(0)
end

function v1:getHints(a2) -- Line: 61; upvalues: Constants (val)
    if self.props.inputType == Constants.InputType.Gamepad then
        if self.props.respawnDialogOpen then
            return {
                leftHint = {text = a2.cancel, keyCode = Enum.KeyCode.ButtonB},
                rightHints = {{text = a2.respawn, keyCode = Enum.KeyCode.ButtonA}},
            }
        end

        if self.props.isMenuOpen and self.props.currentPage == "MainPage" then
            local openMoreMenu = if self.props.isMainPageMoreMenuOpen then
                a2.closeMoreMenu
            else
                a2.openMoreMenu
            return {
                leftHint = {text = a2.back, keyCode = Enum.KeyCode.ButtonB},
                rightHints = {
                    {text = openMoreMenu, keyCode = Enum.KeyCode.ButtonL3},
                    {text = a2.respawnCharacter, keyCode = Enum.KeyCode.ButtonY},
                    {text = a2.leave, keyCode = Enum.KeyCode.ButtonX},
                },
            }
        end
    end

    return nil
end

function v1.render(a1) -- Line: 111; upvalues: withLocalization (val), u45 (val), Roact (val), ControllerBar (val)
    return withLocalization(u45)(function(a1_2) -- Line: 112; upvalues: a1 (val), Roact (upval), ControllerBar (upval)
        local v1 = a1:getHints(a1_2)

        if v1 then
            return Roact.createElement(ControllerBar, v1)
        end

        return nil
    end)
end

return RoactRodux.connect(
    function(a1, a2) -- Line: 122
        return {
            isMenuOpen = a1.isMenuOpen,
            isMainPageMoreMenuOpen = a1.isMainPageMoreMenuOpen,
            currentPage = a1.menuPage,
            respawnDialogOpen = a1.respawn.dialogOpen,
            inputType = a1.displayOptions.inputType,
            screenSize = a1.screenSize,
        }
    end,
    function(a1) -- Line: 133; upvalues: SetControllerBarHeight (val)
        return {
            setControllerBarHeight = function(a1_2) -- Line: 135; upvalues: a1 (val), SetControllerBarHeight (upval)
                a1(SetControllerBarHeight(a1_2))
            end,
        }
    end
)(v1)
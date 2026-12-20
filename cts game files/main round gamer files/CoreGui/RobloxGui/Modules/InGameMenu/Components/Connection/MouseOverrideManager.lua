-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.MouseOverrideManager
-- Decompile time: 2.91 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local Symbol = (require(CorePackages.Workspace.Packages.AppCommonLib)).Symbol
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local InGameMenuCursorOverride = Symbol.named("InGameMenuCursorOverride")
local InputType = Constants.InputType
local v1 = Roact.PureComponent:extend("MouseOverrideManager")
v1.validateProps = t.strictInterface({menuOpen = t.boolean, exitModalOpen = t.boolean, inputType = t.string})

function v1.render(a1) -- Line: 30; upvalues: Roact (val), ExternalEventConnection (val), UserInputService (val)
    local exitModalOpen = a1.props.exitModalOpen
    return Roact.createElement(
        ExternalEventConnection,
        {
            event = UserInputService:GetPropertyChangedSignal("OverrideMouseIconBehavior"),
            callback = function() -- Line: 35; upvalues: a1 (val), exitModalOpen (val), UserInputService (upval)
                if a1.props.menuOpen then
                    if UserInputService.OverrideMouseIconBehavior
                        == Enum.OverrideMouseIconBehavior.None then
                        a1:updateMouseIconOverride()
                    end
                elseif exitModalOpen
                    and UserInputService.OverrideMouseIconBehavior
                        == Enum.OverrideMouseIconBehavior.None then
                    a1:updateMouseIconOverride()
                end
            end,
        }
    )
end

function v1.init(a1) -- Line: 48
    a1.didOverrideMouse = false
end

function v1:updateMouseIconOverride()
    -- Line: 52
    -- upvalues: InputType (val), VRService (val), MouseIconOverrideService (val), InGameMenuCursorOverride (val)
    local exitModalOpen = self.props.exitModalOpen

    if not self.props.menuOpen and not exitModalOpen then
        if self.didOverrideMouse then
            self.didOverrideMouse = false
            MouseIconOverrideService.pop(InGameMenuCursorOverride)
        end

        return
    end

    self.didOverrideMouse = true

    if self.props.inputType ~= InputType.Gamepad and not VRService.VREnabled then
        MouseIconOverrideService.push(InGameMenuCursorOverride, Enum.OverrideMouseIconBehavior.ForceShow)
        return
    end

    MouseIconOverrideService.push(InGameMenuCursorOverride, Enum.OverrideMouseIconBehavior.ForceHide)
end

function v1.didMount(a1) -- Line: 68
    a1:updateMouseIconOverride()
end

function v1.didUpdate(a1) -- Line: 72
    a1:updateMouseIconOverride()
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 76
        return {
            menuOpen = a1.isMenuOpen,
            exitModalOpen = a1.nativeClosePrompt.closingApp,
            inputType = a1.displayOptions.inputType,
        }
    end,
    nil
)(v1)
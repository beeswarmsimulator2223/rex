-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage
-- Decompile time: 4.18 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local VRService = (require(CorePackages.Workspace.Packages.MockableProxyServices)).VRService
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local Controls = require(Parent.Resources.Controls)
local KeyboardControls = require(script.ControlLayouts.KeyboardControls)
local GamepadControls = require(script.ControlLayouts.GamepadControls)
local VRGamepadControlsWrapper = require(script.ControlLayouts.VRGamepadControlsWrapper)
local VRUtil = require(CorePackages.Workspace.Packages.VrCommon).VRUtil
local FocusHandler = require(Parent.Components.Connection.FocusHandler)
local v1 = Roact.PureComponent:extend("ControlsPage")
v1.validateProps = t.strictInterface({
    pageTitle = t.string,
    controlLayout = t.optional(t.string),
    canCaptureFocus = t.optional(t.boolean),
})

function v1.init(a1) -- Line: 33; upvalues: Roact (val)
    a1.closeButtonRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 37
    -- upvalues: Controls (val), Roact (val), KeyboardControls (val), VRService (val), VRUtil (val)
    -- upvalues: VRGamepadControlsWrapper (val), GamepadControls (val), FocusHandler (val), GuiService (val)
    local controlLayout = a1.props.controlLayout

    if controlLayout == Controls.ControlLayouts.KEYBOARD then
        return Roact.createElement(KeyboardControls)
    end

    if controlLayout ~= Controls.ControlLayouts.GAMEPAD then
        return nil
    end

    if VRService.VREnabled and VRUtil.getCurrentControllerType() == "Touch" then
        return Roact.createElement(VRGamepadControlsWrapper)
    end

    return Roact.createFragment({
        GamepadControls = Roact.createElement(
            GamepadControls,
            {closeButtonRef = a1.closeButtonRef}
        ),
        FocusHandler = Roact.createElement(
            FocusHandler,
            {
                isFocused = a1.props.canCaptureFocus,
                didFocus = function() -- Line: 52; upvalues: a1 (val), GuiService (upval)
                    local v1 = a1.closeButtonRef:getValue()
                    GuiService:AddSelectionParent("IGMControlsPage_CloseButtonSelectionGroup", v1)

                    GuiService.SelectedCoreObject = v1
                end,
                didBlur = function() -- Line: 57; upvalues: GuiService (upval)
                    GuiService:RemoveSelectionGroup("IGMControlsPage_CloseButtonSelectionGroup")
                end,
            }
        ),
    })
end

return RoactRodux.UNSTABLE_connect2(function(a1) -- Line: 69
    return {controlLayout = a1.controlLayout, canCaptureFocus = a1.menuPage == "Controls"}
end)(v1)
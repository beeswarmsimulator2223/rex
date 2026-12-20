-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.ContextActionsBinder
-- Decompile time: 4.75 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local SetPlayerListVisibility = require(Parent.Actions.SetPlayerListVisibility)
local ClosePlayerDropDown = require(Parent.Actions.ClosePlayerDropDown)
local FFlagPlayerListReduceRerenders = require(Parent.Flags.FFlagPlayerListReduceRerenders)
local v1 = Roact.PureComponent:extend("ContextActionsBinder")
local u48 = {
    Enum.UserInputType.Gamepad1,
    Enum.UserInputType.Gamepad2,
    Enum.UserInputType.Gamepad3,
    Enum.UserInputType.Gamepad4,
    Enum.UserInputType.Gamepad5,
    Enum.UserInputType.Gamepad6,
    Enum.UserInputType.Gamepad7,
    Enum.UserInputType.Gamepad8,
}

function v1.init(a1) -- Line: 34
    a1.boundPlayerListActions = false
end

function v1:bindActions() -- Line: 38; upvalues: ContextActionService (val), GuiService (val), u48 (val)
    local Tab = Enum.KeyCode.Tab
    ContextActionService:BindCoreAction(
        "RbxPlayerListToggle",
        function(a1, a2, a3) -- Line: 39; upvalues: self (val), GuiService (upval)
            if self.props.displayOptions.isSmallTouchDevice
                or GuiService.MenuIsOpen
                or a2 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            self.props.setVisibility(not self.props.displayOptions.isVisible)

            return Enum.ContextActionResult.Sink
        end,
        false,
        Tab
    )

    local v1 = unpack(u48)
    ContextActionService:BindCoreAction(
        "RbxPlayerListStopMovement",
        function(a1, a2, a3) -- Line: 54; upvalues: self (val)
            if self.props.displayOptions.isVisible
                and self.props.displayOptions.isTenFootInterface then
                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        v1
    )

    local ButtonB = Enum.KeyCode.ButtonB
    ContextActionService:BindCoreAction(
        "RbxPlayerListGamepadClose",
        function(a1, a2, a3) -- Line: 61; upvalues: self (val)
            if a2 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            if not self.props.displayOptions.isTenFootInterface
                and not self.props.displayOptions.isSmallTouchDevice then
                return Enum.ContextActionResult.Pass
            end

            if self.props.playerDropDown.isVisible then
                self.props.closePlayerDropDown()
                return Enum.ContextActionResult.Sink
            end

            if not self.props.displayOptions.isVisible then
                return Enum.ContextActionResult.Pass
            end

            self.props.setVisibility(false)

            return Enum.ContextActionResult.Sink
        end,
        false,
        ButtonB
    )

    self.boundPlayerListActions = true
end

function v1:unbindActions() -- Line: 86; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("RbxPlayerListToggle")
    ContextActionService:UnbindCoreAction("RbxPlayerListStopMovement")
    ContextActionService:UnbindCoreAction("RbxPlayerListGamepadClose")

    self.boundPlayerListActions = false
end

function v1.didMount(a1) -- Line: 93
    a1:bindActions()
end

function v1.render(a1) -- Line: 97
    return nil
end

function v1.willUnmount(a1) -- Line: 101
    if a1.boundPlayerListActions then
        a1:unbindActions()
    end
end

local function mapStateToProps(a1) -- Line: 107
    return {displayOptions = a1.displayOptions, playerDropDown = a1.playerDropDown}
end

local function mapDispatchToProps(a1) -- Line: 114; upvalues: SetPlayerListVisibility (val), ClosePlayerDropDown (val)
    return {
        setVisibility = function(a1_2) -- Line: 116; upvalues: a1 (val), SetPlayerListVisibility (upval)
            return a1(SetPlayerListVisibility(a1_2))
        end,
        closePlayerDropDown = function() -- Line: 119; upvalues: a1 (val), ClosePlayerDropDown (upval)
            return a1(ClosePlayerDropDown())
        end,
    }
end

if FFlagPlayerListReduceRerenders then
    return React.memo(RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v1))
end

return RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v1)
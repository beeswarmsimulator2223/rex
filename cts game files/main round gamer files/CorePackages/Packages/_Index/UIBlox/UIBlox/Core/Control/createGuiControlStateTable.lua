-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.createGuiControlStateTable
-- Decompile time: 2.67 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent
local ControlState = require(Parent_3.Enum.ControlState)
local ControlStateEvent = require(Parent_3.Enum.ControlStateEvent)
local StateTable = require(Parent_2.StateTable.StateTable)

return function(a1)
    -- Line: 17
    -- upvalues: StateTable (val), ControlState (val), ControlStateEvent (val)
    -- types: a1: function
    local new = StateTable.new
    local Initialize = ControlState.Initialize
    local v1 = {}
    local Initialize_2 = ControlState.Initialize
    local v2 = {}
    v2[ControlStateEvent.Idle] = {nextState = ControlState.Default}
    v2[ControlStateEvent.Enabled] = {nextState = ControlState.Default}
    v2[ControlStateEvent.Disabled] = {nextState = ControlState.Disabled}
    v1[Initialize_2] = v2
    local Default = ControlState.Default
    v2 = {}
    v2[ControlStateEvent.PrimaryPressed] = {nextState = ControlState.Pressed}
    v2[ControlStateEvent.PointerHover] = {nextState = ControlState.Hover}
    v2[ControlStateEvent.SelectionGained] = {nextState = ControlState.Selected}
    v2[ControlStateEvent.Disabled] = {nextState = ControlState.Disabled}
    v1[Default] = v2
    local Hover = ControlState.Hover
    v2 = {}
    v2[ControlStateEvent.SelectionGained] = {nextState = ControlState.Selected}
    v2[ControlStateEvent.PrimaryPressed] = {nextState = ControlState.Pressed}
    v2[ControlStateEvent.PointerHoverEnd] = {nextState = ControlState.Default}
    v2[ControlStateEvent.Disabled] = {nextState = ControlState.Disabled}
    v1[Hover] = v2
    local Pressed = ControlState.Pressed
    v2 = {}
    v2[ControlStateEvent.SelectionGained] = {nextState = ControlState.SelectedPressed}
    v2[ControlStateEvent.PrimaryReleasedHover] = {nextState = ControlState.Hover}
    v2[ControlStateEvent.PrimaryReleased] = {nextState = ControlState.Default}
    v2[ControlStateEvent.Disabled] = {nextState = ControlState.Disabled}
    v1[Pressed] = v2
    local Selected = ControlState.Selected
    v2 = {}
    v2[ControlStateEvent.SelectionLost] = {nextState = ControlState.Default}
    v2[ControlStateEvent.PrimaryPressed] = {nextState = ControlState.SelectedPressed}
    v2[ControlStateEvent.Disabled] = {nextState = ControlState.Disabled}
    v1[Selected] = v2
    local SelectedPressed = ControlState.SelectedPressed
    v2 = {}
    v2[ControlStateEvent.SelectionLost] = {nextState = ControlState.Default}
    v2[ControlStateEvent.PrimaryReleasedHover] = {nextState = ControlState.Selected}
    v2[ControlStateEvent.PrimaryReleased] = {nextState = ControlState.Selected}
    v2[ControlStateEvent.Disabled] = {nextState = ControlState.Disabled}
    v1[SelectedPressed] = v2
    local Disabled_7 = ControlState.Disabled
    v2 = {}
    v2[ControlStateEvent.Enabled] = {nextState = ControlState.Default}
    v1[Disabled_7] = v2
    local v3 = new(
        "GuiStateTable",
        Initialize,
        {},
        v1
    )

    v3:onStateChange(a1)

    return v3
end
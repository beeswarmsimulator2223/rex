-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Knob.Knob
-- Decompile time: 2.02 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local BaseKnob = require(Parent_4.BaseKnob)
local ControlState = require(Parent_2.Core.Control.Enum.ControlState)
local Colors = require(Parent.Style.Colors)
local u25 = {}
local v1 = {}
v1[ControlState.Default] = {Transparency = 0, Color = Colors.White}
v1[ControlState.Hover] = {Transparency = 0, Color = Colors.White}
v1[ControlState.Pressed] = {Transparency = 0, Color = Colors.Green}
v1[ControlState.Disabled] = {Transparency = 0, Color = Colors.Pumice}
v1[ControlState.Selected] = {Transparency = 0, Color = Colors.White}
v1[ControlState.SelectedPressed] = {Transparency = 0, Color = Colors.White}
u25.contextual = v1
v1 = {}
v1[ControlState.Default] = {Transparency = 0, Color = Colors.White}
v1[ControlState.Hover] = {Transparency = 0, Color = Colors.White}
v1[ControlState.Pressed] = {Transparency = 0, Color = Colors.Pumice}
v1[ControlState.Disabled] = {Transparency = 0, Color = Colors.Pumice}
v1[ControlState.Selected] = {Transparency = 0, Color = Colors.White}
v1[ControlState.SelectedPressed] = {Transparency = 0, Color = Colors.White}
u25.system = v1

local function buildKnob(a1) -- Line: 69; upvalues: Roact (val), u25 (val), Cryo (val), BaseKnob (val)
    return Roact.forwardRef(function(a1_2, a2)
        -- Line: 70
        -- upvalues: u25 (upval), a1 (val), Cryo (upval), Roact (upval), BaseKnob (upval)
        return Roact.createElement(
            BaseKnob,
            (Cryo.Dictionary.join(
                {},
                a1_2,
                {colorMap = u25[a1], forwardedRef = a2}
            ))
        )
    end)
end

local v2 = {}
local forwardRef = Roact.forwardRef
local u67 = "contextual"
v2.ContextualKnob = forwardRef(function(a1, a2)
    -- Line: 70
    -- upvalues: u25 (val), u67 (val), Cryo (val), Roact (val), BaseKnob (val)
    return Roact.createElement(
        BaseKnob,
        (Cryo.Dictionary.join(
            {},
            a1,
            {colorMap = u25[u67], forwardedRef = a2}
        ))
    )
end)
local forwardRef_2 = Roact.forwardRef
local u71 = "system"
v2.SystemKnob = forwardRef_2(function(a1, a2)
    -- Line: 70
    -- upvalues: u25 (val), u71 (val), Cryo (val), Roact (val), BaseKnob (val)
    return Roact.createElement(
        BaseKnob,
        (Cryo.Dictionary.join(
            {},
            a1,
            {colorMap = u25[u71], forwardedRef = a2}
        ))
    )
end)

return v2
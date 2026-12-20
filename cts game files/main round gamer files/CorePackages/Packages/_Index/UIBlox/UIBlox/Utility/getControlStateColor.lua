-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.getControlStateColor
-- Decompile time: 1.35 ms

local Parent = script.Parent.Parent
local ControlState = require(Parent.Core.Control.Enum.ControlState)

require(Parent.App.Style.StyleTypes)

return function(a1, a2) -- Line: 10; upvalues: ControlState (val)
    if a1 == ControlState.Initialize then
        return a2.Initialize
    end

    if a1 == ControlState.Default then
        return a2.Default
    end

    if a1 == ControlState.Pressed then
        return a2.Pressed
    end

    if a1 == ControlState.Hover then
        return a2.Hover
    end

    if a1 == ControlState.Selected then
        return a2.Selected
    end

    if a1 == ControlState.SelectedPressed then
        return a2.SelectedPressed
    end

    if a1 == ControlState.Disabled then
        return a2.Disabled
    end

    return nil
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Stores.GetInputModeStore.createInputModeStore
-- Decompile time: 4.56 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local InputMode = require(Parent_2.InputMode)

return function() -- Line: 14; upvalues: Signals (val), InputMode (val)
    local v1, u6 = Signals.createSignal((InputMode.last()))
    local v2, u13 = Signals.createSignal((InputMode.preferred()))

    InputMode.connect(function() -- Line: 18; upvalues: u6 (val), InputMode (upval), u13 (val)
        u6((InputMode.last()))
        u13((InputMode.preferred()))
    end)

    return {getLastInputType = v1, getPreferredInputType = v2}
end
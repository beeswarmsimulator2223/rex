-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.PanelContentHeightStore
-- Decompile time: 1.27 ms

local Parent = script.Parent.Parent.Parent
local v1, u10 = require(Parent.Signals).createSignal(0)

return {
    getBodyContentHeight = v1,
    setBodyContentHeight = u10,
    reset = function() -- Line: 21; upvalues: u10 (val)
        u10(0)
    end,
}
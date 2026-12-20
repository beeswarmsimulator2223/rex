-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Stores.GetUiSelectorSignalStore.createUiSelectorSignalStore
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("CoreGuiCommon")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 12; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(false)
    return {getVisibility = v1, setVisibility = v2}
end
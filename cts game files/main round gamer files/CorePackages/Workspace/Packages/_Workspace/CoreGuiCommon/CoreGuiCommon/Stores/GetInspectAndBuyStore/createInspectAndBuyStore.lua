-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Stores.GetInspectAndBuyStore.createInspectAndBuyStore
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("CoreGuiCommon")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 14; upvalues: createSignal (val)
    local v1, v2 = createSignal(false)
    return {getInspectAndBuyOpen = v1, setInspectAndBuyOpen = v2}
end
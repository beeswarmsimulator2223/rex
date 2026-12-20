-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createSelectionStore
-- Decompile time: 0.41 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 20; upvalues: createSignal (val)
    local v1, v2 = createSignal(nil)
    return {getSelectedCapture = v1, setSelectedCapture = v2}
end
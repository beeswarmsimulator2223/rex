-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.getSduiFocusActivationStore
-- Decompile time: 0.69 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local createSduiFocusActivationStore = require(SduiSharedUtilities.FocusNavigation.createSduiFocusActivationStore)
local u9 = nil

return function() -- Line: 8; upvalues: u9 (ref), createSduiFocusActivationStore (val)
    if u9 == nil then
        u9 = createSduiFocusActivationStore()
    end

    return u9
end
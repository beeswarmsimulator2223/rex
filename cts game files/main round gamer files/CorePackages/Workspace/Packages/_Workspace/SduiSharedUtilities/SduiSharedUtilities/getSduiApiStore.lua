-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.getSduiApiStore
-- Decompile time: 0.74 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local createSduiApiStore = require(SduiSharedUtilities.createSduiApiStore)
local u8 = nil

return function() -- Line: 9; upvalues: u8 (ref), createSduiApiStore (val)
    if u8 == nil then
        u8 = createSduiApiStore()
    end

    return u8
end
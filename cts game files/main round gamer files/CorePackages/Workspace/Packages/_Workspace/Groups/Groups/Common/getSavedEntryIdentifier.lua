-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.getSavedEntryIdentifier
-- Decompile time: 0.87 ms

local Parent = script:FindFirstAncestor("Groups").Parent
require(Parent.Signals)

local SduiSharedUtilities = require(Parent.SduiSharedUtilities)

return function(a1, a2, a3) -- Line: 8; upvalues: SduiSharedUtilities (val); types: a1: string, a2: string
    local v1 = SduiSharedUtilities.getSduiApiStore()

    if v1.getRootConfig(a1, a3, (("%*_%*"):format(a1, a2))) == nil
        and v1.getRootConfig(a1, a3, a1) ~= nil then
        return nil
    end

    return a2
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.updateLoginEntryData
-- Decompile time: 0.77 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 7; upvalues: AppStorageUtilities (val), Cryo (val); types: a1: string, a2: table
    local v1 = AppStorageUtilities.getPreviousAccountsList()
    local v2 = v1[a1]

    if v2 then
        v1[a1] = (Cryo.Dictionary.join(v2, a2))
    end

    AppStorageUtilities.setPreviousAccountsList(v1)

    return true
end
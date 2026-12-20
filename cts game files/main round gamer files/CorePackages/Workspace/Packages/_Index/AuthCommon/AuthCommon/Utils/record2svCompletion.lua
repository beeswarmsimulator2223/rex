-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.record2svCompletion
-- Decompile time: 0.66 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 7; upvalues: AppStorageUtilities (val), Cryo (val); types: a1: string
    if a1 ~= nil and a1 ~= "0" then
        local v1 = AppStorageUtilities.getPreviousAccountsList()
        local v2 = v1[a1]

        if not v2 then
            return false
        end

        v1[a1] = (Cryo.Dictionary.join(
            v2,
            {signInTimestamp = os.time()}
        ))
        AppStorageUtilities.setPreviousAccountsList(v1)

        return true
    end

    return false
end
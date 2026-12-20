-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.ensureLoginEntry
-- Decompile time: 2.04 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)

require(AuthCommon.Utils.PreviousAccountEntry)

local prunePreviousAccountsList = require(AuthCommon.Utils.prunePreviousAccountsList)
local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)
local FFlagFixPreviousAccountsListEntries = (require(Parent.SharedFlags)).FFlagFixPreviousAccountsListEntries

return function(a1, a2)
    -- Line: 15
    -- upvalues: AppStorageUtilities (val), FFlagFixPreviousAccountsListEntries (val), Cryo (val)
    -- upvalues: prunePreviousAccountsList (val)
    -- types: a1: string, a2: table
    if a1 ~= nil and a1 ~= "" and a1 ~= "0" and a1 ~= "-1" then
        if a2.username ~= nil and a2.username ~= "" then
            local displayName = if not a2.displayName then
                nil
            else
                if a2.displayName == "nil" then nil else a2.displayName
            local v1 = AppStorageUtilities.getPreviousAccountsList()
            local v2 = v1[a1]

            if not v2 then
                v1[a1] = {
                    showInAccountPicker = true,
                    userId = a1,
                    userIdentifier = a2.username,
                    username = a2.username,
                    displayName = displayName,
                    signInTimestamp = os.time(),
                }
                AppStorageUtilities.setPreviousAccountsList(v1)
                prunePreviousAccountsList()

                return true
            end

            local v3 = {username = a2.username, displayName = displayName}

            if FFlagFixPreviousAccountsListEntries then
                v3.userId = a1
            end

            v1[a1] = (Cryo.Dictionary.join(v2, v3))
            AppStorageUtilities.setPreviousAccountsList(v1)

            return true
        end

        return false
    end

    return false
end
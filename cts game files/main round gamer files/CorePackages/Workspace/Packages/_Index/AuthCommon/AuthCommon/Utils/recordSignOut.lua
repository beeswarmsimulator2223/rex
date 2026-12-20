-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.recordSignOut
-- Decompile time: 3.78 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)

require(AuthCommon.Utils.PreviousAccountEntry)

local User = require(AuthCommon.Thunks.User)
local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)
local prunePreviousAccountsList = require(AuthCommon.Utils.prunePreviousAccountsList)

return function(a1, a2)
    -- Line: 16
    -- upvalues: User (val), AppStorageUtilities (val), Cryo (val), prunePreviousAccountsList (val)
    -- types: a1: table?, a2: boolean?
    local join, v1, v2, v3, v4, v5, v6
    local v7 = a2 or true

    if a1 then
        v1 = {
            userId = a1.user_id,
            username = a1.username,
            displayName = a1.display_name,
        }
        v2 = AppStorageUtilities.getPreviousAccountsList()
        v3 = tostring(v1.userId)
        v4 = v2[v3]

        if v4 then
            join = Cryo.Dictionary.join
            v6 = {userId = v3, username = v1.username}
            v6.displayName = if not v1.displayName then
                ""
            else
                if v1.displayName == "nil" then "" else v1.displayName
            v6.signOutTimestamp = os.time()
            v6.showInAccountPicker = v7
            v2[v3] = (join(v4, v6))

            AppStorageUtilities.setPreviousAccountsList(v2)
            prunePreviousAccountsList()

            return true
        end

        v5 = {userId = v3, username = v1.username, userIdentifier = v1.username}
        v5.displayName = if not v1.displayName then
            ""
        else
            if v1.displayName == "nil" then "" else v1.displayName
        v5.signOutTimestamp = os.time()
        v5.showInAccountPicker = v7
        v2[v3] = v5

        AppStorageUtilities.setPreviousAccountsList(v2)
        prunePreviousAccountsList()

        return true
    end

    v2 = User.fromLocalStorage()

    if v2 ~= nil and v2.userId ~= -1 then
        if v2.username ~= nil and v2.username ~= "" then
            v1 = v2
            v2 = AppStorageUtilities.getPreviousAccountsList()
            v3 = tostring(v1.userId)
            v4 = v2[v3]

            if not v4 then
                v5 = {userId = v3, username = v1.username, userIdentifier = v1.username}
                v5.displayName = if not v1.displayName then
                    ""
                else
                    if v1.displayName == "nil" then "" else v1.displayName
                v5.signOutTimestamp = os.time()
                v5.showInAccountPicker = v7
                v2[v3] = v5

                AppStorageUtilities.setPreviousAccountsList(v2)
                prunePreviousAccountsList()

                return true
            end

            join = Cryo.Dictionary.join
            v6 = {userId = v3, username = v1.username}
            v6.displayName = if not v1.displayName then
                ""
            else
                if v1.displayName == "nil" then "" else v1.displayName
            v6.signOutTimestamp = os.time()
            v6.showInAccountPicker = v7
            v2[v3] = (join(v4, v6))

            AppStorageUtilities.setPreviousAccountsList(v2)
            prunePreviousAccountsList()

            return true
        end
    end
end
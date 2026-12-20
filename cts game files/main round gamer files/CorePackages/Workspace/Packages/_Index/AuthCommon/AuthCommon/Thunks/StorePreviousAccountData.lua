-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.StorePreviousAccountData
-- Decompile time: 1.88 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local User = require(AuthCommon.Thunks.User)
local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)
local FFlagFixPreviousAccountsListEntries = (require(Parent.SharedFlags)).FFlagFixPreviousAccountsListEntries

return function()
    -- Line: 8
    -- upvalues: User (val), AppStorageUtilities (val), FFlagFixPreviousAccountsListEntries (val), Cryo (val)
    local v1 = User.fromLocalStorage()

    if v1 ~= nil and v1.userId ~= -1 then
        if v1.username ~= nil and v1.username ~= "" then
            local v2 = AppStorageUtilities.getPreviousAccountsList()
            local v3 = tostring(v1.userId)
            local v4 = {username = v1.username}
            v4.displayName = if not v1.displayName then
                ""
            else
                if v1.displayName == "nil" then "" else v1.displayName
            v4.timestamp = os.time()

            if not FFlagFixPreviousAccountsListEntries then
                v2[v3] = v4
            else
                v4.userId = v3
                v2[v3] = (Cryo.Dictionary.join(
                    v2[v3] or {},
                    v4
                ))
            end

            AppStorageUtilities.setPreviousAccountsList(v2)
            AppStorageUtilities.flush()
        end
    end
end
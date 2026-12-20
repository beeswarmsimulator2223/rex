-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.getSignedOutAccounts
-- Decompile time: 2.73 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)

require(AuthCommon.Utils.PreviousAccountEntry)

local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)
local GetFFlagShowInvoluntarilySignedOutAccounts = require(Parent.SharedFlags).GetFFlagShowInvoluntarilySignedOutAccounts
local FFlagFixPreviousAccountsListEntries = (require(Parent.SharedFlags)).FFlagFixPreviousAccountsListEntries

local function subarray(a1, a2, a3) -- Line: 13
    local v1 = {}

    for i = a2, a3 do
        table.insert(v1, a1[i])
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: AppStorageUtilities (val), GetFFlagShowInvoluntarilySignedOutAccounts (val), Cryo (val)
    -- upvalues: FFlagFixPreviousAccountsListEntries (val)
    -- types: a1: number, a2: table?, a3: boolean?
    local v1
    local v2 = AppStorageUtilities.getPreviousAccountsList()
    local u7 = GetFFlagShowInvoluntarilySignedOutAccounts()
    local v3 = Cryo.List.filter(
        Cryo.Dictionary.values(v2),
        function(a1) -- Line: 30; upvalues: FFlagFixPreviousAccountsListEntries (upval), u7 (val), a2 (val), a3 (val)
            local v1, v2

            if not FFlagFixPreviousAccountsListEntries then
                if not u7 then
                    return a1.signOutTimestamp
                end

                v1 = false

                if a2 ~= nil then
                    v1 = false

                    if a1.userId ~= nil then
                        v1 = a2[a1.userId] == true
                    end
                end

                v2 = false

                if a3 == true then
                    v2 = a1.showInAccountPicker == false
                end

                return not v1 and not v2
            end

            local userId = a1.userId

            if userId ~= nil and userId ~= "" then
                if not u7 then
                    return a1.signOutTimestamp
                end

                v1 = false

                if a2 ~= nil then
                    v1 = false

                    if a1.userId ~= nil then
                        v1 = a2[a1.userId] == true
                    end
                end

                v2 = false

                if a3 == true then
                    v2 = a1.showInAccountPicker == false
                end

                return not v1 and not v2
            end

            return false
        end
    )

    if not (if not u7 then
        Cryo.List.sort(
            v3,
            function(a1, a2) -- Line: 62
                return a2.signOutTimestamp < a1.signOutTimestamp
            end
        )
    else
        Cryo.List.sort(
            v3,
            function(a1, a2) -- Line: 53
                local signOutTimestamp = a1.signOutTimestamp or a1.signInTimestamp or 0
                local signOutTimestamp_2 = a2.signOutTimestamp or a2.signInTimestamp or 0

                return signOutTimestamp_2 < signOutTimestamp
            end
        )) then
        return {}
    end

    local v4 = {}

    for i = 1, (math.min(a1, #v1)) do
        table.insert(v4, v1[i])
    end

    return v4
end
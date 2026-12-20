-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.prunePreviousAccountsList
-- Decompile time: 2.99 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)
local u18 = game:DefineFastInt("DefaultMaxPruneAccounts", 50)

require(AuthCommon.Utils.PreviousAccountEntry)

return function() -- Line: 10; upvalues: AppStorageUtilities (val), Cryo (val), u18 (val)
    local v1 = Cryo.Dictionary.values((AppStorageUtilities.getPreviousAccountsList()))
    local v2 = Cryo.List.filter(
        v1,
        function(a1) -- Line: 13
            return a1.signOutTimestamp == nil
        end
    )
    local v3 = Cryo.List.filter(
        v1,
        function(a1) -- Line: 16
            return a1.signOutTimestamp ~= nil
        end
    )

    if #v3 <= u18 then
        return true
    end

    v3 = Cryo.List.sort(
        v3,
        function(a1, a2) -- Line: 28
            return a2.signOutTimestamp < a1.signOutTimestamp
        end
    )
    local v4 = {}
    local v5 = 0

    for i, v in ipairs(v3) do
        if u18 <= v5 then
            break
        end

        if v.userId then
            v4[v.userId] = v
        end

        v5 = v5 + 1
    end

    for i2, i3 in ipairs(v2) do
        if i3.userId then
            v4[i3.userId] = i3
        end
    end

    AppStorageUtilities.setPreviousAccountsList(v4)

    return true
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.searchUsers
-- Decompile time: 2.99 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Promise = require(PurchasePrompt.Promise)

require(PurchasePrompt.types)

return function(a1, a2) -- Line: 7; upvalues: Promise (val), PurchaseError (val); types: a2: string
    return (a1.searchUsers(a2)):andThen(function(a1) -- Line: 8; upvalues: Promise (upval), PurchaseError (upval)
        if type(a1) == "table" and type(a1.data) == "table" then
            local displayName, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1.data, v3, v4 do
                v1 = {userId = j.id}
                displayName = j.displayName or j.name
                v1.displayName = displayName

                table.insert(v2, v1)
            end

            return v2
        end

        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
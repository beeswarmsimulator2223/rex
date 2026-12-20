-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.updateVIPServerConfiguration
-- Decompile time: 4.23 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Promise = require(PurchasePrompt.Promise)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

require(PurchasePrompt.types)

local function expectField(a1, a2)
    -- Line: 8
    -- upvalues: Promise (val), PurchaseError (val)
    -- types: a1: string, a2: string
    return function(a1_2) -- Line: 9; upvalues: a1 (val), a2 (val), Promise (upval), PurchaseError (upval)
        if type(a1_2) == "table" and (type(a1_2[a1])) == a2 then
            return a1_2
        end

        return Promise.reject(PurchaseError.UnknownFailure)
    end
end

return function(a1, a2, a3) -- Line: 17; upvalues: Promise (val), PurchaseError (val); types: a2: number
    local v1 = {friendsAllowed = a3.friendsAllowed}
    local v2 = #a3.usersToAdd

    if v2 > 0 then
        v2 = {}

        for i, j in a3.usersToAdd do
            table.insert(v2, (tostring(j)))
        end

        v1.usersToAdd = v2
    end

    v2 = {}
    local v3 = a1.updateVIPServerPermissions(a2, v1)
    local u37 = "friendsAllowed"
    local u38 = "boolean"
    v2[1] = v3:andThen(function(a1) -- Line: 9; upvalues: u37 (val), u38 (val), Promise (upval), PurchaseError (upval)
        if type(a1) == "table" and (type(a1[u37])) == u38 then
            return a1
        end

        return Promise.reject(PurchaseError.UnknownFailure)
    end)
    local u43 = nil

    if a3.name ~= nil then
        local v4 = a1.updateVIPServer(
            a2,
            {name = a3.name}
        )
        local u53 = "name"
        local u54 = "string"
        v4 = v4:andThen(function(a1)
            -- Line: 9
            -- upvalues: u53 (val), u54 (val), Promise (upval), PurchaseError (upval)
            if type(a1) == "table" and (type(a1[u53])) == u54 then
                return a1
            end

            return Promise.reject(PurchaseError.UnknownFailure)
        end)
        v4 = v4:andThen(function(a1) -- Line: 42; upvalues: u43 (ref)
            u43 = a1.name
        end)

        table.insert(v2, v4)
    end

    return ((Promise.all(v2)):andThen(function() -- Line: 48; upvalues: u43 (ref)
        return u43
    end))
end
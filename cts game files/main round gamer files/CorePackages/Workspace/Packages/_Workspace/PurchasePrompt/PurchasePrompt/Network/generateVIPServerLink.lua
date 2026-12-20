-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.generateVIPServerLink
-- Decompile time: 1.30 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Promise = require(PurchasePrompt.Promise)

return function(a1, a2) -- Line: 6; upvalues: Promise (val), PurchaseError (val); types: a2: number
    return (a1.updateVIPServer(
        a2,
        {newJoinCode = true}
    )):andThen(function(a1) -- Line: 7; upvalues: Promise (upval), PurchaseError (upval)
        if type(a1) == "table" and type(a1.link) == "string" then
            return a1.link
        end

        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
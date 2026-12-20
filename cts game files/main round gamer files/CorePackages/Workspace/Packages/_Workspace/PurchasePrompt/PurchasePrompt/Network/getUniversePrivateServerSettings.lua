-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getUniversePrivateServerSettings
-- Decompile time: 1.64 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1, a2) -- Line: 5; upvalues: Promise (val), PurchaseError (val); types: a2: number
    return (a1.getUniversePrivateServerSettings(a2)):andThen(
        function(a1) -- Line: 6; upvalues: Promise (upval), PurchaseError (upval)
            local privateServerData = a1.privateServerData

            if privateServerData == nil then
                return Promise.reject(PurchaseError.UnknownFailureNoItemName)
            end

            if privateServerData.isAvailable == false then
                return Promise.reject(PurchaseError.VIPServerUnavailable)
            end

            return Promise.resolve(a1)
        end,
        function() -- Line: 14; upvalues: Promise (upval), PurchaseError (upval)
            return Promise.reject(PurchaseError.UnknownFailureNoItemName)
        end
    )
end
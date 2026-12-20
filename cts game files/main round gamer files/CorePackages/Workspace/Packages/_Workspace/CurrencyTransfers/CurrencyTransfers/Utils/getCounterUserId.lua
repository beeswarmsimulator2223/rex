-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.getCounterUserId
-- Decompile time: 0.64 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)

require(CurrencyTransfers.Stores.createTransferStore)

return function(a1, a2) -- Line: 10; upvalues: TransferDirection (val)
    local v1

    if a2 == TransferDirection.Send then
        v1 = a1.getRecipient(false)

        if v1 then
            return v1.targetId
        end

        return nil
    end

    v1 = a1.getSender(false)

    if v1 then
        return v1.targetId
    end

    return nil
end
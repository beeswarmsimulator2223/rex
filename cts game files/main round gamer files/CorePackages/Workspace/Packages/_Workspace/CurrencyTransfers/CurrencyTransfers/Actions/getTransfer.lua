-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.getTransfer
-- Decompile time: 2.03 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local getTransferRequestByIdRequest = require(CurrencyTransfers.NetworkRequests.getTransferRequestByIdRequest)
require(CurrencyTransfers.Models.GetTransferByIdModel)
require(CurrencyTransfers.Models.ErrorTransferModel)

local handleGetError = require(CurrencyTransfers.Actions.handleGetError)

return function(a1) -- Line: 12; upvalues: handleGetError (val), getTransferRequestByIdRequest (val)
    local v1 = a1.getNetworkImpl()
    local setRobuxTransfer = a1.setRobuxTransfer
    local v2 = a1.getTransferRequestId(false)

    if v2 then
        return ((getTransferRequestByIdRequest(
            {transferRequestId = v2},
            nil,
            v1
        )):andThen(function(a1_2) -- Line: 27; upvalues: setRobuxTransfer (val), handleGetError (upval), a1 (val)
            if a1_2 and a1_2.transfer then
                setRobuxTransfer(a1_2.transfer)
                return
            end

            handleGetError(a1, nil)
        end)):catch(function(a1_2) -- Line: 34; upvalues: handleGetError (upval), a1 (val)
            if typeof(a1_2) == "table" and a1_2.errorMessage then
                handleGetError(a1, a1_2)
                return
            end

            handleGetError(a1, nil)
        end)
    end

    handleGetError(a1, nil)
end
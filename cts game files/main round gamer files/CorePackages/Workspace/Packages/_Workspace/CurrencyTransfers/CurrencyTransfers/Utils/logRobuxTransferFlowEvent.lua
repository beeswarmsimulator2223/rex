-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.logRobuxTransferFlowEvent
-- Decompile time: 1.15 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
require(CurrencyTransfers.Stores.createTransferStore)

local buildRobuxTransferFlowPayload = require(CurrencyTransfers.Utils.buildRobuxTransferFlowPayload)
local sendRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.sendRobuxTransferFlowEvent)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: buildRobuxTransferFlowPayload (val), sendRobuxTransferFlowEvent (val)
    -- types: a2: string, a3: table?
    local v1 = buildRobuxTransferFlowPayload(a1, a2)

    if a3 then
        for k, v in pairs(a3) do
            v1[k] = v
        end
    end

    sendRobuxTransferFlowEvent(v1)
end
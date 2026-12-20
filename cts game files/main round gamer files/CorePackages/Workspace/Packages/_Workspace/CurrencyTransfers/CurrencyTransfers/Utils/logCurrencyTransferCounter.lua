-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.logCurrencyTransferCounter
-- Decompile time: 1.08 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

require(CurrencyTransfers.Stores.createTransferStore)

return function(a1, a2, a3) -- Line: 9; upvalues: LoggingProtocol (val); types: a3: table?
    local v1 = a1.getDirection(false)
    local v2 = a1.getTransferOrigination(false)
    local v3 = {direction = if not v1 then "unknown" else tostring(v1)}
    v3.transferOrigination = if not v2 then "unknown" else tostring(v2)

    if a3 then
        for i, j in a3 do
            v3[i] = j
        end
    end

    LoggingProtocol.default:logRobloxTelemetryCounter(a2, 1, v3)
end
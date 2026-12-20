-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.sendRobuxTransferFlowEvent
-- Decompile time: 0.83 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local default = require(Parent.LoggingProtocol).default
local RobuxTransferFlowTelemetry = require(CurrencyTransfers.Events.RobuxTransferFlowTelemetry)

function sendRobuxTransferFlowEvent(a1)
    -- Line: 7
    -- upvalues: default (val), RobuxTransferFlowTelemetry (val)
    -- types: a1: table
    default:logRobloxTelemetryEvent(
        RobuxTransferFlowTelemetry.RobuxTransferFlowEvent,
        {
            default.StandardizedFields.addOsInfo,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        },
        a1,
        "RobuxTransferFlow"
    )
end

return sendRobuxTransferFlowEvent
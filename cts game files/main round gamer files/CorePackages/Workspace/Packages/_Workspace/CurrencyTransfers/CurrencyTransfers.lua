-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers
-- Decompile time: 3.02 ms

local TransferDirection = require(script.Enums.TransferDirection)
local TransferOrigination = require(script.Enums.TransferOrigination)

return {
    TransferRobuxFlow = require(script.Flows.TransferRobuxFlow),
    InExperienceTransferFlow = require(script.Flows.InExperienceTransferFlow),
    renderInExperienceTransferApp = function() -- Line: 16
        require(script.renderInExperienceTransferApp)()
    end,
    Enums = {TransferDirection = TransferDirection, TransferOrigination = TransferOrigination},
    GetFFlagCurrencyTransferUseRoactNetworking = require(script.Flags.GetFFlagCurrencyTransferUseRoactNetworking),
    IncomingTransferHomepagePromptDismiss = {
        createCallbacks = function(a1) -- Line: 29
            return require(script.Utils.IncomingTransferHomepagePromptDismiss).createCallbacks(a1)
        end,
    },
    registerCurrencyTransferSduiActions = require(script.Actions.registerCurrencyTransferSduiActions),
    ["jest.config"] = script["jest.config"],
}
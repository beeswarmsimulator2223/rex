-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.registerCurrencyTransferSduiActions
-- Decompile time: 1.61 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local FFlagSduiOpenIncomingTransferUpsellAction = (require(Parent.SharedFlags)).FFlagSduiOpenIncomingTransferUpsellAction
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

return function()
    -- Line: 14
    -- upvalues: FFlagSduiOpenIncomingTransferUpsellAction (val), SduiActionType (val), CurrencyTransfers (val)
    -- upvalues: getSduiActionHandlerRegistry (val)
    if not FFlagSduiOpenIncomingTransferUpsellAction then
        return
    end

    local v1 = {}
    v1[SduiActionType.OpenIncomingTransferUpsell] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 21; upvalues: CurrencyTransfers (upval)
            return require(CurrencyTransfers.Actions.SduiOpenIncomingTransferUpsellAction)
        end,
    }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end
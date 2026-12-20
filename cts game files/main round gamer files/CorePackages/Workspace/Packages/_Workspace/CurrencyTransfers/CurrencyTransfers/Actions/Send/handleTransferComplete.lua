-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.Send.handleTransferComplete
-- Decompile time: 2.28 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

require(CurrencyTransfers.Stores.createTransferStore)

local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local GetFFlagCurrencyTransferSignalRecipientOnComplete = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferSignalRecipientOnComplete)

return function(a1)
    -- Line: 13
    -- upvalues: TransferOrigination (val), Players (val), MarketplaceService (val)
    -- upvalues: GetFFlagCurrencyTransferSignalRecipientOnComplete (val), PromptState (val)
    local v1 = a1.getTransferOrigination(false)
    local setPromptState = a1.setPromptState
    local triggerOnClose = a1.triggerOnClose

    if v1 == TransferOrigination.InExperience then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            pcall(function() -- Line: 21; upvalues: MarketplaceService (upval), LocalPlayer (val)
                MarketplaceService:SignalRobuxTransferCompleted(LocalPlayer.UserId)
            end)
        end

        if GetFFlagCurrencyTransferSignalRecipientOnComplete() then
            local u18 = a1.getRecipient(false)

            if u18 then
                pcall(function() -- Line: 29; upvalues: MarketplaceService (upval), u18 (val)
                    MarketplaceService:SignalRobuxTransferCompleted(u18.targetId)
                end)
            end
        end
    end

    setPromptState(PromptState.TransferComplete)
    triggerOnClose()
end
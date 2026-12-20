-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.handleNativePurchaseFailureOrCancel
-- Decompile time: 1.85 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Counter = require(PurchasePrompt.Enums.Counter)
local sendCounter = require(PurchasePrompt.Thunks.sendCounter)
local Network = require(PurchasePrompt.Services.Network)
local Analytics = require(PurchasePrompt.Services.Analytics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local Thunk = require(PurchasePrompt.Thunk)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local u40 = {Analytics, Network, ExternalSettings}

return function()
    -- Line: 21
    -- upvalues: Thunk (val), u40 (val), PromptState (val), ErrorOccurred (val), PurchaseError (val), sendCounter (val)
    -- upvalues: Counter (val)
    return Thunk.new(
        script.Name,
        u40,
        function(a1, a2)
            -- Line: 22
            -- upvalues: PromptState (upval), ErrorOccurred (upval), PurchaseError (upval), sendCounter (upval)
            -- upvalues: Counter (upval)
            if a1:getState().promptState == PromptState.BlackbirdUpsellInProgress then
                return
            end

            a1:dispatch((ErrorOccurred(PurchaseError.InvalidFundsUnknown)))
            a1:dispatch((sendCounter(Counter.UpsellFailedNativePurchase)))
        end
    )
end
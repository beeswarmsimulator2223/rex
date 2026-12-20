-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.initiateAvatarCreationFeePurchase
-- Decompile time: 6.11 ms

local Parent = script.Parent.Parent
local RequestAvatarCreationFeePurchase = require(Parent.Actions.RequestAvatarCreationFeePurchase)
local Promise = require(Parent.Promise)
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local ExternalSettings = require(Parent.Services.ExternalSettings)
local getBalanceInfo = require(Parent.Network.getBalanceInfo)
local getAccountInfo = require(Parent.Network.getAccountInfo)
local ErrorOccurred = require(Parent.Actions.ErrorOccurred)
local getUnifiedPurchaseFlowEligibility = require(Parent.Network.getUnifiedPurchaseFlowEligibility)
local resolvePromptState = require(script.Parent.resolvePromptState)
local u42 = {Network, ExternalSettings}

return function(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: Thunk (val), u42 (val), Network (val), ExternalSettings (val), RequestAvatarCreationFeePurchase (val)
    -- upvalues: Promise (val), getAccountInfo (val), getBalanceInfo (val), getUnifiedPurchaseFlowEligibility (val)
    -- upvalues: resolvePromptState (val), ErrorOccurred (val)
    return Thunk.new(
        script.Name,
        u42,
        function(a1_2, a2_2)
            -- Line: 25
            -- upvalues: Network (upval), ExternalSettings (upval), RequestAvatarCreationFeePurchase (upval), a3 (val)
            -- upvalues: a2 (val), Promise (upval), getAccountInfo (upval), getBalanceInfo (upval)
            -- upvalues: getUnifiedPurchaseFlowEligibility (upval), a4 (val), a1 (val), resolvePromptState (upval)
            -- upvalues: ErrorOccurred (upval)
            local v1 = a2_2[Network]
            local v2 = a2_2[ExternalSettings]

            a1_2:dispatch((RequestAvatarCreationFeePurchase(a3, a2)))

            return ((Promise.all({
                accountInfo = getAccountInfo(v1, v2),
                balanceInfo = getBalanceInfo(v1, v2, true),
                isUserEligibleForUnifiedPurchaseFlow = getUnifiedPurchaseFlowEligibility(v1),
            })):andThen(function(a1_3)
                -- Line: 36
                -- upvalues: a4 (upval), a1 (upval), a1_2 (val), resolvePromptState (upval)
                local v1 = {PriceInRobux = a4, Name = a1.name, Description = a1.description}
                a1_2:dispatch((resolvePromptState(v1, a1_3.accountInfo, a1_3.balanceInfo, false, true, a4, a1_3.isUserEligibleForUnifiedPurchaseFlow)))
            end)):catch(function(a1) -- Line: 54; upvalues: a1_2 (val), ErrorOccurred (upval)
                a1_2:dispatch((ErrorOccurred(a1)))
            end)
        end
    )
end
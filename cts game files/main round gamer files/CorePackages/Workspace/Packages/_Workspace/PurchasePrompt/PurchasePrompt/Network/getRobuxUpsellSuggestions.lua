-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getRobuxUpsellSuggestions
-- Decompile time: 3.02 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Promise = require(PurchasePrompt.Promise)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

require(PurchasePrompt.Enums.PaymentPlatform)

local paymentPlatformToUpsellPlatform = require(PurchasePrompt.Utils.paymentPlatformToUpsellPlatform)
game:GetService("HttpService")

local GetUpsellSuggestions = require(Parent.PurchasePromptDeps).IAPExperience.Api.PaymentsGateway.GetUpsellSuggestions
local UpsellSuggestionsAPIMaxPackages = (require(Parent.SharedFlags)).UpsellSuggestionsAPIMaxPackages

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 15
    -- upvalues: paymentPlatformToUpsellPlatform (val), Promise (val), GetUpsellSuggestions (val)
    -- upvalues: UpsellSuggestionsAPIMaxPackages (val), PurchaseError (val)
    -- types: a1: number, a2: number, a3: string, a4: boolean, a5: number?, a6: string?, a7: number?, a8: string?
    local u10 = paymentPlatformToUpsellPlatform(a3)
    return (Promise.new(function(a1_2, a2_2)
        -- Line: 28
        -- upvalues: GetUpsellSuggestions (upval), u10 (val), a2 (val), a1 (val)
        -- upvalues: UpsellSuggestionsAPIMaxPackages (upval), a5 (val), a6 (val), a7 (val), a8 (val), a4 (val)
        -- upvalues: PurchaseError (upval)
        spawn(function()
            -- Line: 30
            -- upvalues: GetUpsellSuggestions (upval), u10 (upval), a2 (upval), a1 (upval)
            -- upvalues: UpsellSuggestionsAPIMaxPackages (upval), a5 (upval), a6 (upval), a7 (upval), a8 (upval)
            -- upvalues: a4 (upval), a2_2 (val), PurchaseError (upval), a1_2 (val)
            local v1, v2 = GetUpsellSuggestions(u10, a2, a1, UpsellSuggestionsAPIMaxPackages, a5, a6, a7, a8, a4)

            if not v1 then
                return a2_2(PurchaseError.UnknownFailure)
            end

            if v2 and v2.products and #v2.products ~= 0 then
                return a1_2(v2)
            end

            return a2_2(PurchaseError.UnknownFailure)
        end)
    end))
end
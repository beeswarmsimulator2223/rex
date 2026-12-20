-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Test.MockStore
-- Decompile time: 2.63 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local Reducer = require(PurchasePrompt.Reducers.Reducer)
local ABTest = require(PurchasePrompt.Services.ABTest)
local Network = require(PurchasePrompt.Services.Network)
local Analytics = require(PurchasePrompt.Services.Analytics)
local PlatformInterface = require(PurchasePrompt.Services.PlatformInterface)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local Thunk = require(PurchasePrompt.Thunk)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)

return {
    getMockPurchaseFlow = function(a1) -- Line: 17; upvalues: PurchaseFlow (val)
        return a1 or PurchaseFlow.Product
    end,
    getMockNativeUpsell = function(a1, a2, a3) -- Line: 21; types: a1: string?, a2: string?, a3: number?
        return {robuxProductId = "testRobuxProductId", productId = "testProductId", robuxPurchaseAmount = 500}
    end,
    getMockRobuxUpsellSuggestions = function(a1) -- Line: 29
        return {
            selection = 1,
            products = a1
                or {
                    {
                        providerId = "testRobuxProductId",
                        productId = "testProductId",
                        robuxAmount = 500,
                        robuxAmountBeforeBonus = 450,
                        price = "4.99",
                    },
                },
        }
    end,
    getMockStore = function()
        -- Line: 44
        -- upvalues: ABTest (val), Network (val), Analytics (val), PlatformInterface (val), ExternalSettings (val)
        -- upvalues: Rodux (val), Reducer (val), Thunk (val)
        return Rodux.Store.new(
            Reducer,
            {},
            {
                Thunk.middleware({
                    [ABTest] = ABTest.new(),
                    [Network] = Network.new(),
                    [Analytics] = Analytics.new(),
                    [PlatformInterface] = PlatformInterface.new(),
                    [ExternalSettings] = ExternalSettings.new(),
                }),
            }
        )
    end,
}
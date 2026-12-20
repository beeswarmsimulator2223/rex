-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.sendCounter
-- Decompile time: 4.16 ms

local Parent = script.Parent.Parent
local Counter = require(Parent.Enums.Counter)
local PurchaseFlow = require(Parent.Enums.PurchaseFlow)
local PaymentPlatform = require(Parent.Enums.PaymentPlatform)
local Analytics = require(Parent.Services.Analytics)
local ExternalSettings = require(Parent.Services.ExternalSettings)
local getPaymentPlatform = require(Parent.Utils.getPaymentPlatform)
local getCounterCombinations = require(Parent.Utils.getCounterCombinations)
local SelectedRobuxPackage = require(Parent.Utils.SelectedRobuxPackage)
local Thunk = require(Parent.Thunk)
local u38 = {Analytics, ExternalSettings}

return function(a1)
    -- Line: 23
    -- upvalues: Thunk (val), u38 (val), Analytics (val), ExternalSettings (val), Counter (val), PurchaseFlow (val)
    -- upvalues: SelectedRobuxPackage (val), getPaymentPlatform (val), PaymentPlatform (val)
    -- upvalues: getCounterCombinations (val)
    return Thunk.new(
        script.Name,
        u38,
        function(a1_2, a2)
            -- Line: 24
            -- upvalues: Analytics (upval), ExternalSettings (upval), Counter (upval), a1 (val), PurchaseFlow (upval)
            -- upvalues: SelectedRobuxPackage (upval), getPaymentPlatform (upval), PaymentPlatform (upval)
            -- upvalues: getCounterCombinations (upval)
            local v1 = a2[Analytics]
            local v2 = a2[ExternalSettings]
            local v3 = Counter.toRawValue(a1)
            local v4 = a1_2:getState()
            local purchaseFlow = v4.purchaseFlow
            local v5 = if purchaseFlow == nil then nil else PurchaseFlow.toRawValue(purchaseFlow)
            local v6 = SelectedRobuxPackage.getRobuxPurchaseAmount(v4)
            local v7 = v2.getPlatform()
            local v8 = getPaymentPlatform(v7)
            local v9 = PaymentPlatform.toRawValue(v8)

            for i, j in (getCounterCombinations("PurchasePrompt", v3, v9, v5, v6)) do
                v1.sendCounter(j)
            end
        end
    )
end
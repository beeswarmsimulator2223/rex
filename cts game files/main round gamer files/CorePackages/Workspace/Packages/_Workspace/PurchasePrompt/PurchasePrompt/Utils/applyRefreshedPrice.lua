-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.applyRefreshedPrice
-- Decompile time: 1.46 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local RefreshExpectedPrice = require(PurchasePrompt.Actions.RefreshExpectedPrice)
local SetProductPayload = require(PurchasePrompt.Actions.SetProductPayload)

return function(a1, a2) -- Line: 6; upvalues: RefreshExpectedPrice (val), SetProductPayload (val); types: a2: number
    a1:dispatch((RefreshExpectedPrice(a2)))

    local productPayload = a1:getState().productPayload

    if productPayload then
        local v1 = table.clone(productPayload)
        v1.expectedPrice = a2

        a1:dispatch((SetProductPayload(v1)))
    end
end
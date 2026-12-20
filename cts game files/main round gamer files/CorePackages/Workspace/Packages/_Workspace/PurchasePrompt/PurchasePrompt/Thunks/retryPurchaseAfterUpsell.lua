-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.retryPurchaseAfterUpsell
-- Decompile time: 1.21 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Thunk = require(PurchasePrompt.Thunk)
local dispatchPurchaseForProductPayload = require(PurchasePrompt.Utils.dispatchPurchaseForProductPayload)
local u12 = {}

return function() -- Line: 11; upvalues: Thunk (val), u12 (val), dispatchPurchaseForProductPayload (val)
    return Thunk.new(
        script.Name,
        u12,
        function(a1, a2) -- Line: 12; upvalues: dispatchPurchaseForProductPayload (upval)
            local productPayload = (a1:getState()).productPayload
            dispatchPurchaseForProductPayload(
                function(a1_2) -- Line: 16; upvalues: a1 (val)
                    a1:dispatch(a1_2)
                end,
                productPayload,
                nil,
                true
            )
        end
    )
end
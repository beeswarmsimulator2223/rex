-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getInGameItemCartPricingRequestedItems
-- Decompile time: 11.07 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
require(PurchasePrompt.types)

return function(a1) -- Line: 16
    if type(a1) ~= "table" then
        return nil
    end

    local namespace = a1.namespace
    local targetIdentifier = a1.targetIdentifier

    if type(namespace) == "string" and namespace ~= "" then
        if type(targetIdentifier) == "string" and targetIdentifier ~= "" then
            return {{productIdentifier = {namespace = namespace, targetIdentifier = targetIdentifier}}}
        end

        return nil
    end

    return nil
end
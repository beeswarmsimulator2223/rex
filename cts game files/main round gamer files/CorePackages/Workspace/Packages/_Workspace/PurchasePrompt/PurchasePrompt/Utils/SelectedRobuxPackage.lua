-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.SelectedRobuxPackage
-- Decompile time: 3.25 ms

local function getSelectedRobuxPackage(a1) -- Line: 3
    if a1.robuxUpsellSuggestions
        and a1.robuxUpsellSuggestions.products
        and a1.robuxUpsellSuggestions.selection then
        return a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
    end

    return nil
end

return {
    getRobuxProductId = function(a1) -- Line: 14
        local v1

        if not (if not a1.robuxUpsellSuggestions then
            nil
        else
            if not a1.robuxUpsellSuggestions.products then
                nil
            else
                if a1.robuxUpsellSuggestions.selection then
                    a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
                else
                    nil) then
            return nil
        end

        return v1.providerId
    end,
    getProductId = function(a1) -- Line: 23
        local v1

        if not (if not a1.robuxUpsellSuggestions then
            nil
        else
            if not a1.robuxUpsellSuggestions.products then
                nil
            else
                if a1.robuxUpsellSuggestions.selection then
                    a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
                else
                    nil) then
            return nil
        end

        return v1.productId
    end,
    getProductName = function(a1) -- Line: 32
        local v1

        if not (if not a1.robuxUpsellSuggestions then
            nil
        else
            if not a1.robuxUpsellSuggestions.products then
                nil
            else
                if a1.robuxUpsellSuggestions.selection then
                    a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
                else
                    nil) then
            return nil
        end

        return v1.productName
    end,
    getRobuxPurchaseAmount = function(a1) -- Line: 41
        local v1

        if not (if not a1.robuxUpsellSuggestions then
            nil
        else
            if not a1.robuxUpsellSuggestions.products then
                nil
            else
                if a1.robuxUpsellSuggestions.selection then
                    a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
                else
                    nil) then
            return nil
        end

        return v1.robuxAmount
    end,
    getRobuxAmountBeforeBonus = function(a1) -- Line: 59
        local v1

        if not (if not a1.robuxUpsellSuggestions then
            nil
        else
            if not a1.robuxUpsellSuggestions.products then
                nil
            else
                if a1.robuxUpsellSuggestions.selection then
                    a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
                else
                    nil) then
            return nil
        end

        return v1.robuxAmountBeforeBonus
    end,
    getPrice = function(a1) -- Line: 50
        local v1

        if not (if not a1.robuxUpsellSuggestions then
            nil
        else
            if not a1.robuxUpsellSuggestions.products then
                nil
            else
                if a1.robuxUpsellSuggestions.selection then
                    a1.robuxUpsellSuggestions.products[a1.robuxUpsellSuggestions.selection]
                else
                    nil) then
            return nil
        end

        return v1.price
    end,
}
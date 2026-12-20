-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MonetizationPage.getProductKindCapabilities
-- Decompile time: 0.98 ms

require(script.Parent.MonetizationPageView)

local u5 = {
    GamePass = {priceRequiredForSale = true, regionalPricing = true, editableName = true, editablePrice = true},
    Subscription = {priceRequiredForSale = false, regionalPricing = false, editableName = false, editablePrice = false},
}

return function(a1) -- Line: 30; upvalues: u5 (val)
    if a1 == nil then
        return nil
    end

    return u5[a1]
end
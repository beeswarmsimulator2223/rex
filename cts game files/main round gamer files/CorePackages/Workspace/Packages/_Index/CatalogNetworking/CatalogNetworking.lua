-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking
-- Decompile time: 0.74 ms

local Parent_2 = (script:FindFirstAncestor("CatalogNetworking")).Parent.Parent
local createGetItemAndBundleDetails = require(script.networkRequests.createGetItemAndBundleDetails)

require(script.Types)

local FFlagSocialEnableProfileInspectAndBuy = require(Parent_2.SharedFlags).FFlagSocialEnableProfileInspectAndBuy

return {
    config = function(a1) -- Line: 21; upvalues: createGetItemAndBundleDetails (val)
        return {GetItemAndBundleDetails = createGetItemAndBundleDetails(a1)}
    end,
    PurchaseDetailsStore = if not FFlagSocialEnableProfileInspectAndBuy then
        nil
    else
        require(script.stores.PurchaseDetailsStore),
    CollectibleProductIdStore = if not FFlagSocialEnableProfileInspectAndBuy then
        nil
    else
        require(script.stores.CollectibleProductIdStore),
    BundleOwnershipStore = if not FFlagSocialEnableProfileInspectAndBuy then
        nil
    else
        require(script.stores.BundleOwnershipStore),
    ItemDetailsStore = if not FFlagSocialEnableProfileInspectAndBuy then
        nil
    else
        require(script.stores.ItemDetailsStore),
    ["jest.config"] = script["jest.config"],
}
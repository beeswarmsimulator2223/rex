-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.createRecentActivityTestMocks
-- Decompile time: 6.08 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Rodux = require(Parent.Rodux)
local u12 = {}

local function renderChildren(a1) -- Line: 31; upvalues: React (val)
    return React.createElement("Frame", nil, a1.children or a1[React.Children])
end

local u16 = {
    ["Feature.Catalog.Label.BuyItems"] = "Buy Items",
    ["Feature.Profile.Header.BuyWholeLook"] = "Buy whole look",
    ["IAPExperience.PurchasePrompt.Header.BuyAvatar"] = "Buy avatar",
    ["IAPExperience.PurchasePrompt.Action.Buy"] = "Buy",
    ["IAPExperience.PurchasePrompt.Label.TotalPriceV2"] = "Total price",
    ["IAPExperience.InsufficientRobux.Title.InsufficientRobux"] = "Not enough Robux",
    ["IAPExperience.InsufficientRobux.Text.CurrentBalance"] = "Current balance",
    ["IAPExperience.InsufficientRobux.Text.MissingRobux"] = "You need",
    ["IAPExperience.InsufficientRobux.Action.BuyRobux"] = "Buy Robux",
}
local u27 = {
    Owned = "Owned",
    Free = "Free",
    PurchaseFromRoblox = "PurchaseFromRoblox",
    PurchaseFromResale = "PurchaseFromResale",
    OffSale = "OffSale",
    SoldOut = "SoldOut",
    Unavailable = "Unavailable",
    InExperienceOnly = "InExperienceOnly",
    QuantityLimitReached = "QuantityLimitReached",
}

local function getPriceStatusInShop(a1) -- Line: 118; upvalues: u27 (val)
    if not a1 then
        return u27.Unavailable
    end

    if a1.isOwned then
        return u27.Owned
    end

    if a1.isOffSale then
        return u27.OffSale
    end

    if a1.collectibleItemDetails then
        return u27.PurchaseFromResale
    end

    if a1.priceInRobux == 0 then
        return u27.Free
    end

    if a1.priceInRobux then
        return u27.PurchaseFromRoblox
    end

    return u27.Unavailable
end

return {
    captured = u12,
    resetCaptured = function() -- Line: 24; upvalues: u12 (val)
        u12.sheetRootProps = nil
        u12.dialogRootProps = nil
        u12.dialogTitleProps = nil
        u12.dialogActionsProps = nil
    end,
    createFoundationMock = function(a1) -- Line: 35; upvalues: u12 (val), renderChildren (val), React (val)
        return (setmetatable(
            {
                Sheet = {
                    Root = function(a1) -- Line: 36; upvalues: u12 (upval), renderChildren (upval)
                        u12.sheetRootProps = a1
                        return renderChildren(a1)
                    end,
                    Header = renderChildren,
                    Content = renderChildren,
                    Actions = renderChildren,
                },
                Dialog = {
                    Root = function(a1) -- Line: 41; upvalues: u12 (upval), renderChildren (upval)
                        u12.dialogRootProps = a1
                        return renderChildren(a1)
                    end,
                    Title = function(a1) -- Line: 46; upvalues: u12 (upval), React (upval)
                        u12.dialogTitleProps = a1
                        return React.createElement("Frame")
                    end,
                    Content = renderChildren,
                    Actions = function(a1) -- Line: 51; upvalues: u12 (upval), React (upval)
                        u12.dialogActionsProps = a1
                        return React.createElement("Frame")
                    end,
                },
            },
            {__index = a1}
        ))
    end,
    createLocalizationMock = function() -- Line: 86; upvalues: u16 (val)
        return {
            Hooks = {
                useLocalization = function(a1) -- Line: 89; upvalues: u16 (upval); types: a1: table
                    local v1
                    local v2 = {}
                    local v3 = nil
                    local v4 = nil

                    for i, j in a1, v3, v4 do
                        v1 = if type(j) ~= "table" then j else j[1]
                        v2[i] = u16[v1] or v1
                    end

                    return v2
                end,
            },
            NumberLocalization = {
                localize = function(a1, a2) -- Line: 99; types: a1: number, a2: string?
                    return (tostring(a1))
                end,
            },
        }
    end,
    createInspectAndBuyMock = function(a1) -- Line: 140; upvalues: getPriceStatusInShop (val), u27 (val)
        return {
            Components = a1 or {},
            Utils = {
                getPriceStatusInShop = getPriceStatusInShop,
                getPriceLineContent = function(a1, a2, a3) -- Line: 145
                    return {}
                end,
            },
            Enums = {PriceStatus = u27},
            Constants = {AssetLocalizationKeys = {}, BundleLocalizationKeys = {}, PriceStatusLocalizationKeys = {}},
        }
    end,
    createMockStore = function() -- Line: 160; upvalues: Rodux (val)
        return Rodux.Store.new(
            function() -- Line: 161
                return {ScreenSize = Vector2.new(800, 600), TopBar = {statusBarHeight = 0}}
            end,
            {},
            {Rodux.thunkMiddleware}
        )
    end,
    makeDisplayItem = function(a1) -- Line: 169; types: a1: table?
        local v1 = {
            id = "1",
            name = "Test Item",
            priceInRobux = 100,
            itemSubType = "8",
            isOwned = false,
            isOffSale = false,
            saleLocationType = "ShopAndAllExperiences",
            collectibleProductId = "product-1",
            itemType = "Asset",
            bundlePartsCount = 0,
            creator = {creatorName = "Creator", creatorHasVerifiedBadge = false},
            bundleAssetIds = {},
        }

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
    PriceStatus = u27,
}
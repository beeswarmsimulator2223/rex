-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Mocks.MockFetchAllShopData
-- Decompile time: 3.96 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent

require(Parent.Promise)

local Constants = require(InExperienceShop.Constants)
require(InExperienceShop.Types)

local buildShopDataFromWidgets = require(InExperienceShop.Api.buildShopDataFromWidgets)
local fetchRobuxWidgetsAfterPurchase = require(InExperienceShop.Api.fetchRobuxWidgetsAfterPurchase)
local multiGetProductInfo = require(InExperienceShop.Api.multiGetProductInfo)
local MockShopItemIds = require(InExperienceShop.Mocks.MockShopItemIds)
local MockMultiGetProductInfo = require(InExperienceShop.Mocks.MockMultiGetProductInfo)
local FFlagShopUseMockMultiGetProductInfo = require(InExperienceShop.Flags.FFlagShopUseMockMultiGetProductInfo)

return {
    fetchAllShopData = function(a1)
        -- Line: 36
        -- upvalues: MockShopItemIds (val), buildShopDataFromWidgets (val), FFlagShopUseMockMultiGetProductInfo (val)
        -- upvalues: MockMultiGetProductInfo (val), multiGetProductInfo (val)
        -- types: a1: number?
        local u2 = if a1 == nil then 0.5 else a1
        return (MockShopItemIds.getShopItemIds(u2)):andThen(function(a1)
            -- Line: 38
            -- upvalues: buildShopDataFromWidgets (upval), FFlagShopUseMockMultiGetProductInfo (upval)
            -- upvalues: MockMultiGetProductInfo (upval), u2 (val), multiGetProductInfo (upval)
            return buildShopDataFromWidgets(
                a1,
                function(a1)
                    -- Line: 39
                    -- upvalues: FFlagShopUseMockMultiGetProductInfo (upval), MockMultiGetProductInfo (upval)
                    -- upvalues: u2 (upval), multiGetProductInfo (upval)
                    if FFlagShopUseMockMultiGetProductInfo then
                        return MockMultiGetProductInfo.multiGetProductInfo(a1, u2)
                    end

                    return multiGetProductInfo(a1)
                end
            )
        end)
    end,
    fetchShopWidgetsOnly = function(a1) -- Line: 53; upvalues: MockShopItemIds (val), buildShopDataFromWidgets (val); types: a1: number?
        return (MockShopItemIds.getShopItemIds(if a1 == nil then 0.5 else a1)):andThen(function(a1)
            -- Line: 55
            -- upvalues: buildShopDataFromWidgets (upval)
            return buildShopDataFromWidgets(a1, nil)
        end)
    end,
    fetchRobuxWidgetsAfterPurchase = function(a1)
        -- Line: 63
        -- upvalues: MockShopItemIds (val), Constants (val), fetchRobuxWidgetsAfterPurchase (val)
        -- upvalues: FFlagShopUseMockMultiGetProductInfo (val), MockMultiGetProductInfo (val), multiGetProductInfo (val)
        -- types: a1: number?
        local u2 = if a1 == nil then 0.5 else a1
        return (MockShopItemIds.getShopItemIds(u2)):andThen(function(a1)
            -- Line: 67
            -- upvalues: Constants (upval), fetchRobuxWidgetsAfterPurchase (upval)
            -- upvalues: FFlagShopUseMockMultiGetProductInfo (upval), MockMultiGetProductInfo (upval), u2 (val)
            -- upvalues: multiGetProductInfo (upval)
            local v1 = nil

            for i, v in ipairs(a1.categories) do
                if v.name == Constants.ROBUX_CATEGORY_NAME then
                    v1 = v
                    break
                end
            end

            return fetchRobuxWidgetsAfterPurchase.buildFromWidgetResponse(
                {category = v1},
                function(a1)
                    -- Line: 75
                    -- upvalues: FFlagShopUseMockMultiGetProductInfo (upval), MockMultiGetProductInfo (upval)
                    -- upvalues: u2 (upval), multiGetProductInfo (upval)
                    if FFlagShopUseMockMultiGetProductInfo then
                        return MockMultiGetProductInfo.multiGetProductInfo(a1, u2)
                    end

                    return multiGetProductInfo(a1)
                end
            )
        end)
    end,
}
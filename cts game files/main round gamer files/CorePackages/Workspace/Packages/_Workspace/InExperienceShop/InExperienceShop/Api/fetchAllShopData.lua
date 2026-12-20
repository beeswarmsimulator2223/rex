-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.fetchAllShopData
-- Decompile time: 2.33 ms

local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent

require(Parent.Promise)
require(InExperienceShop.Types)

local fetchShopItemIds = require(script.Parent.fetchShopItemIds)
local multiGetProductInfo = require(script.Parent.multiGetProductInfo)
local buildShopDataFromWidgets = require(script.Parent.buildShopDataFromWidgets)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)

return function()
    -- Line: 28
    -- upvalues: HttpService (val), ShopDebugLogger (val), fetchShopItemIds (val), buildShopDataFromWidgets (val)
    -- upvalues: multiGetProductInfo (val)
    local u4 = HttpService:GenerateGUID(false)
    local u7 = ShopDebugLogger.startTimer()

    ShopDebugLogger.logLazy(function() -- Line: 36; upvalues: u4 (val)
        return "fetchAllShopData: start requestId=" .. u4
    end)

    return ShopDebugLogger.tracePromise(
        (fetchShopItemIds(u4)):andThen(function(a1)
            -- Line: 39
            -- upvalues: buildShopDataFromWidgets (upval), multiGetProductInfo (upval)
            return buildShopDataFromWidgets(a1, multiGetProductInfo)
        end),
        {
            onSuccess = function(a1) -- Line: 43; upvalues: ShopDebugLogger (upval), u4 (val), u7 (val)
                ShopDebugLogger.logElapsedLazy(
                    function() -- Line: 44; upvalues: u4 (upval)
                        return "fetchAllShopData: success requestId=" .. u4
                    end,
                    u7
                )

                ShopDebugLogger.logLazy(function() -- Line: 47; upvalues: a1 (val)
                    local v1 = #a1.categories
                    local v2 = #a1.sections
                    local failedItems = a1.failedItems or {}

                    return "fetchAllShopData: result categories="
                        .. v1 .. " sections=" .. v2 .. " failedItems=" .. #failedItems
                end)
            end,
            onError = function(a1) -- Line: 56; upvalues: ShopDebugLogger (upval), u4 (val), u7 (val)
                ShopDebugLogger.logElapsedLazy(
                    function() -- Line: 57; upvalues: u4 (upval)
                        return "fetchAllShopData: error requestId=" .. u4
                    end,
                    u7
                )

                ShopDebugLogger.logLazy(function() -- Line: 60; upvalues: a1 (val)
                    return "fetchAllShopData: error kind="
                        .. (tostring(a1 and a1.kind))
                            .. " msg=" .. tostring(a1 and a1.message)
                end)
            end,
        }
    )
end
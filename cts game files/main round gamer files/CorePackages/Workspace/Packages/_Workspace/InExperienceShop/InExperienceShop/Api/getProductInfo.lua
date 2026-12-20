-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.getProductInfo
-- Decompile time: 1.92 ms

local MarketplaceService = game:GetService("MarketplaceService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Errors = require(script.Parent.Errors)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)

return function(a1, a2)
    -- Line: 18
    -- upvalues: Promise (val), ShopDebugLogger (val), MarketplaceService (val), Errors (val)
    -- types: a1: number
    return Promise.new(function(a1_2, a2_2)
        -- Line: 19
        -- upvalues: ShopDebugLogger (upval), a1 (val), a2 (val), MarketplaceService (upval), Errors (upval)
        task.spawn(function()
            -- Line: 20
            -- upvalues: ShopDebugLogger (upval), a1 (upval), a2 (upval), MarketplaceService (upval), a1_2 (val)
            -- upvalues: a2_2 (val), Errors (upval)
            ShopDebugLogger.logLazy(function() -- Line: 21; upvalues: a1 (upval), a2 (upval)
                return "getProductInfo: call id=" .. a1 .. " infoType=" .. tostring(a2)
            end)

            local v1 = ShopDebugLogger.startTimer()
            local success, err = pcall(function()
                -- Line: 25
                -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval)
                return MarketplaceService:GetProductInfoAsync(a1, a2)
            end)

            if success then
                ShopDebugLogger.logElapsedLazy(
                    function() -- Line: 29; upvalues: a1 (upval)
                        return "getProductInfo: success id=" .. a1
                    end,
                    v1
                )

                a1_2(err)

                return
            end

            ShopDebugLogger.logElapsedLazy(
                function() -- Line: 34; upvalues: a1 (upval)
                    return "getProductInfo: error id=" .. a1
                end,
                v1
            )

            ShopDebugLogger.logLazy(function() -- Line: 37; upvalues: err (val)
                return "getProductInfo: error detail=" .. tostring(err)
            end)

            a2_2(Errors.engineError("getProductInfo: GetProductInfoAsync raised", err))
        end)
    end)
end
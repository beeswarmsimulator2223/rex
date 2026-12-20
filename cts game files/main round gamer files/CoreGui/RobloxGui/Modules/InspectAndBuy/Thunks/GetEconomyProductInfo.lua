-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetEconomyProductInfo
-- Decompile time: 3.67 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local AssetInfo = require(Parent.Models.AssetInfo)
local BundleInfo = require(Parent.Models.BundleInfo)
local Network = require(Parent.Services.Network)
local SetAssets = require(Parent.Actions.SetAssets)
local SetBundles = require(Parent.Actions.SetBundles)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u47 = {Network}
local getEconomyProductInfo = createInspectAndBuyKeyMapper("getEconomyProductInfo")

return function(a1, a2, a3)
    -- Line: 26
    -- upvalues: Thunk (val), u47 (val), Network (val), getEconomyProductInfo (val), PerformFetch (val), AssetInfo (val)
    -- upvalues: SetAssets (val), BundleInfo (val), SetBundles (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u47,
        function(a1_2, a2_2)
            -- Line: 27
            -- upvalues: Network (upval), getEconomyProductInfo (upval), a1 (val), PerformFetch (upval), a2 (val)
            -- upvalues: AssetInfo (upval), SetAssets (upval), BundleInfo (upval), a3 (val), SetBundles (upval)
            -- upvalues: SendCounter (upval), Constants (upval)
            local u3 = a2_2[Network]
            local v1 = getEconomyProductInfo(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 32
                    -- upvalues: u3 (val), a1 (upval), a2 (upval), AssetInfo (upval), a1_2 (val), SetAssets (upval)
                    -- upvalues: BundleInfo (upval), a3 (upval), SetBundles (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    return (u3.getEconomyProductInfo(a1)):andThen(
                        function(a1)
                            -- Line: 33
                            -- upvalues: a2 (upval), AssetInfo (upval), a1_2 (upval), SetAssets (upval)
                            -- upvalues: BundleInfo (upval), a3 (upval), SetBundles (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            local v1, v2

                            if a1.purchasable then
                                v1 = false
                            else
                                v1 = true

                                if a1.reason ~= "AlreadyOwned" then
                                    v1 = false
                                end
                            end

                            local v3 = a1.price or 0
                            local purchasable = a1.purchasable
                            local premiumPricing = a1.premiumPricing

                            if not a1.purchasable and a1.reason == "InsufficientFunds" then
                                purchasable = true
                            end

                            if a2 then
                                v2 = BundleInfo.fromGetEconomyProductInfo(v1, a3, v3, purchasable)
                                a1_2:dispatch(
                                    (SetBundles({v2}))
                                )
                            else
                                v2 = AssetInfo.fromGetEconomyProductInfo(a1, v1, v3, purchasable, premiumPricing)
                                a1_2:dispatch(
                                    (SetAssets({v2}))
                                )
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetEconomyProductInfo .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 54; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetEconomyProductInfo .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 59; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetEconomyProductInfo .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetBundleFavoriteCount
-- Decompile time: 2.81 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SetBundles = require(Parent.Actions.SetBundles)
local BundleInfo = require(Parent.Models.BundleInfo)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u39 = {Network}
local getBundleFavoriteCount = createInspectAndBuyKeyMapper("getBundleFavoriteCount")

return function(a1)
    -- Line: 21
    -- upvalues: Thunk (val), u39 (val), Network (val), getBundleFavoriteCount (val), PerformFetch (val)
    -- upvalues: BundleInfo (val), SetBundles (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u39,
        function(a1_2, a2)
            -- Line: 22
            -- upvalues: Network (upval), getBundleFavoriteCount (upval), a1 (val), PerformFetch (upval)
            -- upvalues: BundleInfo (upval), SetBundles (upval), SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getBundleFavoriteCount(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function(a1_3)
                    -- Line: 27
                    -- upvalues: u3 (val), a1 (upval), BundleInfo (upval), a1_2 (val), SetBundles (upval)
                    -- upvalues: SendCounter (upval), Constants (upval)
                    return (u3.getBundleFavoriteCount(a1)):andThen(
                        function(a1_3)
                            -- Line: 28
                            -- upvalues: BundleInfo (upval), a1 (upval), a1_2 (upval), SetBundles (upval)
                            -- upvalues: SendCounter (upval), Constants (upval)
                            if a1_3 then
                                local v1 = BundleInfo.fromGetBundleFavoriteCount(a1, a1_3)
                                a1_2:dispatch(
                                    (SetBundles({v1}))
                                )
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetBundleFavoriteCount .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 36; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetBundleFavoriteCount .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 41; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetBundleFavoriteCount .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
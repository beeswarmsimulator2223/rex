-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.DeleteFavoriteForBundle
-- Decompile time: 5.08 ms

local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local Analytics = require(Parent.Services.Analytics)
local SetFavoriteBundle = require(Parent.Actions.SetFavoriteBundle)
local SetBundles = require(Parent.Actions.SetBundles)
local BundleInfo = require(Parent.Models.BundleInfo)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u51 = {Network, Analytics}
local deleteFavoriteForBundle = createInspectAndBuyKeyMapper("deleteFavoriteForBundle")

return function(a1)
    -- Line: 26
    -- upvalues: Thunk (val), u51 (val), Network (val), Analytics (val), deleteFavoriteForBundle (val)
    -- upvalues: PerformFetch (val), SetFavoriteBundle (val), BundleInfo (val), SetBundles (val), SendCounter (val)
    -- upvalues: Constants (val), Promise (val)
    return Thunk.new(
        script.Name,
        u51,
        function(a1_2, a2)
            -- Line: 27
            -- upvalues: Network (upval), Analytics (upval), deleteFavoriteForBundle (upval), a1 (val)
            -- upvalues: PerformFetch (upval), SetFavoriteBundle (upval), BundleInfo (upval), SetBundles (upval)
            -- upvalues: SendCounter (upval), Constants (upval), Promise (upval)
            local u3 = a2[Network]
            local u5 = a2[Analytics]
            local v1 = deleteFavoriteForBundle(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 33
                    -- upvalues: u3 (val), a1 (upval), a1_2 (val), SetFavoriteBundle (upval), BundleInfo (upval)
                    -- upvalues: SetBundles (upval), u5 (val), SendCounter (upval), Constants (upval), Promise (upval)
                    return (u3.deleteFavoriteForBundle(a1)):andThen(
                        function()
                            -- Line: 34
                            -- upvalues: a1_2 (upval), SetFavoriteBundle (upval), a1 (upval), BundleInfo (upval)
                            -- upvalues: SetBundles (upval), u5 (upval), SendCounter (upval), Constants (upval)
                            -- upvalues: Promise (upval)
                            a1_2:dispatch((SetFavoriteBundle(a1, false)))

                            local numFavorites = a1_2:getState().bundles[a1].numFavorites
                            local v1 = BundleInfo.fromGetBundleFavoriteCount(a1, numFavorites - 1)

                            a1_2:dispatch(
                                (SetBundles({v1}))
                            )

                            u5.reportFavoriteItem("Bundle", a1, false, true, "", numFavorites - 1)
                            a1_2:dispatch((SendCounter(Constants.Counters.DeleteFavoriteForBundle .. Constants.CounterSuffix.RequestSucceeded)))

                            return Promise.resolve()
                        end,
                        function(a1)
                            -- Line: 46
                            -- upvalues: a1_2 (upval), SendCounter (upval), Constants (upval), Promise (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.DeleteFavoriteForBundle .. Constants.CounterSuffix.RequestRejected)))
                            return Promise.reject((tostring(a1.StatusMessage)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1_3)
                -- Line: 52
                -- upvalues: a1_2 (val), a1 (upval), u5 (val), SendCounter (upval), Constants (upval)
                local numFavorites = (a1_2:getState()).bundles[a1].numFavorites
                u5.reportFavoriteItem("Bundle", a1, false, false, a1_3, numFavorites)
                a1_2:dispatch((SendCounter(Constants.Counters.DeleteFavoriteForBundle .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
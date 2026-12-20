-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.DeleteFavoriteForAsset
-- Decompile time: 4.47 ms

local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local Analytics = require(Parent.Services.Analytics)
local SetFavoriteAsset = require(Parent.Actions.SetFavoriteAsset)
local SetAssets = require(Parent.Actions.SetAssets)
local AssetInfo = require(Parent.Models.AssetInfo)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u51 = {Network, Analytics}
local deleteFavoriteForAsset = createInspectAndBuyKeyMapper("deleteFavoriteForAsset")

return function(a1)
    -- Line: 26
    -- upvalues: Thunk (val), u51 (val), Network (val), Analytics (val), deleteFavoriteForAsset (val)
    -- upvalues: PerformFetch (val), SetFavoriteAsset (val), AssetInfo (val), SetAssets (val), SendCounter (val)
    -- upvalues: Constants (val), Promise (val)
    return Thunk.new(
        script.Name,
        u51,
        function(a1_2, a2)
            -- Line: 27
            -- upvalues: Network (upval), Analytics (upval), deleteFavoriteForAsset (upval), a1 (val)
            -- upvalues: PerformFetch (upval), SetFavoriteAsset (upval), AssetInfo (upval), SetAssets (upval)
            -- upvalues: SendCounter (upval), Constants (upval), Promise (upval)
            local u3 = a2[Network]
            local u5 = a2[Analytics]
            local v1 = deleteFavoriteForAsset(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function(a1_3)
                    -- Line: 33
                    -- upvalues: u3 (val), a1 (upval), a1_2 (val), SetFavoriteAsset (upval), AssetInfo (upval)
                    -- upvalues: SetAssets (upval), u5 (val), SendCounter (upval), Constants (upval), Promise (upval)
                    return (u3.deleteFavoriteForAsset(a1)):andThen(
                        function()
                            -- Line: 34
                            -- upvalues: a1_2 (upval), SetFavoriteAsset (upval), a1 (upval), AssetInfo (upval)
                            -- upvalues: SetAssets (upval), u5 (upval), SendCounter (upval), Constants (upval)
                            -- upvalues: Promise (upval)
                            a1_2:dispatch((SetFavoriteAsset(a1, false)))

                            local numFavorites = a1_2:getState().assets[a1].numFavorites
                            local v1 = AssetInfo.fromGetAssetFavoriteCount(a1, numFavorites - 1)

                            a1_2:dispatch(
                                (SetAssets({v1}))
                            )

                            u5.reportFavoriteItem("Asset", a1, false, true, "", numFavorites - 1)
                            a1_2:dispatch((SendCounter(Constants.Counters.DeleteFavoriteForAsset .. Constants.CounterSuffix.RequestSucceeded)))

                            return Promise.resolve()
                        end,
                        function(a1)
                            -- Line: 45
                            -- upvalues: a1_2 (upval), SendCounter (upval), Constants (upval), Promise (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.DeleteFavoriteForAsset .. Constants.CounterSuffix.RequestRejected)))
                            return Promise.reject((tostring(a1.StatusMessage)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1_3)
                -- Line: 51
                -- upvalues: a1_2 (val), a1 (upval), u5 (val), SendCounter (upval), Constants (upval)
                local numFavorites = (a1_2:getState()).assets[a1].numFavorites
                u5.reportFavoriteItem("Asset", a1, false, false, a1_3, numFavorites)
                a1_2:dispatch((SendCounter(Constants.Counters.DeleteFavoriteForAsset .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetItemDetails
-- Decompile time: 3.80 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local AssetInfo = require(Parent.Models.AssetInfo)
local BundleInfo = require(Parent.Models.BundleInfo)
local Network = require(Parent.Services.Network)
local SetAssets = require(Parent.Actions.SetAssets)
local SetBundles = require(Parent.Actions.SetBundles)
local GetExperiencePlayability = require(Parent.Thunks.GetExperiencePlayability)
local GetExperienceInfo = require(Parent.Thunks.GetExperienceInfo)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u55 = {Network}
local getItemDetails = createInspectAndBuyKeyMapper("getItemDetails")

return function(a1, a2)
    -- Line: 25
    -- upvalues: Thunk (val), u55 (val), Network (val), getItemDetails (val), PerformFetch (val), AssetInfo (val)
    -- upvalues: SetAssets (val), BundleInfo (val), SetBundles (val), SendCounter (val), Constants (val)
    -- upvalues: GetExperiencePlayability (val), GetExperienceInfo (val)
    return Thunk.new(
        script.Name,
        u55,
        function(a1_2, a2_2)
            -- Line: 26
            -- upvalues: Network (upval), getItemDetails (upval), a1 (val), a2 (val), PerformFetch (upval)
            -- upvalues: AssetInfo (upval), SetAssets (upval), BundleInfo (upval), SetBundles (upval)
            -- upvalues: SendCounter (upval), Constants (upval), GetExperiencePlayability (upval)
            -- upvalues: GetExperienceInfo (upval)
            local u3 = a2_2[Network]
            local v1 = getItemDetails(a1_2:getState().storeId, a1, a2)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 31
                    -- upvalues: u3 (val), a1 (upval), a2 (upval), AssetInfo (upval), a1_2 (val), SetAssets (upval)
                    -- upvalues: BundleInfo (upval), SetBundles (upval), SendCounter (upval), Constants (upval)
                    -- upvalues: GetExperiencePlayability (upval), GetExperienceInfo (upval)
                    return (u3.getItemDetails(a1, a2)):andThen(
                        function(a1)
                            -- Line: 32
                            -- upvalues: a2 (upval), AssetInfo (upval), a1_2 (upval), SetAssets (upval)
                            -- upvalues: BundleInfo (upval), SetBundles (upval), SendCounter (upval), Constants (upval)
                            -- upvalues: GetExperiencePlayability (upval), GetExperienceInfo (upval)
                            local v1

                            if a2 == Enum.AvatarItemType.Asset then
                                v1 = AssetInfo.fromGetItemDetails(a1)
                                a1_2:dispatch(
                                    (SetAssets({v1}))
                                )
                            elseif a2 ~= Enum.AvatarItemType.Bundle then
                                a1_2:dispatch((SendCounter(Constants.Counters.GetItemDetailsRespondedWithUnknownItemType)))
                            else
                                v1 = BundleInfo.fromGetItemDetails(a1)
                                a1_2:dispatch(
                                    (SetBundles({v1}))
                                )
                            end

                            if a1.CreatingUniverseId then
                                a1_2:dispatch((GetExperiencePlayability(a1.CreatingUniverseId)))
                                a1_2:dispatch((GetExperienceInfo(a1.CreatingUniverseId)))
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetItemDetails .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 51; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetItemDetails .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 56; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetItemDetails .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
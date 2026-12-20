-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetAssetBundles
-- Decompile time: 5.10 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local BundleInfo = require(Parent.Models.BundleInfo)
local SetBundles = require(Parent.Actions.SetBundles)
local GetProductInfo = require(Parent.Thunks.GetProductInfo)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SetAssetToBundlesMapping = require(Parent.Actions.SetAssetToBundlesMapping)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u47 = {Network}
local getAssetBundles = createInspectAndBuyKeyMapper("getAssetBundles")

return function(a1)
    -- Line: 23
    -- upvalues: Thunk (val), u47 (val), Network (val), getAssetBundles (val), PerformFetch (val), BundleInfo (val)
    -- upvalues: GetProductInfo (val), SetBundles (val), SetAssetToBundlesMapping (val), SendCounter (val)
    -- upvalues: Constants (val)
    return Thunk.new(
        script.Name,
        u47,
        function(a1_2, a2)
            -- Line: 24
            -- upvalues: Network (upval), getAssetBundles (upval), a1 (val), PerformFetch (upval), BundleInfo (upval)
            -- upvalues: GetProductInfo (upval), SetBundles (upval), SetAssetToBundlesMapping (upval)
            -- upvalues: SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getAssetBundles(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function(a1_3)
                    -- Line: 29
                    -- upvalues: u3 (val), a1 (upval), BundleInfo (upval), a1_2 (val), GetProductInfo (upval)
                    -- upvalues: SetBundles (upval), SetAssetToBundlesMapping (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    return (u3.getAssetBundles(a1)):andThen(
                        function(a1_3)
                            -- Line: 30
                            -- upvalues: BundleInfo (upval), a1_2 (upval), GetProductInfo (upval), SetBundles (upval)
                            -- upvalues: SetAssetToBundlesMapping (upval), a1 (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            local v1, v2
                            local v3 = {}
                            local v4 = {}

                            for k, v in pairs(a1_3.data) do
                                v1 = BundleInfo.fromGetAssetBundles(v)
                                table.insert(v4, v1)
                                table.insert(v3, (tostring(v1.bundleId)))

                                v2 = false

                                for k2, i in pairs(v.items) do
                                    if i.type == "UserOutfit" then
                                        v2 = true
                                        break
                                    end
                                end

                                if not v2 then
                                    for k3, j in pairs(v.items) do
                                        if not a1_2:getState().assets[j.id] then
                                            coroutine.wrap(function()
                                                -- Line: 54
                                                -- upvalues: a1_2 (upval), GetProductInfo (upval), j (val)
                                                a1_2:dispatch((GetProductInfo(j.id)))
                                            end)()
                                        end
                                    end
                                end
                            end

                            a1_2:dispatch((SetBundles(v4)))
                            a1_2:dispatch((SetAssetToBundlesMapping(tostring(a1), v3)))
                            a1_2:dispatch((SendCounter(Constants.Counters.GetAssetBundles .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 69; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetAssetBundles .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 74; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetAssetBundles .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
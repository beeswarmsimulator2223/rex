-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.BatchGetAssets
-- Decompile time: 3.49 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local SetAssets = require(Parent.Actions.SetAssets)
local GetProductInfo = require(Parent.Thunks.GetProductInfo)
local GetAssetBundles = require(Parent.Thunks.GetAssetBundles)
local GetVersionInfo = require(Parent.Thunks.GetVersionInfo)
local u44 = {Network}

return function(a1)
    -- Line: 19
    -- upvalues: Thunk (val), u44 (val), Network (val), PerformFetch (val), GetProductInfo (val), GetAssetBundles (val)
    -- upvalues: GetVersionInfo (val), SetAssets (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u44,
        function(a1_2, a2)
            -- Line: 20
            -- upvalues: Network (upval), a1 (val), PerformFetch (upval), GetProductInfo (upval)
            -- upvalues: GetAssetBundles (upval), GetVersionInfo (upval), SetAssets (upval), SendCounter (upval)
            -- upvalues: Constants (upval)
            local u3 = a2[Network]
            local u4 = {}

            if a1 then
                for i, j in a1 do
                    table.insert(u4, (tonumber(j.assetId)))
                end
            end

            return (PerformFetch.Single(
                "BatchGetAssets",
                function()
                    -- Line: 30
                    -- upvalues: u3 (val), u4 (val), a1_2 (val), GetProductInfo (upval), GetAssetBundles (upval)
                    -- upvalues: GetVersionInfo (upval), SetAssets (upval), SendCounter (upval), Constants (upval)
                    return (u3.getBatchItemDetails(u4, Enum.AvatarItemType.Asset)):andThen(
                        function(a1)
                            -- Line: 31
                            -- upvalues: a1_2 (upval), GetProductInfo (upval), GetAssetBundles (upval)
                            -- upvalues: GetVersionInfo (upval), SetAssets (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            local v1 = {}

                            for i, j in a1 do
                                table.insert(
                                    v1,
                                    {assetId = tostring(j.Id)}
                                )
                            end

                            for k, n in v1 do
                                coroutine.wrap(function()
                                    -- Line: 38
                                    -- upvalues: a1_2 (upval), GetProductInfo (upval), n (val), GetAssetBundles (upval)
                                    -- upvalues: GetVersionInfo (upval)
                                    a1_2:dispatch((GetProductInfo(n.assetId)))

                                    if n.parentBundleId == nil then
                                        a1_2:dispatch((GetAssetBundles(n.assetId)))
                                    end

                                    a1_2:dispatch((GetVersionInfo(n.assetId)))
                                end)()
                            end

                            a1_2:dispatch((SetAssets(v1)))
                            a1_2:dispatch((SendCounter(Constants.Counters.BatchGetAssets .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 60; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.BatchGetAssets .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 65; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.BatchGetAssets .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
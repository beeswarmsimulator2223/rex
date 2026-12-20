-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetProductInfo
-- Decompile time: 2.60 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local AssetInfo = require(Parent.Models.AssetInfo)
local SetAssets = require(Parent.Actions.SetAssets)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u39 = {Network}
local getProductInfo = createInspectAndBuyKeyMapper("getProductInfo")

return function(a1)
    -- Line: 21
    -- upvalues: Thunk (val), u39 (val), Network (val), getProductInfo (val), PerformFetch (val), AssetInfo (val)
    -- upvalues: SetAssets (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u39,
        function(a1_2, a2)
            -- Line: 22
            -- upvalues: Network (upval), getProductInfo (upval), a1 (val), PerformFetch (upval), AssetInfo (upval)
            -- upvalues: SetAssets (upval), SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getProductInfo(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 27
                    -- upvalues: u3 (val), a1 (upval), AssetInfo (upval), a1_2 (val), SetAssets (upval)
                    -- upvalues: SendCounter (upval), Constants (upval)
                    return (u3.getProductInfo(a1)):andThen(
                        function(a1)
                            -- Line: 28
                            -- upvalues: AssetInfo (upval), a1_2 (upval), SetAssets (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            local v1 = AssetInfo.fromGetProductInfo(a1)
                            a1_2:dispatch(
                                (SetAssets({v1}))
                            )

                            a1_2:dispatch((SendCounter(Constants.Counters.GetProductInfo .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 34; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetProductInfo .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 39; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetProductInfo .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
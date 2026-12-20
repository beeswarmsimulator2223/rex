-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetCollectibleResellableInstances
-- Decompile time: 2.90 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SetCollectibleResellableInstances = require(Parent.Actions.SetCollectibleResellableInstances)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u35 = {Network}
local getCollectibleResellableInstances = createInspectAndBuyKeyMapper("getCollectibleResellableInstances")

return function(a1, a2)
    -- Line: 17
    -- upvalues: Thunk (val), u35 (val), Network (val), getCollectibleResellableInstances (val), PerformFetch (val)
    -- upvalues: SetCollectibleResellableInstances (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u35,
        function(a1_2, a2_2)
            -- Line: 18
            -- upvalues: Network (upval), getCollectibleResellableInstances (upval), a1 (val), a2 (val)
            -- upvalues: PerformFetch (upval), SetCollectibleResellableInstances (upval), SendCounter (upval)
            -- upvalues: Constants (upval)
            local u3 = a2_2[Network]
            local v1 = getCollectibleResellableInstances(a1_2:getState().storeId, a1, a2)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 23
                    -- upvalues: u3 (val), a1 (upval), a2 (upval), a1_2 (val), SetCollectibleResellableInstances (upval)
                    -- upvalues: SendCounter (upval), Constants (upval)
                    return (u3.getCollectibleResellableInstances(a1, a2)):andThen(
                        function(a1_3)
                            -- Line: 24
                            -- upvalues: a1_2 (upval), SetCollectibleResellableInstances (upval), a1 (upval)
                            -- upvalues: SendCounter (upval), Constants (upval)
                            local itemInstances = a1_3 and a1_3.itemInstances

                            if itemInstances then
                                a1_2:dispatch((SetCollectibleResellableInstances(a1, itemInstances)))
                            end

                            if itemInstances then
                                a1_2:dispatch((SendCounter(Constants.Counters.GetCollectibleResellableInstances .. Constants.CounterSuffix.RequestSucceeded)))
                                return
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetCollectibleResellableInstancesRequestSucceededWithoutResult)))
                        end,
                        function(a1) -- Line: 42; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetCollectibleResellableInstances .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 49; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetCollectibleResellableInstances .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
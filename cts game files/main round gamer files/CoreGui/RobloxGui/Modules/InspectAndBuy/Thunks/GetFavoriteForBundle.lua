-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetFavoriteForBundle
-- Decompile time: 2.87 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SetFavoriteBundle = require(Parent.Actions.SetFavoriteBundle)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u35 = {Network}
local getFavoriteForBundle = createInspectAndBuyKeyMapper("getFavoriteForBundle")

return function(a1)
    -- Line: 20
    -- upvalues: Thunk (val), u35 (val), Network (val), getFavoriteForBundle (val), PerformFetch (val)
    -- upvalues: SetFavoriteBundle (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u35,
        function(a1_2, a2)
            -- Line: 21
            -- upvalues: Network (upval), getFavoriteForBundle (upval), a1 (val), PerformFetch (upval)
            -- upvalues: SetFavoriteBundle (upval), SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getFavoriteForBundle(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function(a1_3)
                    -- Line: 26
                    -- upvalues: u3 (val), a1 (upval), a1_2 (val), SetFavoriteBundle (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    return (u3.getFavoriteForBundle(a1)):andThen(
                        function(a1_3)
                            -- Line: 27
                            -- upvalues: a1_2 (upval), SetFavoriteBundle (upval), a1 (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            if a1_3 ~= "null" then
                                a1_2:dispatch((SetFavoriteBundle(tostring(a1), true)))
                            else
                                a1_2:dispatch((SetFavoriteBundle(tostring(a1), false)))
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetFavoriteForBundle .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 37; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetFavoriteForBundle .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 42; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetFavoriteForBundle .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
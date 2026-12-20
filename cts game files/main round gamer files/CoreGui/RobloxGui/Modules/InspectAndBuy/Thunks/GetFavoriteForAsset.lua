-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetFavoriteForAsset
-- Decompile time: 3.04 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SetFavoriteAsset = require(Parent.Actions.SetFavoriteAsset)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u35 = {Network}
local getFavoriteForAsset = createInspectAndBuyKeyMapper("getFavoriteForAsset")

return function(a1)
    -- Line: 20
    -- upvalues: Thunk (val), u35 (val), Network (val), getFavoriteForAsset (val), PerformFetch (val)
    -- upvalues: SetFavoriteAsset (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u35,
        function(a1_2, a2)
            -- Line: 21
            -- upvalues: Network (upval), getFavoriteForAsset (upval), a1 (val), PerformFetch (upval)
            -- upvalues: SetFavoriteAsset (upval), SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getFavoriteForAsset(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function(a1_3)
                    -- Line: 26
                    -- upvalues: u3 (val), a1 (upval), a1_2 (val), SetFavoriteAsset (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    return (u3.getFavoriteForAsset(a1)):andThen(
                        function(a1_3)
                            -- Line: 27
                            -- upvalues: a1_2 (upval), SetFavoriteAsset (upval), a1 (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            if a1_3 ~= "null" then
                                a1_2:dispatch((SetFavoriteAsset(tostring(a1), true)))
                            else
                                a1_2:dispatch((SetFavoriteAsset(tostring(a1), false)))
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetFavoriteForAsset .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 37; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetFavoriteForAsset .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 42; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetFavoriteForAsset .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
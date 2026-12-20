-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetPlayerName
-- Decompile time: 2.98 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SetPlayerName = require(Parent.Actions.SetPlayerName)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u35 = {Network}
local getPlayerName = createInspectAndBuyKeyMapper("getPlayerName")

return function(a1)
    -- Line: 20
    -- upvalues: Thunk (val), u35 (val), Network (val), getPlayerName (val), PerformFetch (val), SetPlayerName (val)
    -- upvalues: SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u35,
        function(a1_2, a2)
            -- Line: 21
            -- upvalues: Network (upval), getPlayerName (upval), a1 (val), PerformFetch (upval), SetPlayerName (upval)
            -- upvalues: SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getPlayerName(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 26
                    -- upvalues: u3 (val), a1 (upval), a1_2 (val), SetPlayerName (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    return (u3.getPlayerName(a1)):andThen(
                        function(a1)
                            -- Line: 27
                            -- upvalues: a1_2 (upval), SetPlayerName (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SetPlayerName(a1)))
                            a1_2:dispatch((SendCounter(Constants.Counters.GetPlayerName .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 32; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetPlayerName .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 35; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetPlayerName .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
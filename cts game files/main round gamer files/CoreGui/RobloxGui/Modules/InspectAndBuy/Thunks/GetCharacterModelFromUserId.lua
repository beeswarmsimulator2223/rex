-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetCharacterModelFromUserId
-- Decompile time: 2.21 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u31 = {Network}
local getPlayerModel = createInspectAndBuyKeyMapper("getPlayerModel")

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: Thunk (val), u31 (val), Network (val), getPlayerModel (val), PerformFetch (val), SendCounter (val)
    -- upvalues: Constants (val)
    return Thunk.new(
        script.Name,
        u31,
        function(a1_2, a2_2)
            -- Line: 20
            -- upvalues: Network (upval), getPlayerModel (upval), a1 (val), a2 (val), PerformFetch (upval), a3 (val)
            -- upvalues: SendCounter (upval), Constants (upval)
            local u3 = a2_2[Network]
            local v1 = getPlayerModel(a1_2:getState().storeId, a1, a2)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 25
                    -- upvalues: u3 (val), a1 (upval), a3 (upval), a1_2 (val), SendCounter (upval), Constants (upval)
                    return (u3.getModelFromUserId(a1)):andThen(
                        function(a1)
                            -- Line: 26
                            -- upvalues: a3 (upval), a1_2 (upval), SendCounter (upval), Constants (upval)
                            a3(a1)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetCharacterModelFromUserId .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 33; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetCharacterModelFromUserId .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 40; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetCharacterModelFromUserId .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
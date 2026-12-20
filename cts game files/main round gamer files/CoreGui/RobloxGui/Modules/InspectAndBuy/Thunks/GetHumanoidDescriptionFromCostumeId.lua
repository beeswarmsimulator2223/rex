-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetHumanoidDescriptionFromCostumeId
-- Decompile time: 2.65 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u31 = {Network}
local getHumanoidDescriptionFromCostumeId = createInspectAndBuyKeyMapper("getHumanoidDescriptionFromCostumeId")

return function(a1, a2)
    -- Line: 19
    -- upvalues: Thunk (val), u31 (val), Network (val), getHumanoidDescriptionFromCostumeId (val), PerformFetch (val)
    -- upvalues: SendCounter (val), Constants (val)
    -- types: a2: function
    return Thunk.new(
        script.Name,
        u31,
        function(a1_2, a2_2)
            -- Line: 20
            -- upvalues: Network (upval), getHumanoidDescriptionFromCostumeId (upval), a1 (val), PerformFetch (upval)
            -- upvalues: a2 (val), SendCounter (upval), Constants (upval)
            local u3 = a2_2[Network]
            local v1 = getHumanoidDescriptionFromCostumeId(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 25
                    -- upvalues: u3 (val), a1 (upval), a2 (upval), a1_2 (val), SendCounter (upval), Constants (upval)
                    return (u3.getHumanoidDescriptionFromCostumeId(a1)):andThen(
                        function(a1)
                            -- Line: 26
                            -- upvalues: a2 (upval), a1_2 (upval), SendCounter (upval), Constants (upval)
                            a2(a1)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetHumanoidDescriptionFromCostumeId .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 34; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetHumanoidDescriptionFromCostumeId .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 42; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetHumanoidDescriptionFromCostumeId .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
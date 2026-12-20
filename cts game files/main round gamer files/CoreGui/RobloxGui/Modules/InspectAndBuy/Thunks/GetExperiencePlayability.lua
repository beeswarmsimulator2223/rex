-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetExperiencePlayability
-- Decompile time: 2.55 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local ExperienceInfo = require(Parent.Models.ExperienceInfo)
local SetExperienceInfo = require(Parent.Actions.SetExperienceInfo)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u39 = {Network}
local getExperiencePlayabilityStatus = createInspectAndBuyKeyMapper("getExperiencePlayabilityStatus")

return function(a1)
    -- Line: 23
    -- upvalues: Thunk (val), u39 (val), Network (val), getExperiencePlayabilityStatus (val), PerformFetch (val)
    -- upvalues: ExperienceInfo (val), SetExperienceInfo (val), SendCounter (val), Constants (val)
    -- types: a1: string
    return Thunk.new(
        script.Name,
        u39,
        function(a1_2, a2)
            -- Line: 24
            -- upvalues: Network (upval), getExperiencePlayabilityStatus (upval), a1 (val), PerformFetch (upval)
            -- upvalues: ExperienceInfo (upval), SetExperienceInfo (upval), SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getExperiencePlayabilityStatus(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 29
                    -- upvalues: u3 (val), a1 (upval), ExperienceInfo (upval), a1_2 (val), SetExperienceInfo (upval)
                    -- upvalues: SendCounter (upval), Constants (upval)
                    return (u3.getExperiencePlayability(a1)):andThen(
                        function(a1)
                            -- Line: 30
                            -- upvalues: ExperienceInfo (upval), a1_2 (upval), SetExperienceInfo (upval)
                            -- upvalues: SendCounter (upval), Constants (upval)
                            local v1 = a1[1]
                            local v2 = ExperienceInfo.fromGetPlayabilityStatus(v1)

                            a1_2:dispatch((SetExperienceInfo(v2)))
                            a1_2:dispatch((SendCounter(Constants.Counters.GetExperiencePlayability .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 38; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetExperiencePlayability .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 43; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetExperiencePlayability .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
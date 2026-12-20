-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetExperienceInfo
-- Decompile time: 3.73 ms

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
local getExperienceInfo = createInspectAndBuyKeyMapper("getExperienceInfo")

return function(a1)
    -- Line: 23
    -- upvalues: Thunk (val), u39 (val), Network (val), getExperienceInfo (val), PerformFetch (val)
    -- upvalues: ExperienceInfo (val), SetExperienceInfo (val), SendCounter (val), Constants (val)
    -- types: a1: string
    local u4 = tostring(a1)
    return (Thunk.new(
        script.Name,
        u39,
        function(a1, a2)
            -- Line: 26
            -- upvalues: Network (upval), getExperienceInfo (upval), u4 (ref), PerformFetch (upval)
            -- upvalues: ExperienceInfo (upval), SetExperienceInfo (upval), SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getExperienceInfo(a1:getState().storeId, u4)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 31
                    -- upvalues: u3 (val), u4 (upval), ExperienceInfo (upval), a1 (val), SetExperienceInfo (upval)
                    -- upvalues: SendCounter (upval), Constants (upval)
                    return (u3.getExperienceInfo(u4)):andThen(
                        function(a1_2)
                            -- Line: 32
                            -- upvalues: ExperienceInfo (upval), a1 (upval), SetExperienceInfo (upval)
                            -- upvalues: SendCounter (upval), Constants (upval)
                            local v1 = a1_2.data[1]
                            local v2 = ExperienceInfo.fromGetExperienceInfo(v1)

                            a1:dispatch((SetExperienceInfo(v2)))
                            a1:dispatch((SendCounter(Constants.Counters.GetExperienceInfo .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1_2) -- Line: 40; upvalues: a1 (upval), SendCounter (upval), Constants (upval)
                            a1:dispatch((SendCounter(Constants.Counters.GetExperienceInfo .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1)):catch(function(a1_2) -- Line: 45; upvalues: a1 (val), SendCounter (upval), Constants (upval)
                a1:dispatch((SendCounter(Constants.Counters.GetExperienceInfo .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    ))
end
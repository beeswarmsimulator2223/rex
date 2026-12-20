-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetVersionInfo
-- Decompile time: 4.55 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local AssetInfo = require(Parent.Models.AssetInfo)
local SetAssets = require(Parent.Actions.SetAssets)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local GetExperiencePlayability = require(Parent.Thunks.GetExperiencePlayability)
local GetExperienceInfo = require(Parent.Thunks.GetExperienceInfo)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u47 = {Network}
local getVersionInfo = createInspectAndBuyKeyMapper("getVersionInfo")

return function(a1)
    -- Line: 29
    -- upvalues: Thunk (val), u47 (val), Network (val), getVersionInfo (val), PerformFetch (val), AssetInfo (val)
    -- upvalues: SetAssets (val), GetExperiencePlayability (val), GetExperienceInfo (val), SendCounter (val)
    -- upvalues: Constants (val)
    return Thunk.new(
        script.Name,
        u47,
        function(a1_2, a2)
            -- Line: 30
            -- upvalues: Network (upval), getVersionInfo (upval), a1 (val), PerformFetch (upval), AssetInfo (upval)
            -- upvalues: SetAssets (upval), GetExperiencePlayability (upval), GetExperienceInfo (upval)
            -- upvalues: SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local v1 = getVersionInfo(a1_2:getState().storeId, a1)

            return (PerformFetch.Single(
                v1,
                function()
                    -- Line: 35
                    -- upvalues: u3 (val), a1 (upval), AssetInfo (upval), a1_2 (val), SetAssets (upval)
                    -- upvalues: GetExperiencePlayability (upval), GetExperienceInfo (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    return (u3.getVersionInfo(a1)):andThen(
                        function(a1_3)
                            -- Line: 36
                            -- upvalues: AssetInfo (upval), a1 (upval), a1_2 (upval), SetAssets (upval)
                            -- upvalues: GetExperiencePlayability (upval), GetExperienceInfo (upval)
                            -- upvalues: SendCounter (upval), Constants (upval)
                            local v1 = a1_3.data[1]
                            local creatingUniverseId = if not v1 then nil else v1.creatingUniverseId

                            if creatingUniverseId then
                                local v2 = tostring(creatingUniverseId)
                                local v3 = AssetInfo.fromGetVersionInfo(a1, v1)

                                a1_2:dispatch(
                                    (SetAssets({v3}))
                                )

                                a1_2:dispatch((GetExperiencePlayability(v2)))
                                a1_2:dispatch((GetExperienceInfo(v2)))
                            end

                            a1_2:dispatch((SendCounter(Constants.Counters.GetVersionInfo .. Constants.CounterSuffix.RequestSucceeded)))
                        end,
                        function(a1) -- Line: 55; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetVersionInfo .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 60; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetVersionInfo .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end
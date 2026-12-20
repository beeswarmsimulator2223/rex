-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetPlusExclusiveItemDetails
-- Decompile time: 2.54 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local AssetInfo = require(Parent.Models.AssetInfo)
local SetAssets = require(Parent.Actions.SetAssets)

require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local u35 = {Network}

return function(a1)
    -- Line: 22
    -- upvalues: Thunk (val), u35 (val), Network (val), AssetInfo (val), SetAssets (val), SendCounter (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    return Thunk.new(
        script.Name,
        u35,
        function(a1_2, a2)
            -- Line: 23
            -- upvalues: Network (upval), a1 (val), AssetInfo (upval), SetAssets (upval), SendCounter (upval)
            -- upvalues: Constants (upval)
            local v1 = a2[Network]
            local v2 = {}

            for i, j in a1 do
                table.insert(
                    v2,
                    {
                        itemType = Enum.AvatarItemType.Asset.Value,
                        id = tonumber(j) or 0,
                    }
                )
            end

            return (v1.getBatchItemDetailsV2(v2)):andThen(
                function(a1)
                    -- Line: 31
                    -- upvalues: AssetInfo (upval), a1_2 (val), SetAssets (upval), SendCounter (upval)
                    -- upvalues: Constants (upval)
                    if a1 and a1.data then
                        local v1 = {}

                        for i, j in a1.data do
                            table.insert(v1, (AssetInfo.fromGetItemDetailsV2(j)))
                        end

                        a1_2:dispatch((SetAssets(v1)))
                    end

                    a1_2:dispatch((SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestSucceeded)))
                end,
                function() -- Line: 42; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                    a1_2:dispatch((SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestRejected)))
                end
            )
        end
    )
end
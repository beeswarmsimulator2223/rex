-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.ReportOpenDetailsPage
-- Decompile time: 1.72 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Analytics = require(Parent.Services.Analytics)
local UtilityFunctions = require(Parent.UtilityFunctions)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u20 = {Analytics}

return function(a1)
    -- Line: 18
    -- upvalues: Thunk (val), u20 (val), Analytics (val), UtilityFunctions (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u20,
        function(a1_2, a2)
            -- Line: 19
            -- upvalues: Analytics (upval), a1 (val), UtilityFunctions (upval), SendCounter (upval), Constants (upval)
            local assetId, v1
            local v2 = a2[Analytics]

            if not a1 or not (a1.parentBundleId ~= nil) then
                v1 = "Asset"
                assetId = a1.assetId
            else
                v1 = "Bundle"
                assetId = UtilityFunctions.getBundleId(a1)
            end

            v2.reportItemDetailPageOpened(v1, assetId)
            a1_2:dispatch((SendCounter(Constants.Counters.ItemDetailPageOpened)))
        end
    )
end
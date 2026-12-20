-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.ReportPurchaseSuccessUnifiedEvent
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Analytics = require(Parent.Services.Analytics)
local GetPurchaseAnalyticsOptions = require(Parent.Selectors.GetPurchaseAnalyticsOptions)
local u14 = {Analytics}

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: Thunk (val), u14 (val), Analytics (val), GetPurchaseAnalyticsOptions (val)
    -- types: a3: number?
    return Thunk.new(
        script.Name,
        u14,
        function(a1_2, a2_2)
            -- Line: 22
            -- upvalues: Analytics (upval), a2 (val), a1 (val), GetPurchaseAnalyticsOptions (upval), a3 (val)
            a2_2[Analytics].reportPurchaseSuccessUnifiedEvent(a2, a1, GetPurchaseAnalyticsOptions(a1_2:getState(), a1, a2, a3))
        end
    )
end
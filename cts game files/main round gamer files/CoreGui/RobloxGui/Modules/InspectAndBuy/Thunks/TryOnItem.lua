-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.TryOnItem
-- Decompile time: 1.78 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Analytics = require(Parent.Services.Analytics)
local SetTryingOnInfo = require(Parent.Actions.SetTryingOnInfo)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local u21 = {Analytics}

return function(a1, a2, a3, a4, a5)
    -- Line: 18
    -- upvalues: Thunk (val), u21 (val), Analytics (val), SetTryingOnInfo (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u21,
        function(a1_2, a2_2)
            -- Line: 19
            -- upvalues: Analytics (upval), a4 (val), a5 (val), a2 (val), SetTryingOnInfo (upval), a1 (val), a3 (val)
            -- upvalues: SendCounter (upval), Constants (upval)
            local v1, v2
            local v3 = a2_2[Analytics]

            if not a4 then
                v1 = "Asset"
                v2 = a2
            else
                v1 = "Bundle"
                v2 = a5
            end

            v3.reportTryOnButtonClicked(v1, v2)
            a1_2:dispatch((SetTryingOnInfo(a1, a2, a3)))
            a1_2:dispatch((SendCounter(Constants.Counters.TryOnButtonClicked)))
        end
    )
end
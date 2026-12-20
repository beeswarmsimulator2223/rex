-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.SendCounter
-- Decompile time: 0.75 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Analytics = require(Parent.Services.Analytics)
local u10 = {Analytics}

return function(a1) -- Line: 12; upvalues: Thunk (val), u10 (val), Analytics (val)
    return Thunk.new(
        script.Name,
        u10,
        function(a1_2, a2) -- Line: 13; upvalues: Analytics (upval), a1 (val)
            a2[Analytics].sendCounter(a1)
        end
    )
end
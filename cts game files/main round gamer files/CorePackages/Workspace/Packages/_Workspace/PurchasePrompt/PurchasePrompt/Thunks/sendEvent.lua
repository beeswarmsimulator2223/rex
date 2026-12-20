-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.sendEvent
-- Decompile time: 2.10 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Services.Analytics)
local Thunk = require(Parent.Thunk)
local u10 = {Analytics}

return function(a1, a2) -- Line: 11; upvalues: Thunk (val), u10 (val), Analytics (val)
    return Thunk.new(
        script.Name,
        u10,
        function(a1_2, a2_2) -- Line: 12; upvalues: Analytics (upval), a1 (val), a2 (val)
            a2_2[Analytics].signalEvent(a1, a2)
        end
    )
end
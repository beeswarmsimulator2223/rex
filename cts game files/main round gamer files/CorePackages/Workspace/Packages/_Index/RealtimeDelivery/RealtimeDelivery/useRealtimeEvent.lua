-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.useRealtimeEvent
-- Decompile time: 1.10 ms

local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
require(RealtimeDelivery.RealtimeTypes)

local useRealtimeNamespace = require(script.Parent.useRealtimeNamespace)

return function(a1, a2, a3, a4)
    -- Line: 8
    -- upvalues: useRealtimeNamespace (val)
    -- types: a1: string, a2: string, a3: function, a4: table
    useRealtimeNamespace(
        a1,
        function(a1) -- Line: 14; upvalues: a2 (val), a3 (val)
            if a1.Type == a2 then
                a3(a1)
            end
        end,
        a4
    )
end
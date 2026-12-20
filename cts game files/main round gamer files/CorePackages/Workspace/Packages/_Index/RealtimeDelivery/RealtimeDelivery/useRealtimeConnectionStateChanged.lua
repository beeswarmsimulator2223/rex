-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.useRealtimeConnectionStateChanged
-- Decompile time: 2.21 ms

local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
local Parent = RealtimeDelivery.Parent
local List = require(Parent.Cryo).List
local React = require(Parent.React)

require(RealtimeDelivery.RealtimeTypes)

local useRobloxEventReceiver = require(script.Parent.useRobloxEventReceiver)
local useRealtimeNamespace = require(script.Parent.useRealtimeNamespace)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: useRobloxEventReceiver (val), React (val), useRealtimeNamespace (val), List (val)
    -- types: a1: string, a2: function, a3: table
    local u4 = useRobloxEventReceiver()
    local u8 = React.useRef(nil)
    local v1 = {a1}

    useRealtimeNamespace(
        a1,
        function(a1) -- Line: 20; upvalues: u8 (val)
            local SequenceNumber = a1.SequenceNumber

            if SequenceNumber then
                if u8.current == nil or u8.current < SequenceNumber then
                    u8.current = SequenceNumber
                end
            end
        end,
        List.join(v1, a3)
    )

    local useEffect = React.useEffect
    local join_2 = List.join
    local v2 = {u4, u8.current}

    useEffect(
        function() -- Line: 29; upvalues: u4 (val), a1 (val), u8 (val), a2 (val)
            local u5 = u4:observeEvent(
                "signalR",
                function(a1_2, a2_2, a3) -- Line: 32; upvalues: a1 (upval), u8 (upval), a2 (upval)
                    local v1 = a3[a1]
                    local v2 = if v1 ~= nil then
                        if u8.current ~= nil then u8.current ~= v1 else true
                    else
                        false

                    if v1 then
                        u8.current = v1
                    end

                    a2(a1_2, v2)
                end
            )
            return function() -- Line: 47; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        join_2(v2, a3)
    )
end
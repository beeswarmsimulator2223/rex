-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.useTopicNotification
-- Decompile time: 2.32 ms

local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
local React = require(RealtimeDelivery.Parent.React)

require(script.Parent.TopicEventReceiver)

local TopicRealtimeContext = require(script.Parent.TopicRealtimeContext)

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: React (val), TopicRealtimeContext (val)
    -- types: a1: string?, a2: function
    local u6 = React.useContext(TopicRealtimeContext)
    local u10 = React.useRef(a2)
    local onError = if not a3 then nil else a3.onError
    local u17 = React.useRef(onError)
    local u21 = React.useRef(nil)
    local v1 = {a2}

    React.useEffect(
        function() -- Line: 21; upvalues: u10 (val), a2 (val)
            u10.current = a2
        end,
        v1
    )

    v1 = {onError or false}
    React.useEffect(
        function() -- Line: 25; upvalues: u17 (val), onError (val)
            u17.current = onError
        end,
        v1
    )

    v1 = {a1 or false, u6}
    React.useEffect(
        function() -- Line: 31; upvalues: u21 (val), a1 (val), u6 (val), u10 (val), u17 (val)
            local v1
            local current = u21.current

            if not a1 then
                v1 = nil
            else
                local v2 = {
                    onError = function(a1) -- Line: 37; upvalues: u17 (upval)
                        local current = u17.current

                        if current then
                            current(a1)
                        end
                    end,
                }
                v1 = u6:observeTopic(
                    a1,
                    function(a1) -- Line: 34; upvalues: u10 (upval)
                        u10.current(a1)
                    end,
                    v2
                )
            end

            u21.current = v1

            if current then
                current:disconnect()
            end
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 50; upvalues: u21 (val)
            return function() -- Line: 51; upvalues: u21 (upval)
                local current = u21.current
                u21.current = nil

                if current then
                    current:disconnect()
                end
            end
        end,
        {}
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.useRelativeTimestampSignalBinding
-- Decompile time: 2.57 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DateTime = require(Parent.Time).DateTime
local getConversationTimestamp = require(AppChat.Utils.getConversationTimestamp)

local function computeTimestamp(a1)
    -- Line: 19
    -- upvalues: getConversationTimestamp (val), DateTime (val)
    -- types: a1: number?
    if a1 == nil then
        return ""
    end

    return getConversationTimestamp(DateTime.fromUnixTimestamp(a1))
end

return function(a1, a2)
    -- Line: 28
    -- upvalues: React (val), Signals (val), computeTimestamp (val), SignalsReact (val)
    -- types: a2: function
    local u5 = React.useState(function() -- Line: 32; upvalues: Signals (upval)
        local v1, v2 = Signals.createSignal(0)
        return {signal = v1, setSignal = v2}
    end)
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 40; upvalues: u5 (val)
            local scheduleUpdate
            local u0 = false
            local u1 = 0

            function scheduleUpdate() -- Line: 44; upvalues: u0 (ref), u1 (ref), u5 (upval), scheduleUpdate (val)
                task.delay(
                    30,
                    function() -- Line: 45; upvalues: u0 (upval), u1 (upval), u5 (upval), scheduleUpdate (upval)
                        if u0 then
                            return
                        end

                        u1 = u1 + 1
                        u5.setSignal(u1)
                        scheduleUpdate()
                    end
                )
            end

            task.delay(
                30,
                function() -- Line: 45; upvalues: u0 (ref), u1 (ref), u5 (upval), scheduleUpdate (val)
                    if u0 then
                        return
                    end

                    u1 = u1 + 1
                    u5.setSignal(u1)
                    scheduleUpdate()
                end
            )

            return function() -- Line: 57; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v1
    )

    v1 = {u5, a2}
    local u18 = React.useCallback(
        function(a1, a2_2) -- Line: 62; upvalues: u5 (val), computeTimestamp (upval), a2 (val); types: a1: userdata
            u5.signal(a2_2)
            return computeTimestamp(a2(a1, a2_2))
        end,
        v1
    )

    return SignalsReact.useSignalBinding(function(a1_2) -- Line: 67; upvalues: u18 (val), a1 (val)
        return u18(a1(a1_2), a1_2)
    end)
end
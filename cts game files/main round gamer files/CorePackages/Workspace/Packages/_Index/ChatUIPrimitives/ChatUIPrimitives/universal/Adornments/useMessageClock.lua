-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Adornments.useMessageClock
-- Decompile time: 2.03 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

local function readWallClockMs() -- Line: 8
    return DateTime.now().UnixTimestampMillis
end

return function(a1) -- Line: 18; upvalues: React (val), readWallClockMs (val), Signals (val); types: a1: table
    local u7 = React.useRef(a1.getNowMs or readWallClockMs)
    local getNowMs_2 = a1.getNowMs or readWallClockMs
    u7.current = getNowMs_2
    local u17 = React.useMemo(
        function() -- Line: 22; upvalues: Signals (upval), u7 (val)
            local v1, v2 = Signals.createSignal(u7.current())
            return {now = v1, setNow = v2}
        end,
        {}
    )
    local u21 = a1.enabled ~= false
    local u24 = a1.intervalSeconds or 30
    local v1 = {u21, u24}

    React.useEffect(
        function() -- Line: 30; upvalues: u21 (val), u17 (val), u7 (val), u24 (val)
            local scheduleNext

            if not u21 then
                return function() -- Line: 32
                end
            end

            u17.setNow(u7.current())

            local u8 = nil

            function scheduleNext()
                -- Line: 36
                -- upvalues: u8 (ref), u24 (upval), u17 (upval), u7 (upval), scheduleNext (val)
                u8 = task.delay(
                    u24,
                    function() -- Line: 37; upvalues: u8 (upval), u17 (upval), u7 (upval), scheduleNext (upval)
                        u8 = nil
                        u17.setNow(u7.current())
                        scheduleNext()
                    end
                )
            end

            u8 = task.delay(
                u24,
                function() -- Line: 37; upvalues: u8 (ref), u17 (upval), u7 (upval), scheduleNext (val)
                    u8 = nil
                    u17.setNow(u7.current())
                    scheduleNext()
                end
            )

            return function() -- Line: 44; upvalues: u8 (ref)
                if u8 ~= nil then
                    task.cancel(u8)

                    u8 = nil
                end
            end
        end,
        v1
    )

    return u17.now
end
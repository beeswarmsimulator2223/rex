-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Waveform.useTickClock
-- Decompile time: 2.81 ms

local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

return {
    useTickClock = function(a1) -- Line: 38; upvalues: React (val), RunService (val); types: a1: table
        local u4 = React.useRef(a1.onTick)
        u4.current = a1.onTick
        local u9 = React.useRef(a1.onFrame)
        u9.current = a1.onFrame
        local intervalSec = a1.intervalSec
        local enabled = a1.enabled
        local testHeartbeat = a1.testHeartbeat

        if not testHeartbeat then
            testHeartbeat = RunService.Heartbeat
        end

        local v1 = {enabled, intervalSec, testHeartbeat}
        React.useEffect(
            function()
                -- Line: 49
                -- upvalues: enabled (val), testHeartbeat (val), intervalSec (val), u4 (val), u9 (val)
                if not enabled then
                    return
                end

                local u1 = 0
                local u6 = testHeartbeat:Connect(function(a1)
                    -- Line: 55
                    -- upvalues: u1 (ref), intervalSec (upval), u4 (upval), u9 (upval)
                    -- types: a1: number
                    local v1, v2
                    local v3 = intervalSec
                    local v4 = u1 + a1

                    if not (v3 <= 0) then
                        local v5 = math.floor(v4 / v3)
                        v1 = v5
                        v2 = v4 - v5 * v3
                    else
                        v1 = 0
                        v2 = v4
                    end

                    for i = 1, v1 do
                        u4.current()
                    end

                    v4 = if not (intervalSec > 0) then 0 else v2 / intervalSec
                    u9.current(v4)
                end)

                return function() -- Line: 67; upvalues: u6 (val)
                    u6:Disconnect()
                end
            end,
            v1
        )
    end,
    advanceClock = function(a1, a2, a3) -- Line: 29; types: a1: number, a2: number, a3: number
        local v1 = a1 + a2

        if a3 <= 0 then
            return 0, v1
        end

        local v2 = math.floor(v1 / a3)

        return v2, v1 - v2 * a3
    end,
}
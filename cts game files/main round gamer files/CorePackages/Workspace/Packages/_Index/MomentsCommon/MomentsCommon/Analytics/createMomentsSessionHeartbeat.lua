-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.createMomentsSessionHeartbeat
-- Decompile time: 1.26 ms

local reportMomentsRealtimeEvent = require(script.Parent.reportMomentsRealtimeEvent)
local u5 = {}

function u5.schedule(a1, a2) -- Line: 32; types: a1: number, a2: function
    return task.delay(a1, a2)
end

function u5.cancel(a1) -- Line: 35; types: a1: thread
    task.cancel(a1)
end

return function(a1, a2, a3)
    -- Line: 40
    -- upvalues: reportMomentsRealtimeEvent (val), u5 (val)
    -- types: a1: number?, a2: function?, a3: table?
    local tick
    local u3 = a1 or 60
    local reportMomentsSessionHeartbeat = a2

    if not reportMomentsSessionHeartbeat then
        reportMomentsSessionHeartbeat = reportMomentsRealtimeEvent.reportMomentsSessionHeartbeat
    end

    local u9 = a3

    if not u9 then
        u9 = u5
    end

    local u10 = nil
    local u11 = nil

    function tick()
        -- Line: 54
        -- upvalues: u11 (ref), reportMomentsSessionHeartbeat (val), u10 (ref), u9 (val), u3 (val), tick (val)
        if u11 == nil then
            return
        end

        reportMomentsSessionHeartbeat(u11)

        u10 = u9.schedule(u3, tick)
    end

    return {
        start = function(a1) -- Line: 70; upvalues: u10 (ref), u9 (val), u11 (ref), u3 (val), tick (val); types: a1: string
            if u10 ~= nil then
                u9.cancel(u10)

                u10 = nil
            end

            u11 = nil
            u11 = a1
            u10 = u9.schedule(u3, tick)
        end,
        stop = function() -- Line: 62; upvalues: u10 (ref), u9 (val), u11 (ref)
            if u10 ~= nil then
                u9.cancel(u10)

                u10 = nil
            end

            u11 = nil
        end,
    }
end
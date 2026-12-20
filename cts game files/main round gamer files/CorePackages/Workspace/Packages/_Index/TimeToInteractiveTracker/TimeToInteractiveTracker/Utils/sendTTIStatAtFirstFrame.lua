-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.sendTTIStatAtFirstFrame
-- Decompile time: 3.19 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
require(TimeToInteractiveTracker.Stores.types)

local now = require(TimeToInteractiveTracker.Utils.now)
local sendTTIStat = require(TimeToInteractiveTracker.Utils.sendTTIStat)
local buildTTIStatArgs = require(TimeToInteractiveTracker.Utils.buildTTIStatArgs)
local frameSignal = require(TimeToInteractiveTracker.Utils.frameSignal)
local getAppLifecycleObserverService = require(TimeToInteractiveTracker.Utils.getAppLifecycleObserverService)
local logTTIDiscard = require(TimeToInteractiveTracker.Utils.logTTIDiscard)
local FFlagTTITrackerDropEventsOnAppHide = require(TimeToInteractiveTracker.Utils.FFlagTTITrackerDropEventsOnAppHide)
local u41 = require(TimeToInteractiveTracker.Utils.FIntTTIFirstFrameMaxWaitMs) / 1000

return function(a1, a2)
    -- Line: 20
    -- upvalues: now (val), frameSignal (val), u41 (val), logTTIDiscard (val), buildTTIStatArgs (val), sendTTIStat (val)
    -- upvalues: FFlagTTITrackerDropEventsOnAppHide (val), getAppLifecycleObserverService (val)
    local u3 = now()
    local u4 = nil
    local u8 = frameSignal.once(function()
        -- Line: 23
        -- upvalues: now (upval), u4 (ref), u3 (val), u41 (upval), logTTIDiscard (upval), a1 (val)
        -- upvalues: buildTTIStatArgs (upval), a2 (val), sendTTIStat (upval)
        local u1 = now()

        if u4 then
            u4:Disconnect()
        end

        local v1 = u1 - u3

        if u41 < v1 then
            logTTIDiscard(a1.statName, "lateFrame")
            return
        end

        local u19 = buildTTIStatArgs(a1, u1)

        if a2 then
            a2(function(a1_2) -- Line: 35; upvalues: a1 (upval), u1 (val), u19 (val)
                local v1 = a1_2[a1.statName]

                if v1 ~= nil and v1.startTime == a1.startTime and v1.sent then
                    local v2 = table.clone(v1)
                    v2.endTime = u1
                    v2.deltaMs = u19.deltaMs
                    local v3 = table.clone(a1_2)
                    v3[a1.statName] = v2

                    return v3
                end

                return a1_2
            end)
        end

        sendTTIStat(u19)
    end)

    if FFlagTTITrackerDropEventsOnAppHide then
        local v1 = getAppLifecycleObserverService()

        if v1 then
            u4 = (v1.OnHide:Once(function() -- Line: 55; upvalues: u8 (val), logTTIDiscard (upval), a1 (val)
                u8:Disconnect()
                logTTIDiscard(a1.statName, "backgrounded")
            end))
        end
    end
end
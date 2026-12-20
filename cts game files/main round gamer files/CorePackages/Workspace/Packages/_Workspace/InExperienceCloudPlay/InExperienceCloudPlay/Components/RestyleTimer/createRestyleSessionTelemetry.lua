-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Components.RestyleTimer.createRestyleSessionTelemetry
-- Decompile time: 8.07 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)

local function getSecondsLeft() -- Line: 16; upvalues: getCloudClientService (val)
    local v1 = getCloudClientService()

    if v1 and not (v1.SessionTimeLimit <= 0) then
        return v1.SessionTimeLimit - v1:GetSessionElapsedTime()
    end

    return nil
end

local function hasTimeRunOut() -- Line: 24; upvalues: getCloudClientService (val)
    local v1 = getCloudClientService()
    local v2 = if not v1 then
        nil
    else
        if not (v1.SessionTimeLimit <= 0) then
            v1.SessionTimeLimit - v1:GetSessionElapsedTime()
        else
            nil
    v1 = false

    if v2 ~= nil then
        v1 = v2 <= 0
    end

    return v1
end

return function() -- Line: 31; upvalues: CloudPlayTelemetry (val), getCloudClientService (val)
    local scheduleExpiry
    local u0 = 0
    local u1 = false
    local u2 = false
    local u3 = 0
    local u4 = 0
    local u5 = nil
    local u6 = nil
    local u7 = nil
    local u8 = 0
    local u9 = nil

    local function sendSummary(a1)
        -- Line: 43
        -- upvalues: u2 (ref), u1 (ref), CloudPlayTelemetry (upval), u6 (ref), u8 (ref), u7 (ref), u3 (ref), u4 (ref)
        if not u2 and u1 then
            u2 = true
            local logRestyleSessionSummary = CloudPlayTelemetry.logRestyleSessionSummary
            local v1 = {endReason = a1, filterEnabledAtEnd = u6 == true}
            local v2 = u8
            v1.secondsWithFilterOff = v2 + (if not u7 then 0 else os.clock() - u7)
            v1.toggleCount = u3
            v1.popoverOpenCount = u4

            logRestyleSessionSummary(v1)
        end
    end

    local u11 = {}

    function scheduleExpiry()
        -- Line: 59
        -- upvalues: u9 (ref), getCloudClientService (upval), u2 (ref), u11 (val), scheduleExpiry (val)
        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        local v1 = getCloudClientService()
        local v2 = if not v1 then
            nil
        else
            if not (v1.SessionTimeLimit <= 0) then
                v1.SessionTimeLimit - v1:GetSessionElapsedTime()
            else
                nil

        if v2 and not u2 then
            u9 = task.delay(
                math.max(0, v2),
                function()
                    -- Line: 68
                    -- upvalues: u9 (upval), getCloudClientService (upval), u11 (upval), scheduleExpiry (upval)
                    u9 = nil
                    local v1 = getCloudClientService()
                    local v2 = if not v1 then
                        nil
                    else
                        if not (v1.SessionTimeLimit <= 0) then
                            v1.SessionTimeLimit - v1:GetSessionElapsedTime()
                        else
                            nil
                    local v3 = false

                    if v2 ~= nil then
                        v3 = v2 <= 0
                    end

                    if v3 then
                        u11.timerExpired()
                        return
                    end

                    scheduleExpiry()
                end
            )
        end
    end

    function u11.mount() -- Line: 79; upvalues: u0 (ref), u11 (val), sendSummary (val), getCloudClientService (upval)
        u0 = u0 + 1
        return function()
            -- Line: 81
            -- upvalues: u0 (upval), u11 (upval), sendSummary (upval), getCloudClientService (upval)
            u0 = u0 - 1
            u11.popoverClosed("hidden")

            task.defer(function()
                -- Line: 86
                -- upvalues: u0 (upval), sendSummary (upval), getCloudClientService (upval)
                if u0 == 0 then
                    local v1 = sendSummary
                    local v2 = getCloudClientService()
                    local v3 = if not v2 then
                        nil
                    else
                        if not (v2.SessionTimeLimit <= 0) then
                            v2.SessionTimeLimit - v2:GetSessionElapsedTime()
                        else
                            nil
                    local v4 = false

                    if v3 ~= nil then
                        v4 = v3 <= 0
                    end

                    v1(if not v4 then "left_early" else "timer_expired")
                end
            end)
        end
    end

    function u11.chipShown()
        -- Line: 94
        -- upvalues: u1 (ref), CloudPlayTelemetry (upval), getCloudClientService (upval), scheduleExpiry (val)
        if u1 then
            return
        end

        u1 = true
        CloudPlayTelemetry.logRestyleChipShown()

        local v1 = getCloudClientService()

        if v1 then
            (v1:GetPropertyChangedSignal("SessionTimeLimit")):Connect(scheduleExpiry)
        end

        scheduleExpiry()
    end

    function u11.popoverOpened() -- Line: 108; upvalues: u5 (ref), u4 (ref), CloudPlayTelemetry (upval)
        if u5 then
            return
        end

        u5 = os.clock()
        u4 = u4 + 1

        CloudPlayTelemetry.logRestylePopoverOpened()
    end

    function u11.popoverClosed(a1) -- Line: 117; upvalues: u5 (ref), CloudPlayTelemetry (upval)
        local v1 = u5

        if not v1 then
            return
        end

        u5 = nil
        CloudPlayTelemetry.logRestylePopoverClosed(a1, (os.clock() - v1) * 1000)
    end

    function u11.toggled(a1) -- Line: 126; upvalues: u3 (ref), CloudPlayTelemetry (upval); types: a1: boolean
        u3 = u3 + 1
        CloudPlayTelemetry.logRestyleToggled(a1, u3)
    end

    function u11.filterChanged(a1) -- Line: 131; upvalues: u6 (ref), u7 (ref), u8 (ref); types: a1: boolean
        if u6 == a1 then
            return
        end

        u6 = a1

        if not a1 then
            u7 = os.clock()
            return
        end

        if not u7 then
            return
        end

        u8 = u8 + (os.clock() - u7)
        u7 = nil
    end

    function u11.timerExpired() -- Line: 146; upvalues: sendSummary (val)
        sendSummary("timer_expired")
    end

    return u11
end
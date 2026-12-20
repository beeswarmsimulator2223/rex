-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Timing.SimpleTimer
-- Decompile time: 4.04 ms

local Logger = require(script.Parent.Parent.Logger)

local function v1(a1, a2) -- Line: 3; types: a1: userdata, a2: userdata
    return (a1.UnixTimestampMillis - a2.UnixTimestampMillis) / 1000
end

return function(a1) -- Line: 23; upvalues: Logger (val); types: a1: table?
    local onReachingThreshold, timeoutThreshold
    local u1 = nil
    local u2 = nil
    local u3 = nil
    local u4 = nil

    if not a1 then
        timeoutThreshold = nil
    else
        timeoutThreshold = a1.timeoutThreshold

        if not timeoutThreshold then
            timeoutThreshold = nil
        end
    end

    if not a1 then
        onReachingThreshold = nil
    else
        onReachingThreshold = a1.onReachingThreshold

        if not onReachingThreshold then
            onReachingThreshold = nil
        end
    end

    local function v1() -- Line: 33; upvalues: u1 (ref), u2 (ref)
        if u1 and u2 then
            return u2 - u1
        end

        return -1
    end

    local function v2() -- Line: 54; upvalues: u4 (ref)
        if u4 then
            task.cancel(u4)
        end
    end

    local function v3() -- Line: 66; upvalues: timeoutThreshold (val), onReachingThreshold (val), u4 (ref)
        if timeoutThreshold and onReachingThreshold then
            local u2 = onReachingThreshold
            u4 = task.delay(
                timeoutThreshold,
                function() -- Line: 73; upvalues: u4 (upval), u2 (val)
                    u4 = nil
                    u2()
                end
            )
        end
    end

    return {
        start = function(a1)
            -- Line: 79
            -- upvalues: u1 (ref), u3 (ref), timeoutThreshold (val), onReachingThreshold (val), u4 (ref), Logger (upval)
            -- types: a1: userdata?
            if u1 then
                Logger:warning("Timer has been already started")
                return
            end

            u1 = os.clock()
            u3 = a1 or DateTime.now()

            if a1 then
                u1 = (u3.UnixTimestampMillis - (DateTime.now()).UnixTimestampMillis) / 1000
            end

            if not timeoutThreshold or not onReachingThreshold then
                return
            end

            local u18 = onReachingThreshold
            u4 = task.delay(
                timeoutThreshold,
                function() -- Line: 73; upvalues: u4 (upval), u18 (val)
                    u4 = nil
                    u18()
                end
            )
        end,
        getStartTimestamp = function() -- Line: 106; upvalues: u3 (ref), Logger (upval)
            if u3 then
                return u3
            end

            Logger:warning("Timer has not been started yet")

            return nil
        end,
        stop = function() -- Line: 92; upvalues: u4 (ref), u1 (ref), u2 (ref), Logger (upval)
            if u4 then
                task.cancel(u4)
            end

            if not u1 then
                if u1 then
                    Logger:warning("Timer has been already stopped")
                else
                    Logger:warning("Timer has not been started yet")
                end
            elseif not u2 then
                u2 = os.clock()
            elseif u1 then
                Logger:warning("Timer has been already stopped")
            else
                Logger:warning("Timer has not been started yet")
            end

            if u1 and u2 then
                return u2 - u1
            end

            return -1
        end,
        clear = function() -- Line: 60; upvalues: u1 (ref), u2 (ref), u4 (ref)
            u1 = nil
            u2 = nil

            if u4 then
                task.cancel(u4)
            end
        end,
        getTime = function() -- Line: 40; upvalues: u1 (ref), u2 (ref), Logger (upval)
            local v1 = nil

            if not u1 then
                if u1 then
                    Logger:warning("Timer has been already stopped")
                else
                    Logger:warning("Timer has not been started yet")
                end
            elseif not u2 then
                v1 = os.clock()
            elseif u1 then
                Logger:warning("Timer has been already stopped")
            else
                Logger:warning("Timer has not been started yet")
            end

            if u1 and v1 then
                return v1 - u1
            end

            return -1
        end,
    }
end
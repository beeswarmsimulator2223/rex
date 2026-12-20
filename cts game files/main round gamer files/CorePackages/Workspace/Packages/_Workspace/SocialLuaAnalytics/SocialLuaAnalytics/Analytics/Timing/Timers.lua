-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Timing.Timers
-- Decompile time: 5.58 ms

local HttpService = game:GetService("HttpService")
local SimpleTimer = require(script.Parent.SimpleTimer)
local Logger = require(script.Parent.Parent.Logger)

return function(a1) -- Line: 16; upvalues: Logger (val), HttpService (val), SimpleTimer (val)
    local u1 = {}

    local function v1(a1) -- Line: 19; upvalues: u1 (val), Logger (upval); types: a1: string
        if not u1[a1] then
            Logger:warning("(Clear) Timer with this key doesn't exist: " .. (tostring(a1)))
            return
        end

        u1[a1].clear()

        u1[a1] = nil
    end

    local function v2(a1, a2) -- Line: 29; upvalues: u1 (val), Logger (upval); types: a1: string, a2: function?
        if a2 then
            return function() -- Line: 31; upvalues: a1 (val), u1 (upval), Logger (upval), a2 (val)
                if u1[a1] then
                    u1[a1].clear()

                    u1[a1] = nil
                else
                    Logger:warning("(Clear) Timer with this key doesn't exist: " .. (tostring(a1)))
                end

                a2()
            end
        end

        return nil
    end

    local function u4(a1_2)
        -- Line: 38
        -- upvalues: HttpService (upval), u1 (val), SimpleTimer (upval), a1 (val), Logger (upval)
        -- types: a1_2: string?
        local v1
        local u6 = a1_2

        if not u6 then
            u6 = HttpService:GenerateGUID(false)
        end

        if u1[u6] then
            Logger:warning("(Start) Timer with this key already exists: " .. (tostring(u6)))
            return u6
        end

        local v2 = u1
        local v3 = SimpleTimer
        local v4 = {timeoutThreshold = a1 and a1.timeoutThreshold or nil}

        if not a1 then
            v1 = nil
        else
            local onReachingThreshold = a1.onReachingThreshold
            v1 = (if not onReachingThreshold then
                nil
            else
                function() -- Line: 31; upvalues: u6 (val), u1 (upval), Logger (upval), onReachingThreshold (val)
                    if u1[u6] then
                        u1[u6].clear()

                        u1[u6] = nil
                    else
                        Logger:warning("(Clear) Timer with this key doesn't exist: " .. (tostring(u6)))
                    end

                    onReachingThreshold()
                end)
                or nil
        end

        v4.onReachingThreshold = v1
        v2[u6] = (v3(v4))

        return u6
    end

    return {
        start = function(a1, a2) -- Line: 52; upvalues: u4 (val), u1 (val); types: a1: string?, a2: userdata?
            local v1 = u4(a1)
            u1[v1].start(a2)

            return v1
        end,
        stop = function(a1) -- Line: 59; upvalues: u1 (val), Logger (upval); types: a1: string
            if not u1[a1] then
                Logger:warning("(Stop) Timer with this key doesn't exist: " .. (tostring(a1)))
                return -1
            end

            local v1 = u1[a1].stop()

            if not u1[a1] then
                Logger:warning("(Clear) Timer with this key doesn't exist: " .. (tostring(a1)))
                return v1
            end

            u1[a1].clear()

            u1[a1] = nil

            return v1
        end,
        getTime = function(a1) -- Line: 71; upvalues: u1 (val), Logger (upval); types: a1: string
            if u1[a1] then
                return u1[a1].getTime()
            end

            Logger:warning("(getTime) Timer with this key doesn't exist: " .. (tostring(a1)))

            return -1
        end,
        getStartTimestamp = function(a1) -- Line: 80; upvalues: u1 (val), Logger (upval); types: a1: string
            if u1[a1] then
                return u1[a1].getStartTimestamp()
            end

            Logger:warning("(startTimeStamp) Timer with this key doesn't exist: " .. (tostring(a1)))

            return nil
        end,
    }
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Timing.reportPromiseLoadingTimeWrapper
-- Decompile time: 3.67 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local Parent = SocialLuaAnalytics.Parent
local Promise = require(Parent.Promise)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local EventTypes = require(SocialLuaAnalytics.Analytics.Enums).EventTypes

require(Parent.LuauPolyfill)

local Timers = require(script.Parent.Timers)

return function(a1, a2, a3)
    -- Line: 54
    -- upvalues: Timers (val), EventTypes (val), RetrievalStatus (val), Promise (val)
    -- types: a2: function, a3: table
    return function(...)
        -- Line: 59
        -- upvalues: Timers (upval), a3 (val), a2 (val), EventTypes (upval), a1 (val), RetrievalStatus (upval)
        -- upvalues: Promise (upval)
        local u0 = {}
        u0[1] = ...
        local u3 = Timers()
        local u5 = u3.start()

        local function u6(a1, a2_2)
            -- Line: 65
            -- upvalues: a3 (upval), u3 (val), u5 (val), a2 (upval), u0 (val), EventTypes (upval)
            -- types: a1: string
            if a3 and a3.fireEvent then
                local v1 = u3.stop(u5)
                local v2 = a2(unpack(u0)) or {}

                a3.fireEvent(
                    EventTypes.LoadingTime,
                    {
                        fetch = v2.fetch,
                        nextPage = v2.nextPage,
                        status = a1,
                        result = a2_2,
                    },
                    v1
                )
            end
        end

        return ((a1(...)):andThen(function(a1) -- Line: 80; upvalues: u6 (val), RetrievalStatus (upval)
            pcall(function() -- Line: 81; upvalues: u6 (upval), RetrievalStatus (upval), a1 (val)
                u6(RetrievalStatus.Done, a1)
            end)
            return a1
        end)):catch(function(a1) -- Line: 86; upvalues: u6 (val), RetrievalStatus (upval), Promise (upval)
            pcall(function() -- Line: 87; upvalues: u6 (upval), RetrievalStatus (upval)
                u6(RetrievalStatus.Failed)
            end)
            return Promise.reject(a1)
        end)
    end
end
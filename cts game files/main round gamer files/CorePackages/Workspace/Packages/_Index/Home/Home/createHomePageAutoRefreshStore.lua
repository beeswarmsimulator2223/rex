-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.createHomePageAutoRefreshStore
-- Decompile time: 5.69 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local Signals = require(Parent.Signals)
local getSduiApiStore = require(Parent.SduiSharedUtilities).getSduiApiStore
local HomeConstants = require(Home.HomeConstants)
local refreshHomePage = require(Home.refreshHomePage)
local FFlagLuaAppSduiHomeAutoRefreshFailureBackoff = require(Home.Flags.FFlagLuaAppSduiHomeAutoRefreshFailureBackoff)
local u28 = game:DefineFastInt("SduiHomePageAutoRefreshIntervalSeconds", 10800)

local function defaultSchedule(a1, a2) -- Line: 20; types: a1: number, a2: function
    local u2 = true
    local u5 = task.defer(function() -- Line: 22; upvalues: a1 (val), u2 (ref), a2 (val)
        local v1 = a1

        while v1 > 0 do
            if not u2 then
                break
            end

            v1 = v1 - task.wait((math.min(v1, 300)))
        end

        if u2 then
            u2 = false
            a2()
        end
    end)

    return function() -- Line: 33; upvalues: u2 (ref), u5 (val)
        if u2 then
            u2 = false
            task.cancel(u5)
        end
    end
end

return function()
    -- Line: 41
    -- upvalues: FFlagLuaAppSduiHomeAutoRefreshFailureBackoff (val), refreshHomePage (val), HomeConstants (val)
    -- upvalues: u28 (val), Signals (val), getSduiApiStore (val)
    local scheduleRefresh
    local u0 = nil
    local u1 = nil
    local u2 = nil

    local function clearTimer() -- Line: 46; upvalues: u0 (ref)
        if u0 then
            u0()

            u0 = nil
        end
    end

    local function stop() -- Line: 53; upvalues: u1 (ref), u0 (ref)
        if u1 then
            u1()

            u1 = nil
        end

        if u0 then
            u0()

            u0 = nil
        end
    end

    function scheduleRefresh(a1)
        -- Line: 61
        -- upvalues: u0 (ref), FFlagLuaAppSduiHomeAutoRefreshFailureBackoff (upval), u2 (ref), refreshHomePage (upval)
        -- upvalues: HomeConstants (upval), u28 (upval), scheduleRefresh (val)
        -- types: a1: number
        local function u1()
            -- Line: 62
            -- upvalues: u0 (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoff (upval), u2 (upval)
            -- upvalues: refreshHomePage (upval), HomeConstants (upval), u28 (upval), scheduleRefresh (upval)
            u0 = nil

            if FFlagLuaAppSduiHomeAutoRefreshFailureBackoff then
                u2 = os.clock()
            end

            local v1 = refreshHomePage(HomeConstants.RequestIntent.AutoRefresh, nil, false)

            if v1 then
                v1:catch(function(a1) -- Line: 69; upvalues: u28 (upval), scheduleRefresh (upval)
                    warn("We failed to auto-refresh SDUI Home!", a1)

                    if u28 > 0 then
                        scheduleRefresh(u28)
                    end
                end)
            end
        end

        local u2_2 = true
        local u5 = task.defer(function() -- Line: 22; upvalues: a1 (val), u2_2 (ref), u1 (val)
            local v1 = a1

            while v1 > 0 do
                if not u2_2 then
                    break
                end

                v1 = v1 - task.wait((math.min(v1, 300)))
            end

            if u2_2 then
                u2_2 = false
                u1()
            end
        end)

        function u0() -- Line: 33; upvalues: u2_2 (ref), u5 (val)
            if u2_2 then
                u2_2 = false
                task.cancel(u5)
            end
        end
    end

    return {
        start = function()
            -- Line: 79
            -- upvalues: u1 (ref), u0 (ref), Signals (upval), getSduiApiStore (upval), HomeConstants (upval)
            -- upvalues: u28 (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoff (upval), u2 (ref)
            -- upvalues: refreshHomePage (upval), scheduleRefresh (val), stop (val)
            if u1 then
                u1()

                u1 = nil
            end

            if u0 then
                u0()

                u0 = nil
            end

            u1 = Signals.createEffect(function(a1)
                -- Line: 81
                -- upvalues: getSduiApiStore (upval), HomeConstants (upval), u0 (upval), u28 (upval)
                -- upvalues: FFlagLuaAppSduiHomeAutoRefreshFailureBackoff (upval), u2 (upval), refreshHomePage (upval)
                -- upvalues: scheduleRefresh (upval)
                local v1 = getSduiApiStore().getDataUpdatedTimestamp(HomeConstants.ConfigKey, a1)

                if u0 then
                    u0()

                    u0 = nil
                end

                if v1 and u28 > 0 then
                    local v2 = v1

                    if FFlagLuaAppSduiHomeAutoRefreshFailureBackoff and u2 then
                        v2 = math.max(v2, u2)
                    end

                    local u31 = math.max(0, v2 + u28 - (os.clock()))

                    local function u32()
                        -- Line: 62
                        -- upvalues: u0 (upval), FFlagLuaAppSduiHomeAutoRefreshFailureBackoff (upval), u2 (upval)
                        -- upvalues: refreshHomePage (upval), HomeConstants (upval), u28 (upval)
                        -- upvalues: scheduleRefresh (upval)
                        u0 = nil

                        if FFlagLuaAppSduiHomeAutoRefreshFailureBackoff then
                            u2 = os.clock()
                        end

                        local v1 = refreshHomePage(HomeConstants.RequestIntent.AutoRefresh, nil, false)

                        if v1 then
                            v1:catch(function(a1) -- Line: 69; upvalues: u28 (upval), scheduleRefresh (upval)
                                warn("We failed to auto-refresh SDUI Home!", a1)

                                if u28 > 0 then
                                    scheduleRefresh(u28)
                                end
                            end)
                        end
                    end

                    local u33 = true
                    local u36 = task.defer(function() -- Line: 22; upvalues: u31 (val), u33 (ref), u32 (val)
                        local v1 = u31

                        while v1 > 0 do
                            if not u33 then
                                break
                            end

                            v1 = v1 - task.wait((math.min(v1, 300)))
                        end

                        if u33 then
                            u33 = false
                            u32()
                        end
                    end)

                    function u0() -- Line: 33; upvalues: u33 (ref), u36 (val)
                        if u33 then
                            u33 = false
                            task.cancel(u36)
                        end
                    end
                end
            end)

            return stop
        end,
    }
end
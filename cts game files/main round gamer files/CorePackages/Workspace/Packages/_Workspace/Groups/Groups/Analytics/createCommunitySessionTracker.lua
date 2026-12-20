-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.createCommunitySessionTracker
-- Decompile time: 17.33 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local AppAttention = require(Parent.AppAttention)

require(Parent.Signals)

local EventNames = require(script.Parent.EventNames)
local u17 = {}

function u17.delay(a1, a2) -- Line: 57
    return task.delay(a1, a2)
end

function u17.cancel(a1) -- Line: 60
    task.cancel(a1)
end

local function defaultClock() -- Line: 65
    return DateTime.now().UnixTimestampMillis
end

local function defaultNewId() -- Line: 69
    return (game:GetService("HttpService")):GenerateGUID(false)
end

return function(a1)
    -- Line: 73
    -- upvalues: defaultClock (val), defaultNewId (val), u17 (val), EventNames (val), AppAttention (val)
    -- types: a1: table
    local fireEvent = a1.fireEvent
    local getIsActive = a1.getIsActive
    local inputActivity = a1.inputActivity
    local clock = a1.clock

    if not clock then
        clock = defaultClock
    end

    local newId = a1.newId

    if not newId then
        newId = defaultNewId
    end

    local scheduler = a1.scheduler

    if not scheduler then
        scheduler = u17
    end

    local onSessionChange = a1.onSessionChange

    return {
        start = function(a1)
            -- Line: 82
            -- upvalues: fireEvent (val), EventNames (upval), inputActivity (val), scheduler (val), newId (val)
            -- upvalues: onSessionChange (val), clock (val), getIsActive (val), AppAttention (upval)
            -- types: a1: table
            local scheduleHeartbeat
            local u1 = ""
            local u2 = 0
            local u3 = 0
            local u4 = false
            local u5 = nil

            local function withSession(a1_2) -- Line: 89; upvalues: a1 (val), u1 (ref); types: a1_2: table
                local v1 = {
                    pageRoute = a1.pageRoute,
                    groupId = a1.groupId,
                    locationTab = a1.locationTab,
                    sessionId = u1,
                }

                for i, j in a1_2 do
                    v1[i] = j
                end

                return v1
            end

            local function sendHeartbeat()
                -- Line: 102
                -- upvalues: u3 (ref), fireEvent (upval), EventNames (upval), inputActivity (upval), a1 (val), u1 (ref)
                u3 = u3 + 1
                local v1 = fireEvent
                local CommunityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
                local v2 = {
                    sequenceNumber = u3,
                    timeSinceLastAction = inputActivity.getTimeSinceLastAction(),
                }
                local v3 = {
                    pageRoute = a1.pageRoute,
                    groupId = a1.groupId,
                    locationTab = a1.locationTab,
                    sessionId = u1,
                }

                for i, j in v2 do
                    v3[i] = j
                end

                v1(CommunityActivityTimeSlice, v3)
            end

            function scheduleHeartbeat()
                -- Line: 113
                -- upvalues: u5 (ref), scheduler (upval), u3 (ref), fireEvent (upval), EventNames (upval)
                -- upvalues: inputActivity (upval), a1 (val), u1 (ref), scheduleHeartbeat (val)
                u5 = scheduler.delay(
                    5,
                    function()
                        -- Line: 114
                        -- upvalues: u5 (upval), u3 (upval), fireEvent (upval), EventNames (upval)
                        -- upvalues: inputActivity (upval), a1 (upval), u1 (upval), scheduleHeartbeat (upval)
                        u5 = nil
                        u3 = u3 + 1
                        local v1 = fireEvent
                        local CommunityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
                        local v2 = {
                            sequenceNumber = u3,
                            timeSinceLastAction = inputActivity.getTimeSinceLastAction(),
                        }
                        local v3 = {
                            pageRoute = a1.pageRoute,
                            groupId = a1.groupId,
                            locationTab = a1.locationTab,
                            sessionId = u1,
                        }

                        for i, j in v2 do
                            v3[i] = j
                        end

                        v1(CommunityActivityTimeSlice, v3)
                        scheduleHeartbeat()
                    end
                )
            end

            local function beginSession()
                -- Line: 121
                -- upvalues: u4 (ref), u1 (ref), newId (upval), onSessionChange (upval), u2 (ref), clock (upval)
                -- upvalues: u3 (ref), inputActivity (upval), fireEvent (upval), EventNames (upval), a1 (val), u5 (ref)
                -- upvalues: scheduler (upval), scheduleHeartbeat (val)
                u4 = true
                u1 = newId()

                if onSessionChange then
                    onSessionChange(u1)
                end

                u2 = clock()
                u3 = 0

                inputActivity.reset()

                local v1 = fireEvent
                local CommunitySessionStart = EventNames.CommunitySessionStart
                local v2 = {enterFrom = a1.enterFrom}
                local v3 = {
                    pageRoute = a1.pageRoute,
                    groupId = a1.groupId,
                    locationTab = a1.locationTab,
                    sessionId = u1,
                }

                for i, j in v2 do
                    v3[i] = j
                end

                v1(CommunitySessionStart, v3)

                u3 = u3 + 1
                v1 = fireEvent
                local CommunityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
                v2 = {
                    sequenceNumber = u3,
                    timeSinceLastAction = inputActivity.getTimeSinceLastAction(),
                }
                v3 = {
                    pageRoute = a1.pageRoute,
                    groupId = a1.groupId,
                    locationTab = a1.locationTab,
                    sessionId = u1,
                }

                for k, n in v2 do
                    v3[k] = n
                end

                v1(CommunityActivityTimeSlice, v3)

                u5 = scheduler.delay(
                    5,
                    function()
                        -- Line: 114
                        -- upvalues: u5 (upval), u3 (upval), fireEvent (upval), EventNames (upval)
                        -- upvalues: inputActivity (upval), a1 (upval), u1 (upval), scheduleHeartbeat (upval)
                        u5 = nil
                        u3 = u3 + 1
                        local v1 = fireEvent
                        local CommunityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
                        local v2 = {
                            sequenceNumber = u3,
                            timeSinceLastAction = inputActivity.getTimeSinceLastAction(),
                        }
                        local v3 = {
                            pageRoute = a1.pageRoute,
                            groupId = a1.groupId,
                            locationTab = a1.locationTab,
                            sessionId = u1,
                        }

                        for i, j in v2 do
                            v3[i] = j
                        end

                        v1(CommunityActivityTimeSlice, v3)
                        scheduleHeartbeat()
                    end
                )
            end

            local function endSession()
                -- Line: 135
                -- upvalues: u4 (ref), u5 (ref), scheduler (upval), fireEvent (upval), EventNames (upval), clock (upval)
                -- upvalues: u2 (ref), a1 (val), u1 (ref)
                u4 = false

                if u5 ~= nil then
                    scheduler.cancel(u5)

                    u5 = nil
                end

                local v1 = fireEvent
                local CommunitySessionEnd = EventNames.CommunitySessionEnd
                local v2 = {sessionDuration = math.max(0, (clock()) - u2)}
                local v3 = {
                    pageRoute = a1.pageRoute,
                    groupId = a1.groupId,
                    locationTab = a1.locationTab,
                    sessionId = u1,
                }

                for i, j in v2 do
                    v3[i] = j
                end

                v1(CommunitySessionEnd, v3)
            end

            if getIsActive(false) then
                beginSession()
            end

            local observeAway = AppAttention.observeAway
            local v1 = {
                onLeave = function() -- Line: 152; upvalues: u4 (ref), endSession (val)
                    if u4 then
                        endSession()
                    end
                end,
                onReturn = function() -- Line: 157; upvalues: u4 (ref), beginSession (val)
                    if not u4 then
                        beginSession()
                    end
                end,
            }
            local u27 = observeAway(
                function(a1) -- Line: 144; upvalues: getIsActive (upval)
                    return not getIsActive(a1)
                end,
                v1
            )

            return function() -- Line: 164; upvalues: u27 (val), u4 (ref), endSession (val)
                u27()

                if u4 then
                    endSession()
                end
            end
        end,
    }
end
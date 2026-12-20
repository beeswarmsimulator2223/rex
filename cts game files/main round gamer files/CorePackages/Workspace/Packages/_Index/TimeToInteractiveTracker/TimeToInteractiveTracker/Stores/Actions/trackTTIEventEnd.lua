-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.trackTTIEventEnd
-- Decompile time: 12.50 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local u13 = (require(TimeToInteractiveTracker.Logger)):new(script.Name)

require(script.Parent.Parent.types)

local now = require(script.Parent.Parent.Parent.Utils.now)
local sendTTIStat = require(TimeToInteractiveTracker.Utils.sendTTIStat)
local sendTTIStatAtFirstFrame = require(TimeToInteractiveTracker.Utils.sendTTIStatAtFirstFrame)
local buildTTIStatArgs = require(TimeToInteractiveTracker.Utils.buildTTIStatArgs)
local Util = require(TimeToInteractiveTracker.Utils.Util)
local FFlagLuaAppNavTTIMeasurementV2 = require(Parent.SharedFlags).FFlagLuaAppNavTTIMeasurementV2
local FFlagTTIEventStreamPlaySessionContext = (require(Parent.SharedFlags)).FFlagTTIEventStreamPlaySessionContext

return function(a1, a2)
    -- Line: 22
    -- upvalues: FFlagLuaAppNavTTIMeasurementV2 (val), u13 (val), now (val), FFlagTTIEventStreamPlaySessionContext (val)
    -- upvalues: Util (val), sendTTIStatAtFirstFrame (val), sendTTIStat (val), buildTTIStatArgs (val)
    -- types: a2: table?
    local function endEvent(a1_2, a2_2, a3)
        -- Line: 23
        -- upvalues: a1 (val), FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (val), u13 (upval), now (upval)
        -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), Util (upval), sendTTIStatAtFirstFrame (upval)
        -- upvalues: sendTTIStat (upval), buildTTIStatArgs (upval)
        -- types: a1_2: string, a3: boolean
        local u3 = nil
        local u4 = nil
        local u5 = false
        local cleanupAfterSend = if not a2_2 then
            true
        else
            if a2_2.cleanupAfterSend == nil then true else a2_2.cleanupAfterSend
        local samplingRateOverride = if not a2_2 then nil else a2_2.samplingRateOverride

        a1(function(a1)
            -- Line: 32
            -- upvalues: a1_2 (val), FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (upval), u13 (upval), now (upval)
            -- upvalues: u5 (ref), u3 (ref), u4 (ref), samplingRateOverride (val)
            -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), a2_2 (val), cleanupAfterSend (val), Util (upval)
            local v1
            local v2 = a1[a1_2]

            if v2 == nil then
                if FFlagLuaAppNavTTIMeasurementV2 and a2 and a2[a1_2] then
                    return a1
                end

                u13:warning((("called before trackStart for eventName=%*"):format(a1_2)))

                return a1
            end

            if v2.startTime == nil then
                u13:warning((("called before trackStart for eventName=%*"):format(a1_2)))
                return a1
            end

            local v3 = now()
            local v4 = (v3 - v2.startTime) * 1000
            u5 = v2.sent ~= true

            if u5 then
                u3 = v3
                v1 = {
                    statName = a1_2,
                    startTime = v2.startTime,
                    metaData = v2.metadata,
                    milestones = v2.milestones,
                    samplingRateOverride = samplingRateOverride,
                }
                v1.playSessionId = if not FFlagTTIEventStreamPlaySessionContext then
                    nil
                else
                    if not a2_2 then nil else a2_2.playSessionId
                v1.universeId = if not FFlagTTIEventStreamPlaySessionContext then
                    nil
                else
                    if not a2_2 then nil else a2_2.universeId
                u4 = v1
            end

            v1 = table.clone(a1)

            if u5 and cleanupAfterSend then
                v1[a1_2] = nil
                return v1
            end

            v1[a1_2] = {
                sent = true,
                startTime = v2.startTime,
                endTime = v3,
                deltaMs = v4,
                metadata = table.clone(v2.metadata),
                milestones = if not v2.milestones then nil else Util.deepCloneMilestones(v2.milestones),
            }

            return v1
        end)

        if u4 ~= nil and u3 ~= nil then
            if a3 then
                sendTTIStatAtFirstFrame(u4, if not cleanupAfterSend then a1 else nil)
                return
            end

            sendTTIStat(buildTTIStatArgs(u4, u3))
        end
    end

    return function(a1_2, a2_2)
        -- Line: 100
        -- upvalues: a1 (val), FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (val), u13 (upval), now (upval)
        -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), Util (upval), sendTTIStat (upval)
        -- upvalues: buildTTIStatArgs (upval)
        -- types: a1_2: string
        local u2 = nil
        local u3 = nil
        local u4 = false
        local cleanupAfterSend = if not a2_2 then
            true
        else
            if a2_2.cleanupAfterSend == nil then true else a2_2.cleanupAfterSend
        local samplingRateOverride = if not a2_2 then nil else a2_2.samplingRateOverride

        a1(function(a1)
            -- Line: 32
            -- upvalues: a1_2 (val), FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (upval), u13 (upval), now (upval)
            -- upvalues: u4 (ref), u2 (ref), u3 (ref), samplingRateOverride (val)
            -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), a2_2 (val), cleanupAfterSend (val), Util (upval)
            local v1
            local v2 = a1[a1_2]

            if v2 == nil then
                if FFlagLuaAppNavTTIMeasurementV2 and a2 and a2[a1_2] then
                    return a1
                end

                u13:warning((("called before trackStart for eventName=%*"):format(a1_2)))

                return a1
            end

            if v2.startTime == nil then
                u13:warning((("called before trackStart for eventName=%*"):format(a1_2)))
                return a1
            end

            local v3 = now()
            local v4 = (v3 - v2.startTime) * 1000
            u4 = v2.sent ~= true

            if u4 then
                u2 = v3
                v1 = {
                    statName = a1_2,
                    startTime = v2.startTime,
                    metaData = v2.metadata,
                    milestones = v2.milestones,
                    samplingRateOverride = samplingRateOverride,
                }
                v1.playSessionId = if not FFlagTTIEventStreamPlaySessionContext then
                    nil
                else
                    if not a2_2 then nil else a2_2.playSessionId
                v1.universeId = if not FFlagTTIEventStreamPlaySessionContext then
                    nil
                else
                    if not a2_2 then nil else a2_2.universeId
                u3 = v1
            end

            v1 = table.clone(a1)

            if u4 and cleanupAfterSend then
                v1[a1_2] = nil
                return v1
            end

            v1[a1_2] = {
                sent = true,
                startTime = v2.startTime,
                endTime = v3,
                deltaMs = v4,
                metadata = table.clone(v2.metadata),
                milestones = if not v2.milestones then nil else Util.deepCloneMilestones(v2.milestones),
            }

            return v1
        end)

        if u3 ~= nil and u2 ~= nil then
            sendTTIStat(buildTTIStatArgs(u3, u2))
        end
    end,
        function(a1_2, a2_2)
            -- Line: 104
            -- upvalues: a1 (val), FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (val), u13 (upval), now (upval)
            -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), Util (upval), sendTTIStatAtFirstFrame (upval)
            -- types: a1_2: string
            local u2 = nil
            local u3 = nil
            local u4 = false
            local cleanupAfterSend = if not a2_2 then
                true
            else
                if a2_2.cleanupAfterSend == nil then true else a2_2.cleanupAfterSend
            local samplingRateOverride = if not a2_2 then nil else a2_2.samplingRateOverride

            a1(function(a1)
                -- Line: 32
                -- upvalues: a1_2 (val), FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (upval), u13 (upval), now (upval)
                -- upvalues: u4 (ref), u2 (ref), u3 (ref), samplingRateOverride (val)
                -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), a2_2 (val), cleanupAfterSend (val)
                -- upvalues: Util (upval)
                local v1
                local v2 = a1[a1_2]

                if v2 == nil then
                    if FFlagLuaAppNavTTIMeasurementV2 and a2 and a2[a1_2] then
                        return a1
                    end

                    u13:warning((("called before trackStart for eventName=%*"):format(a1_2)))

                    return a1
                end

                if v2.startTime == nil then
                    u13:warning((("called before trackStart for eventName=%*"):format(a1_2)))
                    return a1
                end

                local v3 = now()
                local v4 = (v3 - v2.startTime) * 1000
                u4 = v2.sent ~= true

                if u4 then
                    u2 = v3
                    v1 = {
                        statName = a1_2,
                        startTime = v2.startTime,
                        metaData = v2.metadata,
                        milestones = v2.milestones,
                        samplingRateOverride = samplingRateOverride,
                    }
                    v1.playSessionId = if not FFlagTTIEventStreamPlaySessionContext then
                        nil
                    else
                        if not a2_2 then nil else a2_2.playSessionId
                    v1.universeId = if not FFlagTTIEventStreamPlaySessionContext then
                        nil
                    else
                        if not a2_2 then nil else a2_2.universeId
                    u3 = v1
                end

                v1 = table.clone(a1)

                if u4 and cleanupAfterSend then
                    v1[a1_2] = nil
                    return v1
                end

                v1[a1_2] = {
                    sent = true,
                    startTime = v2.startTime,
                    endTime = v3,
                    deltaMs = v4,
                    metadata = table.clone(v2.metadata),
                    milestones = if not v2.milestones then nil else Util.deepCloneMilestones(v2.milestones),
                }

                return v1
            end)

            if u3 ~= nil and u2 ~= nil then
                sendTTIStatAtFirstFrame(u3, if not cleanupAfterSend then a1 else nil)
            end
        end
end
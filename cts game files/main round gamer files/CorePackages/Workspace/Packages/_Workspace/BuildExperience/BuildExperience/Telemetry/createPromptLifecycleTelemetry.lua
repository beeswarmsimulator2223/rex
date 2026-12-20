-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.createPromptLifecycleTelemetry
-- Decompile time: 10.13 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperiencePromptIsInExperienceTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local FFlagBuildChatPromptAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
local attachmentTelemetry = require(BuildExperience.Telemetry.attachmentTelemetry)

require(BuildExperience.Telemetry.getAttachmentEventParameters)

local getPromptStartParameters = require(BuildExperience.Telemetry.getPromptStartParameters)
local chatConstants = require(BuildExperience.Chat.chatConstants)
local reportPromptFirstResponseLatency = require(BuildExperience.Telemetry.reportPromptFirstResponseLatency)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1, a2)
    -- Line: 34
    -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (val), sendBuildExperienceEvent (val)
    -- upvalues: chatConstants (val), FFlagBuildChatPromptAttachmentTelemetry (val), getPromptStartParameters (val)
    -- upvalues: attachmentTelemetry (val), reportPromptFirstResponseLatency (val)
    -- types: a1: function
    local scheduleStallCheck
    local u2 = nil
    local u3 = nil
    local u4 = nil
    local u5 = false
    local u6 = false
    local u7 = false
    local u8 = nil

    local function cancelStallTimer() -- Line: 47; upvalues: u8 (ref)
        if u8 ~= nil then
            task.cancel(u8)

            u8 = nil
        end
    end

    local function getMsSince(a1) -- Line: 54; types: a1: number?
        if a1 == nil then
            return 0
        end

        return (math.max(0, (math.round(((os.clock()) - a1) * 1000))))
    end

    local function getLifecycleParameters() -- Line: 62; upvalues: u2 (ref), u4 (ref), u5 (ref)
        local v1 = {}
        local v2 = u2
        v1.elapsedMs = tostring(if v2 ~= nil then math.max(0, (math.round(((os.clock()) - v2) * 1000))) else 0)
        v1.receivedResponse = tostring(u4 ~= nil)
        v1.stalled = tostring(u5)

        if u4 ~= nil then
            v1.firstResponseMs = tostring(u4)
        end

        return v1
    end

    local function reportStall(a1_2)
        -- Line: 76
        -- upvalues: u5 (ref), getLifecycleParameters (val), u4 (ref), u3 (ref)
        -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval), sendBuildExperienceEvent (upval)
        -- upvalues: a1 (val)
        -- types: a1_2: number
        u5 = true
        local v1 = getLifecycleParameters()
        v1.stage = if u4 == nil then "first_response" else "mid_turn"
        local v2 = u3
        v1.idleMs = tostring(if v2 ~= nil then math.max(0, (math.round(((os.clock()) - v2) * 1000))) else 0)
        v1.thresholdSeconds = tostring(a1_2)

        if FFlagBuildExperiencePromptIsInExperienceTelemetry then
            v1.isInExperience = if game.GameId ~= 0 then "true" else "false"
        end

        sendBuildExperienceEvent("SEND_PROMPT_STALLED", a1(), v1)
    end

    function scheduleStallCheck(a1)
        -- Line: 94
        -- upvalues: u8 (ref), u7 (ref), u6 (ref), u3 (ref), chatConstants (upval), scheduleStallCheck (val)
        -- upvalues: reportStall (val)
        -- types: a1: number
        u8 = task.delay(
            a1,
            function()
                -- Line: 95
                -- upvalues: u8 (upval), u7 (upval), u6 (upval), u3 (upval), chatConstants (upval)
                -- upvalues: scheduleStallCheck (upval), reportStall (upval)
                u8 = nil

                if not u7 and not u6 and u3 ~= nil then
                    local PROMPT_STALL_SECONDS = chatConstants.PROMPT_STALL_SECONDS
                    local v1 = PROMPT_STALL_SECONDS - (os.clock() - u3)

                    if v1 > 0 then
                        scheduleStallCheck(v1)
                        return
                    end

                    reportStall(PROMPT_STALL_SECONDS)
                end
            end
        )
    end

    return {
        start = function()
            -- Line: 118
            -- upvalues: u2 (ref), u7 (ref), u3 (ref), FFlagBuildChatPromptAttachmentTelemetry (upval), a1 (val)
            -- upvalues: a2 (val), sendBuildExperienceEvent (upval), getPromptStartParameters (upval)
            -- upvalues: attachmentTelemetry (upval), FFlagBuildExperiencePromptIsInExperienceTelemetry (upval)
            -- upvalues: chatConstants (upval), u8 (ref), u6 (ref), scheduleStallCheck (val), reportStall (val)
            if u2 == nil and not u7 then
                u2 = os.clock()
                u3 = u2

                if not FFlagBuildChatPromptAttachmentTelemetry then
                    sendBuildExperienceEvent(
                        "SEND_PROMPT_START",
                        a1(),
                        if not FFlagBuildExperiencePromptIsInExperienceTelemetry then
                            nil
                        else
                            {isInExperience = if game.GameId ~= 0 then "true" else "false"}
                    )
                else
                    local v1 = a1()
                    local v2 = a2 or {}

                    sendBuildExperienceEvent("SEND_PROMPT_START", v1, getPromptStartParameters(v2, true))
                    attachmentTelemetry.get().logSent(v1, v2)
                end

                u8 = task.delay(
                    chatConstants.PROMPT_STALL_SECONDS,
                    function()
                        -- Line: 95
                        -- upvalues: u8 (upval), u7 (upval), u6 (upval), u3 (upval), chatConstants (upval)
                        -- upvalues: scheduleStallCheck (upval), reportStall (upval)
                        u8 = nil

                        if not u7 and not u6 and u3 ~= nil then
                            local PROMPT_STALL_SECONDS = chatConstants.PROMPT_STALL_SECONDS
                            local v1 = PROMPT_STALL_SECONDS - (os.clock() - u3)

                            if v1 > 0 then
                                scheduleStallCheck(v1)
                                return
                            end

                            reportStall(PROMPT_STALL_SECONDS)
                        end
                    end
                )
            end
        end,
        markActivity = function(a1)
            -- Line: 143
            -- upvalues: u2 (ref), u7 (ref), u3 (ref), u6 (ref), u4 (ref), reportPromptFirstResponseLatency (upval)
            -- upvalues: u5 (ref), u8 (ref), chatConstants (upval), scheduleStallCheck (val), reportStall (val)
            -- types: a1: table
            if u2 ~= nil and not u7 then
                u3 = os.clock()
                u6 = a1.isWaitingOnUser

                if a1.hasResponse and u4 == nil then
                    local v1
                    local v2 = u2
                    u4 = if v2 ~= nil then
                        math.max(0, (math.round(((os.clock()) - v2) * 1000)))
                    else
                        0

                    reportPromptFirstResponseLatency(v1, u5)
                end

                if not u6 then
                    if u8 == nil then
                        u8 = task.delay(
                            chatConstants.PROMPT_STALL_SECONDS,
                            function()
                                -- Line: 95
                                -- upvalues: u8 (upval), u7 (upval), u6 (upval), u3 (upval), chatConstants (upval)
                                -- upvalues: scheduleStallCheck (upval), reportStall (upval)
                                u8 = nil

                                if not u7 and not u6 and u3 ~= nil then
                                    local PROMPT_STALL_SECONDS = chatConstants.PROMPT_STALL_SECONDS
                                    local v1 = PROMPT_STALL_SECONDS - (os.clock() - u3)

                                    if v1 > 0 then
                                        scheduleStallCheck(v1)
                                        return
                                    end

                                    reportStall(PROMPT_STALL_SECONDS)
                                end
                            end
                        )
                    end

                    return
                end

                if u8 == nil then
                    return
                end

                task.cancel(u8)

                u8 = nil
            end
        end,
        reportUserStop = function()
            -- Line: 165
            -- upvalues: u2 (ref), u7 (ref), getLifecycleParameters (val)
            -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval), sendBuildExperienceEvent (upval)
            -- upvalues: a1 (val), u8 (ref)
            if u2 ~= nil and not u7 then
                local v1 = getLifecycleParameters()

                if FFlagBuildExperiencePromptIsInExperienceTelemetry then
                    v1.isInExperience = if game.GameId ~= 0 then "true" else "false"
                end

                sendBuildExperienceEvent("SEND_PROMPT_STOPPED", a1(), v1)

                u7 = true

                if u8 ~= nil then
                    task.cancel(u8)

                    u8 = nil
                end
            end
        end,
        finish = function() -- Line: 113; upvalues: u7 (ref), u8 (ref)
            u7 = true

            if u8 ~= nil then
                task.cancel(u8)

                u8 = nil
            end
        end,
        getLifecycleParameters = getLifecycleParameters,
    }
end
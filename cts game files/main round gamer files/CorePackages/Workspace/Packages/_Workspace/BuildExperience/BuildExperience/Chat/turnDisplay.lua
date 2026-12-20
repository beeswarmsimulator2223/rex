-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.turnDisplay
-- Decompile time: 7.98 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local StudioAskUserTool = CreatorAgentChat.StudioAskUserTool
local StudioProposePlanTool = CreatorAgentChat.StudioProposePlanTool

local function parseEmittedTimeMillis(a1) -- Line: 20; types: a1: string?
    if typeof(a1) == "string" and a1 ~= "" then
        local v1 = DateTime.fromIsoDate(a1)

        if v1 ~= nil then
            return v1.UnixTimestampMillis
        end

        return nil
    end

    return nil
end

local function toolCallIsLocalPrompt(a1) -- Line: 28; upvalues: StudioProposePlanTool (val), StudioAskUserTool (val)
    local v1 = true

    if StudioProposePlanTool.extractPlanFromToolCall(a1) == nil then
        v1 = StudioAskUserTool.extractQuestionsFromToolCall(a1) ~= nil
    end

    return v1
end

local function isActiveToolActivity(a1) -- Line: 69
    if a1.kind ~= "tool_call" then
        return false
    end

    local v1 = true

    if a1.status ~= "pending" then
        v1 = true

        if a1.status ~= "in_progress" then
            v1 = a1.status == nil
        end
    end

    return v1
end

return {
    ASSISTANT_STOPPED_TEXT = LocalizationStrings.CHAT_ASSISTANT_STOPPED,
    countToolCalls = function(a1) -- Line: 76; types: a1: table
        local v1 = 0

        for i, j in a1 do
            if j.kind == "tool_call" then
                v1 = v1 + 1
            end
        end

        return v1
    end,
    getAskUserActivityLabel = function(a1, a2) -- Line: 107; upvalues: LocalizationStrings (val); types: a1: number, a2: number?
        if a2 == 0 then
            return LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER
        end

        if a1 == 1 then
            return LocalizationStrings.CHAT_QUESTION_SINGLE
        end

        return LocalizationStrings.CHAT_QUESTION_MULTIPLE
    end,
    getLocalToolWaitSeconds = function(a1) -- Line: 36; upvalues: StudioProposePlanTool (val), StudioAskUserTool (val)
        local UnixTimestampMillis, UnixTimestampMillis_2, emittedTime, emittedTime_2, v1, v2, v3, v4, v5, v6
        local eventMetaBySequenceId = a1.eventMetaBySequenceId

        if eventMetaBySequenceId == nil then
            return 0
        end

        local v7 = 0
        local v8 = nil
        local v9 = nil

        for i, j in a1.activitySlots, v8, v9 do
            if j.kind == "tool_call" then
                v5 = a1.toolCalls[j.toolCallId]

                if v5 ~= nil then
                    v6 = true

                    if StudioProposePlanTool.extractPlanFromToolCall(v5) == nil then
                        v6 = StudioAskUserTool.extractQuestionsFromToolCall(v5) ~= nil
                    end

                    if v6 then
                        v6 = i - 1
                        v1 = eventMetaBySequenceId[v6]
                        v2 = eventMetaBySequenceId[v6 + 1]
                        emittedTime = if not v1 then nil else v1.emittedTime

                        if typeof(emittedTime) ~= "string" then
                            UnixTimestampMillis = nil
                        elseif emittedTime ~= "" then
                            v3 = DateTime.fromIsoDate(emittedTime)
                            UnixTimestampMillis = if v3 == nil then nil else v3.UnixTimestampMillis
                        else
                            UnixTimestampMillis = nil
                        end

                        emittedTime_2 = if not v2 then nil else v2.emittedTime

                        if typeof(emittedTime_2) ~= "string" then
                            UnixTimestampMillis_2 = nil
                        elseif emittedTime_2 ~= "" then
                            v4 = DateTime.fromIsoDate(emittedTime_2)
                            UnixTimestampMillis_2 = if v4 == nil then nil else v4.UnixTimestampMillis
                        else
                            UnixTimestampMillis_2 = nil
                        end

                        if UnixTimestampMillis ~= nil
                            and UnixTimestampMillis_2 ~= nil
                            and UnixTimestampMillis < UnixTimestampMillis_2 then
                            v7 = v7 + (UnixTimestampMillis_2 - UnixTimestampMillis)
                        end
                    end
                end
            end
        end

        return v7 / 1000
    end,
    getSummaryToolActivity = function(a1, a2) -- Line: 86; types: a1: table, a2: string
        local v1, v2

        if a2 ~= "active" then
            local v3 = 0

            for i, j in a1 do
                if j.kind == "tool_call" then
                    v3 = v3 + 1
                end
            end

            if v3 == 1 then
                for k, n in a1 do
                    if n.kind == "tool_call" then
                        return n
                    end
                end
            end

            return nil
        end

        for m = #a1, 1, -1 do
            v1 = a1[m]

            if v1.kind == "tool_call" then
                v2 = true

                if v1.status ~= "pending" then
                    v2 = true

                    if v1.status ~= "in_progress" then
                        v2 = v1.status == nil
                    end
                end
            else
                v2 = false
            end

            if v2 then
                return v1
            end
        end

        return nil
    end,
}
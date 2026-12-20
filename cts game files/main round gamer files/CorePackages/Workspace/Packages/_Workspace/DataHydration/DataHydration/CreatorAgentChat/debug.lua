-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.debug
-- Decompile time: 8.19 ms

local HttpService = game:GetService("HttpService")
local u10 = game:DefineFastFlag("DebugMyStatsExperienceStats", false)
local u11 = nil
local u12 = nil
local u13 = nil

local function roundSec(a1) -- Line: 17; types: a1: number
    return math.floor(a1 * 1000 + 0.5) / 1000
end

local function timelineFields() -- Line: 32; upvalues: u11 (ref), u12 (ref), u13 (ref)
    local v1 = os.clock()
    local v2 = {tSec = math.floor((v1 - (u11 or v1)) * 1000 + 0.5) / 1000}

    if u12 ~= nil then
        v2.timeline = u12
    end

    if u13 ~= nil then
        v2.dtSec = math.floor((v1 - u13) * 1000 + 0.5) / 1000
    end

    u13 = v1

    return v2
end

local function mergeTimeline(a1) -- Line: 48; upvalues: timelineFields (val)
    local v1 = timelineFields()

    if a1 == nil then
        return v1
    end

    if typeof(a1) ~= "table" then
        return {detail = a1, tSec = v1.tSec, dtSec = v1.dtSec, timeline = v1.timeline}
    end

    local v2 = table.clone(a1)

    for i, j in v1 do
        v2[i] = j
    end

    return v2
end

local function encode(a1) -- Line: 68; upvalues: HttpService (val)
    local success, err = pcall(HttpService.JSONEncode, HttpService, a1)

    if success and typeof(err) == "string" then
        return err
    end

    return (tostring(a1))
end

local function previewString(a1, a2) -- Line: 76; types: a2: number?
    if typeof(a1) ~= "string" then
        return nil
    end

    local v1 = a2 or 120

    if #a1 <= v1 then
        return a1
    end

    return (string.sub(a1, 1, v1)) .. "..."
end

local function formatRequestState(a1) -- Line: 153
    if typeof(a1) ~= "table" then
        return {raw = tostring(a1)}
    end

    return {
        status = a1.status,
        error = a1.error,
        errorCode = a1.errorCode,
        result = a1.result,
    }
end

return {
    LOG_PREFIX = "[MyStats]",
    isEnabled = function() -- Line: 21; upvalues: u10 (val)
        return u10
    end,
    log = function(a1, a2, a3)
        -- Line: 87
        -- upvalues: u10 (val), mergeTimeline (val), HttpService (val)
        -- types: a1: string, a2: string
        if not u10 then
            return
        end

        local v1 = mergeTimeline(a3)
        local success, err = pcall(HttpService.JSONEncode, HttpService, v1)
        local v2 = (" | %*"):format(if not success then tostring(v1) else if typeof(err) ~= "string" then tostring(v1) else err)

        if a1 == "warn" then
            warn((("[MyStats] %*%*"):format(a2, v2)))
            return
        end

        print((("[MyStats] %*%*"):format(a2, v2)))
    end,
    resetTimeline = function(a1) -- Line: 26; upvalues: u11 (ref), u12 (ref), u13 (ref); types: a1: string?
        u11 = os.clock()
        u12 = a1
        u13 = nil
    end,
    timelineFields = timelineFields,
    formatStudioAskUserQuestions = function(a1) -- Line: 99
        local options, question, title

        if typeof(a1) ~= "table" then
            return {raw = tostring(a1)}
        end

        local v1 = 0
        local v2 = 0
        local v3 = nil
        local v4 = nil
        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            if typeof(j) == "table" then
                v1 = v1 + 1

                if v3 == nil then
                    question = j.question
                    v3 = if typeof(question) ~= "string" then
                        nil
                    else
                        if not (#question <= 120) then
                            (string.sub(question, 1, 120)) .. "..."
                        else
                            question
                end

                options = j.options

                if typeof(options) == "table" then
                    for k, n in options do
                        v2 = v2 + 1

                        if v4 == nil and typeof(n) == "table" then
                            title = n.title
                            v4 = if typeof(title) ~= "string" then
                                nil
                            else
                                if not (#title <= 120) then
                                    (string.sub(title, 1, 120)) .. "..."
                                else
                                    title
                        end
                    end
                end
            end
        end

        return {questionCount = v1, totalOptionCount = v2, firstQuestion = v3, firstOption = v4}
    end,
    formatToolResultPayload = function(a1) -- Line: 136
        if typeof(a1) ~= "table" then
            return {raw = tostring(a1)}
        end

        local content = a1.content
        local text = if typeof(content) ~= "table" then nil else content.text

        return {
            sessionId = a1.sessionId,
            turnId = a1.turnId,
            referenceId = a1.referenceId,
            isError = a1.isError,
            textLength = if typeof(text) ~= "string" then nil else #text,
            textPreview = if typeof(text) ~= "string" then
                nil
            else
                if not (#text <= 160) then (string.sub(text, 1, 160)) .. "..." else text,
        }
    end,
    formatRequestState = formatRequestState,
    formatTurnState = function(a1) -- Line: 165
        if typeof(a1) ~= "table" then
            return {raw = tostring(a1)}
        end

        return {
            status = a1.status,
            isDone = a1.isDone,
            error = a1.error,
            errorCode = a1.errorCode,
            stopReason = a1.stopReason,
            assistantTextLength = if typeof(a1.assistantText) ~= "string" then nil else #a1.assistantText,
            toolCallCount = a1.toolCallCount,
            sessionId = a1.sessionId,
        }
    end,
    rpcFailureMessage = function(a1, a2) -- Line: 181; upvalues: formatRequestState (val); types: a1: string
        local v1 = formatRequestState(a2)
        local status = v1.status

        if status ~= "failed" then
            if status == "pending" then
                return (("%* timed out (still pending)"):format(a1))
            end

            return (("%* ended with unexpected state (status=%*)"):format(a1, (tostring(status))))
        end

        local errorCode = v1.errorCode
        local v2 = v1.error or "unknown error"

        if errorCode ~= nil then
            return (("%* failed (%*): %*"):format(a1, errorCode, v2))
        end

        return (("%* failed: %*"):format(a1, v2))
    end,
}
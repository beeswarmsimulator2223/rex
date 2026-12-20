-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioProposePlanTool
-- Decompile time: 13.56 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local u10 = {present_plan = true, propose_plan = true}

local function valueLooksLikeToolName(a1) -- Line: 33; upvalues: u10 (val)
    local v1 = false

    if typeof(a1) == "string" then
        v1 = u10[string.lower(a1)] == true
    end

    return v1
end

local function getRawInputContent(a1) -- Line: 37
    if typeof(a1) == "string" then
        return a1, nil, nil
    end

    if typeof(a1) ~= "table" then
        return nil, nil, nil
    end

    local content = a1.content

    if typeof(content) == "string" and content ~= "" then
        local title_2 = if typeof(a1.title) ~= "string" then
            nil
        else
            if a1.title == "" then nil else a1.title

        if typeof(a1.summary) == "string" and a1.summary ~= "" then
            return content, title_2, a1.summary
        end

        return content, title_2, nil
    end

    return nil, nil, nil
end

local function extractPlanFromToolCall(a1) -- Line: 70; upvalues: u10 (val), getRawInputContent (val)
    local v1, v2
    local kind = a1.kind
    local v3 = false

    if typeof(kind) == "string" then
        v3 = u10[string.lower(kind)] == true
    end

    if v3 then
        v1 = true
    else
        local title = a1.title
        v3 = false

        if typeof(title) == "string" then
            v3 = u10[string.lower(title)] == true
        end

        if not v3 then
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                v1 = false
            else
                local name = rawInput.name
                v1 = false

                if typeof(name) == "string" then
                    v1 = u10[string.lower(name)] == true
                end

                if not v1 then
                    local toolName = rawInput.toolName
                    v1 = false

                    if typeof(toolName) == "string" then
                        v1 = u10[string.lower(toolName)] == true
                    end
                end
            end
        else
            v1 = true
        end
    end

    if not v1 then
        return nil
    end

    v1, v3, v2 = getRawInputContent(a1.rawInput)

    if v1 == nil then
        return nil
    end

    return {
        title = v3 or "Proposed Plan",
        isDefaultTitle = if v3 ~= nil then nil else true,
        textContent = v1,
        summary = v2,
    }
end

local function decodePersistedToolResultText(a1) -- Line: 92; upvalues: HttpService (val); types: a1: string
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success and typeof(err) == "table" then
        if typeof(err.text) == "string" then
            return err.text
        end

        return nil
    end

    return nil
end

local function getPersistedToolResultText(a1) -- Line: 102; upvalues: HttpService (val)
    local content_2, err, success, text_4

    if a1.content == nil then
        return nil
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1.content, v2, v3 do
        if j.type == "content" and j.content ~= nil then
            content_2 = j.content

            if content_2.type == "text" and typeof(content_2.text) == "string" then
                success, err = pcall(HttpService.JSONDecode, HttpService, content_2.text)
                text_4 = if not success then
                    nil
                else
                    if typeof(err) == "table" then
                        if typeof(err.text) ~= "string" then nil else err.text
                    else
                        nil

                if text_4 ~= nil and text_4 ~= "" then
                    table.insert(v1, text_4)
                end
            end
        end
    end

    if #v1 > 0 then
        return (table.concat(v1))
    end

    return nil
end

local function getToolCallOrder(a1, a2) -- Line: 155; types: a2: string
    if a1.activityItems ~= nil then
        for i, j in a1.activityItems do
            if j.kind == "tool_call" and j.toolCallId == a2 then
                return i
            end
        end
    end

    local v1 = {}

    for k in a1.toolCalls do
        table.insert(v1, k)
    end

    table.sort(v1)

    for n, m in v1 do
        if m == a2 then
            return n
        end
    end

    return 0
end

local function decodePlanResult(a1) -- Line: 178; upvalues: HttpService (val); types: a1: string
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success and typeof(err) == "table" then
        if typeof(err.accepted) ~= "boolean" then
            return nil
        end

        if err.feedbackText ~= nil and typeof(err.feedbackText) ~= "string" then
            return nil
        end

        return err
    end

    return nil
end

return {
    TOOL_NAME = "present_plan",
    DEFAULT_PLAN_TITLE = "Proposed Plan",
    LOCAL_TOOL_DEFINITION = {
        name = "present_plan",
        inputSchema = {
            type = "object",
            required = {"content"},
            properties = {content = {type = "string"}, summary = {type = "string"}, title = {type = "string"}},
        },
    },
    toolCallLooksLikeProposePlan = function(a1) -- Line: 57; upvalues: u10 (val)
        local kind = a1.kind
        local v1 = false

        if typeof(kind) == "string" then
            v1 = u10[string.lower(kind)] == true
        end

        if not v1 then
            local title = a1.title
            v1 = false

            if typeof(title) == "string" then
                v1 = u10[string.lower(title)] == true
            end

            if not v1 then
                local rawInput = a1.rawInput

                if typeof(rawInput) ~= "table" then
                    return false
                end

                local name = rawInput.name
                local v2 = false

                if typeof(name) == "string" then
                    v2 = u10[string.lower(name)] == true
                end

                if not v2 then
                    local toolName = rawInput.toolName
                    v2 = false

                    if typeof(toolName) == "string" then
                        v2 = u10[string.lower(toolName)] == true
                    end
                end

                return v2
            end
        end

        return true
    end,
    extractPlanFromToolCall = extractPlanFromToolCall,
    findPlanInTurnState = function(a1, a2)
        -- Line: 125
        -- upvalues: getPersistedToolResultText (val), extractPlanFromToolCall (val)
        -- types: a2: table?
        local v1, v2
        local v3 = {}

        for i in a1.toolCalls do
            table.insert(v3, i)
        end

        table.sort(v3)

        local v4 = nil
        local v5 = nil
        local v6, v7 = a2, a1

        for j, k in v3, v4, v5 do
            if v6 and v6[k] then
                continue
            end

            v1 = v7.toolCalls[k]

            if v1.status ~= "completed"
                and v1.status ~= "failed"
                and v1.status ~= "cancelled"
                and getPersistedToolResultText(v1) == nil then
                v2 = extractPlanFromToolCall(v1)

                if v2 ~= nil then
                    return v2, k, v1.rawInput, v1.turnId, v1.referenceId
                end
            end
        end

        return nil, nil, nil, nil, nil
    end,
    getCompletedPlansFromTurnState = function(a1)
        -- Line: 194
        -- upvalues: extractPlanFromToolCall (val), getPersistedToolResultText (val), HttpService (val)
        -- upvalues: getToolCallOrder (val)
        local err, success, v1, v2, v3, v4
        local v5 = {}
        local v6 = {}

        for i in a1.toolCalls do
            table.insert(v6, i)
        end

        table.sort(v6)

        local v7 = nil
        local v8 = nil
        local v9 = a1

        for j, k in v6, v7, v8 do
            v3 = v9.toolCalls[k]
            v4 = extractPlanFromToolCall(v3)
            v1 = getPersistedToolResultText(v3)

            if v1 == nil then
                v2 = nil
            else
                success, err = pcall(HttpService.JSONDecode, HttpService, v1)
                v2 = if not success
                    or typeof(err) ~= "table" or typeof(err.accepted) ~= "boolean" then
                    nil
                else
                    if err.feedbackText == nil then
                        err
                    else
                        if typeof(err.feedbackText) == "string" then err else nil
            end

            if v4 ~= nil and v2 ~= nil then
                table.insert(
                    v5,
                    {
                        title = v4.title,
                        isDefaultTitle = v4.isDefaultTitle,
                        textContent = v4.textContent,
                        summary = v4.summary,
                        toolCallId = k,
                        callOrder = getToolCallOrder(v9, k),
                        isAccepted = v2.accepted,
                        feedbackText = v2.feedbackText,
                    }
                )
            end
        end

        return v5
    end,
    formatAcceptedContent = function() -- Line: 224; upvalues: HttpService (val)
        return {text = HttpService:JSONEncode({accepted = true})}
    end,
    formatFeedbackContent = function(a1) -- Line: 232; upvalues: HttpService (val); types: a1: string
        return {text = HttpService:JSONEncode({accepted = false, feedbackText = a1})}
    end,
}
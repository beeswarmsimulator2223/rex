-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioAskUserTool
-- Decompile time: 26.63 ms

require(script.Parent.types)

local HttpService = game:GetService("HttpService")
local u10 = {single_select = "single_select", multi_select = "multi_select", free_text = "free_text"}

local function valueLooksLikeToolName(a1) -- Line: 74
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.lower(a1) == "ask_user"
    end

    return v1
end

local function getQuestionsPayload(a1) -- Line: 78
    if typeof(a1) ~= "table" then
        return nil
    end

    if typeof(a1[1]) == "table" then
        return a1
    end

    if typeof(a1.questions) == "table" then
        return a1.questions
    end

    if typeof(a1.data) == "table" then
        return a1.data
    end

    return nil
end

local function resolveResponseType(a1, a2) -- Line: 98; upvalues: u10 (val); types: a2: number
    local v1 = if typeof(a1) ~= "string" then nil else u10[a1]

    if v1 ~= nil then
        return v1
    end

    if a2 > 0 then
        return "single_select"
    end

    return "free_text"
end

local function toAnswerQuestions(a1) -- Line: 109; upvalues: u10 (val)
    local options, questions_2, responseType, v1, v2, v3, v4, v5

    if typeof(if typeof(a1) ~= "table" then nil else if typeof(a1[1]) == "table" then a1 else if typeof(a1.questions) ~= "table" then if typeof(a1.data) ~= "table" then nil else a1.data else a1.questions)
        ~= "table" then
        return nil
    end

    local v6 = {}
    local v7 = nil
    local v8 = nil

    for i, j in questions_2, v7, v8 do
        if typeof(j) == "table" and typeof(j.question) == "string" then
            v5 = {}
            options = j.options

            if typeof(options) == "table" then
                v1 = nil
                v2 = nil

                for k, n in options, v1, v2 do
                    if typeof(n) == "table" and typeof(n.optionText) == "string" then
                        table.insert(
                            v5,
                            {
                                id = ("q%*-o%*"):format(i, k),
                                title = n.optionText,
                                description = if typeof(n.clarificationText) ~= "string" then
                                    ""
                                else
                                    n.clarificationText,
                            }
                        )
                    end
                end
            end

            v2 = {id = ("q%*"):format(i), question = j.question, options = v5}
            responseType = j.responseType
            v3 = #v5
            v4 = if typeof(responseType) ~= "string" then nil else u10[responseType]
            v2.responseType = if v4 ~= nil then
                v4
            else
                if not (v3 > 0) then "free_text" else "single_select"

            table.insert(v6, v2)
        end
    end

    if #v6 > 0 then
        return v6
    end

    return nil
end

local function decodePersistedToolResultText(a1) -- Line: 173; upvalues: HttpService (val); types: a1: string
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success and typeof(err) == "table" then
        if typeof(err.text) == "string" then
            return err.text
        end

        return nil
    end

    return nil
end

local function getPersistedToolResultText(a1) -- Line: 183; upvalues: HttpService (val)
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

local function formatToolResultText(a1) -- Line: 241; upvalues: HttpService (val); types: a1: table
    local option, options, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        options = j.options

        if options == nil then
            if j.option ~= nil then
                option = j.option
                table.insert(
                    v3,
                    {
                        questionId = j.question.id,
                        selectedOptionId = option.id,
                        content = option.title,
                    }
                )
            elseif j.customResponseText ~= nil then
                table.insert(
                    v3,
                    {questionId = j.question.id, content = j.customResponseText}
                )
            end
        elseif #options > 0 then
            v1 = {}
            v2 = {}

            for k, n in options do
                table.insert(v1, n.id)
                table.insert(v2, n.title)
            end

            table.insert(
                v3,
                {
                    questionId = j.question.id,
                    selectedOptionId = v1,
                    content = table.concat(v2, ", "),
                }
            )
        elseif j.option ~= nil then
            option = j.option
            table.insert(
                v3,
                {
                    questionId = j.question.id,
                    selectedOptionId = option.id,
                    content = option.title,
                }
            )
        elseif j.customResponseText ~= nil then
            table.insert(
                v3,
                {questionId = j.question.id, content = j.customResponseText}
            )
        end
    end

    return HttpService:JSONEncode({answers = v3})
end

local function findSelectedOptionById(a1, a2) -- Line: 282; types: a2: string?
    if a2 == nil then
        return nil
    end

    for i, j in a1.options do
        if j.id == a2 then
            return j
        end
    end

    return nil
end

local function findSelectedOptionsByIds(a1, a2) -- Line: 294; types: a2: table
    local v1
    local v2 = {}

    for i, j in a1.options do
        v2[j.id] = j
    end

    local v3 = {}

    for k, n in a2 do
        v1 = v2[n]

        if v1 == nil then
            return nil
        end

        table.insert(v3, v1)
    end

    return v3
end

local function normalizeSelectedOptionId(a1) -- Line: 311
    if typeof(a1) == "string" then
        return a1
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        if typeof(j) ~= "string" then
            return nil
        end

        table.insert(v1, j)
    end

    if #v1 > 0 then
        return v1
    end

    return nil
end

local function getAnswersByQuestionId(a1)
    -- Line: 329
    -- upvalues: HttpService (val), normalizeSelectedOptionId (val)
    -- types: a1: string
    local v1 = {}
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success and typeof(err) == "table" then
        local answers = err.answers

        if typeof(answers) ~= "table" then
            return v1
        end

        for i, j in answers do
            if typeof(j) == "table"
                and typeof(j.questionId) == "string"
                and typeof(j.content) == "string" then
                v1[j.questionId] = {
                    questionId = j.questionId,
                    selectedOptionId = normalizeSelectedOptionId(j.selectedOptionId),
                    content = j.content,
                }
            end
        end

        return v1
    end

    return v1
end

local function getPromptFromToolResult(a1, a2, a3, a4)
    -- Line: 356
    -- upvalues: findSelectedOptionsByIds (val)
    -- types: a2: table?, a3: string, a4: number
    local content, v1

    if a2 == nil then
        return nil
    end

    local selectedOptionId = a2.selectedOptionId

    if typeof(selectedOptionId) == "table" then
        if findSelectedOptionsByIds(a1, selectedOptionId) == nil then
            return nil
        end

        return {question = a1, selectedOptionId = selectedOptionId, toolCallId = a3, callOrder = a4}
    end

    if selectedOptionId ~= nil then
        for i, j in a1.options do
            if j.id == selectedOptionId then
                v1 = j

                if selectedOptionId ~= nil and v1 == nil then
                    return nil
                end

                content = if v1 ~= nil then nil else a2.content

                return {
                    question = a1,
                    selectedOptionId = if v1 == nil then nil else v1.id,
                    customResponseText = content,
                    toolCallId = a3,
                    callOrder = a4,
                }
            end
        end
    end

    if selectedOptionId ~= nil and true then
        return nil
    end

    content = if v1 ~= nil then nil else a2.content

    return {
        question = a1,
        selectedOptionId = if v1 == nil then nil else v1.id,
        customResponseText = content,
        toolCallId = a3,
        callOrder = a4,
    }
end

local function getToolCallOrder(a1, a2) -- Line: 395; types: a2: string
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

return {
    TOOL_NAME = "ask_user",
    CANCELLATION_TEXT = "User cancelled answering the question",
    LOCAL_TOOL_DEFINITION = {
        name = "ask_user",
        inputSchema = {
            type = "array",
            items = {
                type = "object",
                required = {"question", "options"},
                properties = {
                    question = {type = "string"},
                    responseType = {type = "string", enum = {"single_select", "multi_select", "free_text"}},
                    options = {
                        type = "array",
                        items = {
                            type = "object",
                            required = {"optionText"},
                            properties = {optionText = {type = "string"}, clarificationText = {type = "string"}},
                        },
                    },
                },
            },
        },
    },
    toolCallLooksLikeAskUser = function(a1) -- Line: 147
        local kind = a1.kind
        local v1 = false

        if typeof(kind) == "string" then
            v1 = string.lower(kind) == "ask_user"
        end

        if not v1 then
            local title = a1.title
            v1 = false

            if typeof(title) == "string" then
                v1 = string.lower(title) == "ask_user"
            end

            if not v1 then
                local rawInput = a1.rawInput

                if typeof(rawInput) ~= "table" then
                    return false
                end

                local name = rawInput.name
                local v2 = false

                if typeof(name) == "string" then
                    v2 = string.lower(name) == "ask_user"
                end

                if not v2 then
                    local toolName = rawInput.toolName
                    v2 = false

                    if typeof(toolName) == "string" then
                        v2 = string.lower(toolName) == "ask_user"
                    end
                end

                return v2
            end
        end

        return true
    end,
    extractQuestionsFromToolCall = function(a1) -- Line: 160; upvalues: toAnswerQuestions (val)
        local v1
        local v2 = toAnswerQuestions(a1.rawInput)

        if v2 == nil then
            return nil
        end

        local kind = a1.kind
        local v3 = false

        if typeof(kind) == "string" then
            v3 = string.lower(kind) == "ask_user"
        end

        if v3 then
            v1 = true
        else
            local title = a1.title
            v3 = false

            if typeof(title) == "string" then
                v3 = string.lower(title) == "ask_user"
            end

            if not v3 then
                local rawInput = a1.rawInput

                if typeof(rawInput) ~= "table" then
                    v1 = false
                else
                    local name = rawInput.name
                    v1 = false

                    if typeof(name) == "string" then
                        v1 = string.lower(name) == "ask_user"
                    end

                    if not v1 then
                        local toolName = rawInput.toolName
                        v1 = false

                        if typeof(toolName) == "string" then
                            v1 = string.lower(toolName) == "ask_user"
                        end
                    end
                end
            else
                v1 = true
            end
        end

        if v1 then
            return v2
        end

        return nil
    end,
    findQuestionsInTurnState = function(a1, a2)
        -- Line: 211
        -- upvalues: getPersistedToolResultText (val), toAnswerQuestions (val)
        -- types: a2: table?
        local kind, name, rawInput, title, toolName, v1, v2, v3, v4, v5
        local v6 = {}

        for i in a1.toolCalls do
            table.insert(v6, i)
        end

        table.sort(v6)

        local v7 = nil
        local v8 = nil
        local v9, v10 = a2, a1

        for j, k in v6, v7, v8 do
            if v9 and v9[k] then
                continue
            end

            v4 = v10.toolCalls[k]

            if v4.status ~= "completed"
                and v4.status ~= "failed"
                and v4.status ~= "cancelled"
                and getPersistedToolResultText(v4) == nil then
                v1 = toAnswerQuestions(v4.rawInput)

                if v1 ~= nil then
                    kind = v4.kind
                    v3 = false

                    if typeof(kind) == "string" then
                        v3 = string.lower(kind) == "ask_user"
                    end

                    if v3 then
                        v2 = true
                    else
                        title = v4.title
                        v3 = false

                        if typeof(title) == "string" then
                            v3 = string.lower(title) == "ask_user"
                        end

                        if not v3 then
                            rawInput = v4.rawInput

                            if typeof(rawInput) ~= "table" then
                                v2 = false
                            else
                                name = rawInput.name
                                v2 = false

                                if typeof(name) == "string" then
                                    v2 = string.lower(name) == "ask_user"
                                end

                                if not v2 then
                                    toolName = rawInput.toolName
                                    v2 = false

                                    if typeof(toolName) == "string" then
                                        v2 = string.lower(toolName) == "ask_user"
                                    end
                                end
                            end
                        else
                            v2 = true
                        end
                    end

                    v5 = if not v2 then nil else v1
                else
                    v5 = nil
                end

                if v5 ~= nil then
                    return v5, k, v4.rawInput, v4.turnId, v4.referenceId
                end
            end
        end

        return nil, nil, nil, nil, nil
    end,
    formatToolResultText = formatToolResultText,
    formatToolResultContent = function(a1) -- Line: 276; upvalues: formatToolResultText (val); types: a1: table
        return {text = formatToolResultText(a1)}
    end,
    getAnsweredPromptsFromTurnState = function(a1)
        -- Line: 418
        -- upvalues: toAnswerQuestions (val), getPersistedToolResultText (val), getAnswersByQuestionId (val)
        -- upvalues: getPromptFromToolResult (val), getToolCallOrder (val)
        local kind, name, rawInput, title, toolName, v1, v2, v3, v4, v5, v6, v7
        local v8 = {}
        local v9 = {}

        for i in a1.toolCalls do
            table.insert(v9, i)
        end

        table.sort(v9)

        local v10 = nil
        local v11 = nil
        local v12 = a1

        for j, k in v9, v10, v11 do
            v6 = v12.toolCalls[k]
            v1 = toAnswerQuestions(v6.rawInput)

            if v1 ~= nil then
                kind = v6.kind
                v3 = false

                if typeof(kind) == "string" then
                    v3 = string.lower(kind) == "ask_user"
                end

                if v3 then
                    v2 = true
                else
                    title = v6.title
                    v3 = false

                    if typeof(title) == "string" then
                        v3 = string.lower(title) == "ask_user"
                    end

                    if not v3 then
                        rawInput = v6.rawInput

                        if typeof(rawInput) ~= "table" then
                            v2 = false
                        else
                            name = rawInput.name
                            v2 = false

                            if typeof(name) == "string" then
                                v2 = string.lower(name) == "ask_user"
                            end

                            if not v2 then
                                toolName = rawInput.toolName
                                v2 = false

                                if typeof(toolName) == "string" then
                                    v2 = string.lower(toolName) == "ask_user"
                                end
                            end
                        end
                    else
                        v2 = true
                    end
                end

                v7 = if not v2 then nil else v1
            else
                v7 = nil
            end

            v1 = getPersistedToolResultText(v6)

            if v7 ~= nil and v1 ~= nil then
                v2 = getAnswersByQuestionId(v1)

                for n, m in v7 do
                    v5 = v2[m.id]
                    v4 = getPromptFromToolResult(m, v5, k, (getToolCallOrder(v12, k)))

                    if v4 ~= nil then
                        table.insert(v8, v4)
                    end
                end
            end
        end

        return v8
    end,
    formatCancellationContent = function() -- Line: 454
        return {text = "User cancelled answering the question"}
    end,
}
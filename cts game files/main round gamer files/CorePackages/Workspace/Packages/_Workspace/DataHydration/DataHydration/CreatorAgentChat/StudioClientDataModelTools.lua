-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioClientDataModelTools
-- Decompile time: 6.12 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local function valueLooksLikeToolName(a1, a2) -- Line: 38; types: a2: string
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.lower(a1) == a2
    end

    return v1
end

local function toolCallLooksLikeRequest(a1, a2) -- Line: 42; types: a2: string
    local kind = a1.kind
    local v1 = false

    if typeof(kind) == "string" then
        v1 = string.lower(kind) == a2
    end

    if not v1 then
        local title = a1.title
        v1 = false

        if typeof(title) == "string" then
            v1 = string.lower(title) == a2
        end

        if not v1 then
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                return false
            end

            local name = rawInput.name
            local v2 = false

            if typeof(name) == "string" then
                v2 = string.lower(name) == a2
            end

            if not v2 then
                local toolName = rawInput.toolName
                v2 = false

                if typeof(toolName) == "string" then
                    v2 = string.lower(toolName) == a2
                end
            end

            return v2
        end
    end

    return true
end

local function hasPersistedToolResult(a1) -- Line: 59; upvalues: HttpService (val)
    local content_2, err, success

    if a1.content == nil then
        return false
    end

    for i, j in a1.content do
        if j.type == "content" and j.content ~= nil then
            content_2 = j.content

            if content_2.type == "text" and typeof(content_2.text) == "string" then
                success, err = pcall(HttpService.JSONDecode, HttpService, content_2.text)

                if success
                    and typeof(err) == "table"
                    and typeof(err.text) == "string"
                    and err.text ~= "" then
                    return true
                end
            end
        end
    end

    return false
end

local function findRequestInTurnState(a1, a2, a3)
    -- Line: 85
    -- upvalues: hasPersistedToolResult (val), toolCallLooksLikeRequest (val)
    -- types: a2: string, a3: table?
    local v1
    local v2 = {}

    for i in a1.toolCalls do
        table.insert(v2, i)
    end

    table.sort(v2)

    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a3, a1, a2

    for j, k in v2, v3, v4 do
        if v5 and v5[k] then
            continue
        end

        v1 = v6.toolCalls[k]

        if v1.status ~= nil and v1.status ~= "pending" and v1.status ~= "in_progress" then
            continue
        end

        if not hasPersistedToolResult(v1) and toolCallLooksLikeRequest(v1, v7) then
            return k, v1.rawInput, v1.turnId, v1.referenceId
        end
    end

    return nil, nil, nil, nil
end

return {
    SEARCH_TOOL_NAME = "search_client_datamodel",
    INSPECT_TOOL_NAME = "inspect_client_instance",
    SEARCH_LOCAL_TOOL_DEFINITION = {
        name = "search_client_datamodel",
        inputSchema = {
            type = "object",
            properties = {
                path = {type = "string"},
                instance_type = {type = "string"},
                keywords = {type = "string"},
                max_depth = {type = "integer"},
                head_limit = {type = "integer"},
            },
        },
    },
    INSPECT_LOCAL_TOOL_DEFINITION = {
        name = "inspect_client_instance",
        inputSchema = {type = "object", properties = {path = {type = "string"}}, required = {"path"}},
    },
    toolCallLooksLikeRequest = toolCallLooksLikeRequest,
    findSearchRequestInTurnState = function(a1, a2) -- Line: 115; upvalues: findRequestInTurnState (val); types: a2: table?
        return findRequestInTurnState(a1, "search_client_datamodel", a2)
    end,
    findInspectRequestInTurnState = function(a1, a2) -- Line: 122; upvalues: findRequestInTurnState (val); types: a2: table?
        return findRequestInTurnState(a1, "inspect_client_instance", a2)
    end,
    formatResultContent = function(a1) -- Line: 129; upvalues: HttpService (val)
        local success, err = pcall(HttpService.JSONEncode, HttpService, a1)

        if not success then
            return {
                text = HttpService:JSONEncode({
                    status = "serialization_failed",
                    message = "The client tool result could not be serialized.",
                }),
            }
        end

        if #err > 524288 then
            return {
                text = HttpService:JSONEncode({
                    status = "result_too_large",
                    message = "The client tool result exceeded the response size limit.",
                }),
            }
        end

        return {text = err}
    end,
}
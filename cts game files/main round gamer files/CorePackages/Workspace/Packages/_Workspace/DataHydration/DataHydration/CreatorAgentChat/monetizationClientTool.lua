-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.monetizationClientTool
-- Decompile time: 12.05 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local function valueIs(a1, a2) -- Line: 12; types: a2: string
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.lower(a1) == a2
    end

    return v1
end

local function toolCallLooksLikeRequest(a1, a2) -- Line: 16; types: a2: string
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

local function hasPersistedToolResult(a1) -- Line: 27; upvalues: HttpService (val)
    local content, err, success

    if a1.content == nil then
        return false
    end

    for i, j in a1.content do
        content = j.content

        if j.type == "content"
            and content ~= nil
            and content.type == "text"
            and typeof(content.text) == "string" then
            success, err = pcall(HttpService.JSONDecode, HttpService, content.text)

            if success
                and typeof(err) == "table"
                and typeof(err.text) == "string"
                and err.text ~= "" then
                return true
            end
        end
    end

    return false
end

local function findRequestInTurnState(a1, a2, a3)
    -- Line: 47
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

local function parseInteger(a1) -- Line: 73
    local v1 = tonumber(a1)

    if v1 ~= nil and v1 % 1 == 0 then
        return v1
    end

    return nil
end

return {
    MAXIMUM_SAFE_INTEGER = 9007199254740991,
    toolCallLooksLikeRequest = toolCallLooksLikeRequest,
    findRequestInTurnState = findRequestInTurnState,
    parsePositiveSafeInteger = function(a1) -- Line: 81
        local v1 = tonumber(a1)
        local v2 = if v1 == nil then nil else if v1 % 1 == 0 then v1 else nil

        if v2 ~= nil and not (v2 < 1) and not (v2 > 9007199254740991) then
            return v2
        end

        return nil
    end,
    parsePrice = function(a1, a2, a3) -- Line: 89; types: a2: number, a3: number
        if a1 == nil then
            return nil, nil
        end

        local v1 = tonumber(a1)
        local v2 = if v1 == nil then nil else if v1 % 1 == 0 then v1 else nil

        if v2 ~= nil and not (v2 < a2) and not (a3 < v2) then
            return v2, nil
        end

        return nil, ("priceInRobux must be a whole number from %.0f through %.0f."):format(a2, a3)
    end,
    parseCreateAndGoLive = function(a1, a2) -- Line: 131; types: a2: string
        if a1 == nil then
            return nil, nil
        end

        if a2 == "create" and typeof(a1) == "boolean" then
            return if not a1 then nil else true, nil
        end

        return nil, "createAndGoLive must be a boolean on create."
    end,
    parseAction = function(a1, a2) -- Line: 100; types: a2: table
        if typeof(a1) == "table" and typeof(a1.action) == "string" then
            local v1 = string.lower(a1.action)

            for i, j in a2 do
                if string.lower(j) == v1 then
                    return j, nil
                end
            end

            return nil, ("Unsupported action '%s'."):format(a1.action)
        end

        return nil, "An action is required."
    end,
    checkStringFields = function(a1, a2) -- Line: 114; types: a2: table
        for i, j in a2 do
            if a1[j] ~= nil and typeof(a1[j]) ~= "string" then
                return ("%s must be a string."):format(j)
            end
        end

        return nil
    end,
    createRequestFinder = function(a1) -- Line: 123; upvalues: findRequestInTurnState (val); types: a1: string
        return function(a1_2, a2) -- Line: 126; upvalues: findRequestInTurnState (upval), a1 (val)
            return findRequestInTurnState(a1_2, a1, a2)
        end
    end,
    formatResultContent = function(a1) -- Line: 141; upvalues: HttpService (val)
        local action_2 = if typeof(a1) ~= "table" then
            "unknown"
        else
            if typeof(a1.action) ~= "string" then "unknown" else a1.action
        local kind_2 = if typeof(a1) ~= "table" then
            nil
        else
            if typeof(a1.kind) ~= "string" then nil else a1.kind
        local success, err = pcall(HttpService.JSONEncode, HttpService, a1)

        if success and not (#err > 524288) then
            return {text = err}, false
        end

        return {
            text = HttpService:JSONEncode({
                status = "error",
                kind = kind_2,
                action = action_2,
                detailCode = if not success then "result_serialization_failed" else "result_too_large",
                message = if not success then
                    "The client tool result could not be serialized."
                else
                    "The client tool result exceeded the response size limit.",
            }),
        }, true
    end,
    formatRejectionContent = function(a1, a2, a3) -- Line: 165; upvalues: HttpService (val); types: a1: string, a2: string?, a3: string?
        return {
            text = HttpService:JSONEncode({
                status = "cancelled",
                accepted = false,
                message = "The creator declined the change.",
                kind = a3,
                action = a1,
                feedbackText = a2,
            }),
        }
    end,
    getActionKind = function(a1) -- Line: 178; types: a1: string
        if a1 == "list" then
            return "read"
        end

        return "mutation"
    end,
}
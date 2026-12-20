-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioClientLogsTool
-- Decompile time: 6.90 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local function valueLooksLikeToolName(a1) -- Line: 39
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.lower(a1) == "ask_for_logs"
    end

    return v1
end

local function decodePersistedToolResultText(a1) -- Line: 60; upvalues: HttpService (val); types: a1: string
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success and typeof(err) == "table" then
        if typeof(err.text) == "string" then
            return err.text
        end

        return nil
    end

    return nil
end

local function getPersistedToolResultText(a1) -- Line: 70; upvalues: HttpService (val)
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

return {
    TOOL_NAME = "ask_for_logs",
    NOT_IN_GAME_MESSAGE = "The user is not in the game.",
    STALE_LOGS_MESSAGE = "The available logs are from an older saved version. Playtest the latest version first.",
    LOCAL_TOOL_DEFINITION = {name = "ask_for_logs", inputSchema = {type = "object", properties = {reason = {type = "string"}}}},
    toolCallLooksLikeClientLogsRequest = function(a1) -- Line: 43
        local kind = a1.kind
        local v1 = false

        if typeof(kind) == "string" then
            v1 = string.lower(kind) == "ask_for_logs"
        end

        if not v1 then
            local title = a1.title
            v1 = false

            if typeof(title) == "string" then
                v1 = string.lower(title) == "ask_for_logs"
            end

            if not v1 then
                local rawInput = a1.rawInput

                if typeof(rawInput) ~= "table" then
                    return false
                end

                local name = rawInput.name
                local v2 = false

                if typeof(name) == "string" then
                    v2 = string.lower(name) == "ask_for_logs"
                end

                if not v2 then
                    local toolName = rawInput.toolName
                    v2 = false

                    if typeof(toolName) == "string" then
                        v2 = string.lower(toolName) == "ask_for_logs"
                    end
                end

                return v2
            end
        end

        return true
    end,
    findClientLogsRequestInTurnState = function(a1, a2) -- Line: 93; upvalues: getPersistedToolResultText (val); types: a2: table?
        local kind, name, rawInput, title, toolName, v1, v2, v3
        local v4 = {}

        for i in a1.toolCalls do
            table.insert(v4, i)
        end

        table.sort(v4)

        local v5 = nil
        local v6 = nil
        local v7, v8 = a2, a1

        for j, k in v4, v5, v6 do
            if v7 and v7[k] then
                continue
            end

            v2 = v8.toolCalls[k]

            if v2.status ~= "completed"
                and v2.status ~= "failed"
                and v2.status ~= "cancelled"
                and getPersistedToolResultText(v2) == nil then
                kind = v2.kind
                v1 = false

                if typeof(kind) == "string" then
                    v1 = string.lower(kind) == "ask_for_logs"
                end

                if v1 then
                    v3 = true
                else
                    title = v2.title
                    v1 = false

                    if typeof(title) == "string" then
                        v1 = string.lower(title) == "ask_for_logs"
                    end

                    if not v1 then
                        rawInput = v2.rawInput

                        if typeof(rawInput) ~= "table" then
                            v3 = false
                        else
                            name = rawInput.name
                            v3 = false

                            if typeof(name) == "string" then
                                v3 = string.lower(name) == "ask_for_logs"
                            end

                            if not v3 then
                                toolName = rawInput.toolName
                                v3 = false

                                if typeof(toolName) == "string" then
                                    v3 = string.lower(toolName) == "ask_for_logs"
                                end
                            end
                        end
                    else
                        v3 = true
                    end
                end

                if v3 then
                    return k, v2.rawInput, v2.turnId, v2.referenceId
                end
            end
        end

        return nil, nil, nil, nil
    end,
    formatLogsContent = function(a1, a2) -- Line: 122; upvalues: HttpService (val); types: a1: table, a2: table
        return {text = HttpService:JSONEncode({status = "ok", clientLogs = a1, serverLogs = a2})}
    end,
    formatNotInGameContent = function() -- Line: 132; upvalues: HttpService (val)
        return {
            text = HttpService:JSONEncode({status = "not_in_game", message = "The user is not in the game."}),
        }
    end,
    formatStaleLogsContent = function() -- Line: 141; upvalues: HttpService (val)
        return {
            text = HttpService:JSONEncode({
                status = "stale",
                message = "The available logs are from an older saved version. Playtest the latest version first.",
            }),
        }
    end,
}
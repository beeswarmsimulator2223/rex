-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.publishToolUtils
-- Decompile time: 12.26 ms

local HttpService = game:GetService("HttpService")
local debug = require(script.Parent.debug)

require(script.Parent.types)

local v1 = {"studio_save_and_publish", "cas_save_and_publish", "save_and_publish"}
local u19 = {}

for i, j in v1 do
    u19[(string.lower((string.gsub(j, "[_%-%s]", ""))))] = true
end

local u30 = {save_and_publish = true, cas_save_and_publish = true, studio_save_and_publish = true}

local function normalizeToolIdentifier(a1) -- Line: 39; types: a1: string
    return string.lower((string.gsub(a1, "[_%-%s]", "")))
end

local function identifierMatchesPublish(a1) -- Line: 44; upvalues: u19 (val); types: a1: string
    local v1 = string.lower((string.gsub(a1, "[_%-%s]", "")))

    if u19[v1] then
        return true
    end

    return string.find(v1, "publishplace", 1, true) ~= nil
end

local function valueLooksLikePublishTool(a1) -- Line: 52; upvalues: u19 (val)
    local v1 = false

    if typeof(a1) == "string" then
        v1 = false

        if a1 ~= "" then
            local v2 = string.lower((string.gsub(a1, "[_%-%s]", "")))

            if u19[v2] then
                return true
            end

            v1 = string.find(v2, "publishplace", 1, true) ~= nil
        end
    end

    return v1
end

local function isSaveAndPublishValue(a1) -- Line: 56; upvalues: u30 (val)
    if typeof(a1) ~= "string" then
        return false
    end

    return u30[string.lower(a1)] == true
end

local function toolCallMatchesPublishPlace(a1) -- Line: 63; upvalues: u19 (val)
    local v1
    local kind = a1.kind
    local v2 = false

    if typeof(kind) == "string" then
        v2 = false

        if kind ~= "" then
            v1 = string.lower((string.gsub(kind, "[_%-%s]", "")))
            v2 = if not u19[v1] then string.find(v1, "publishplace", 1, true) ~= nil else true
        end
    end

    if not v2 then
        local title = a1.title
        v2 = false

        if typeof(title) == "string" then
            v2 = false

            if title ~= "" then
                v1 = string.lower((string.gsub(title, "[_%-%s]", "")))
                v2 = if not u19[v1] then
                    string.find(v1, "publishplace", 1, true) ~= nil
                else
                    true
            end
        end

        if not v2 then
            local v3, v4, v5
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                return false
            end

            local v6 = {"tool", "name", "action", "command", "toolName"}
            v1 = nil
            local v7 = nil

            for i, j in v6, v1, v7 do
                v4 = rawInput[j]
                v3 = false

                if typeof(v4) == "string" then
                    v3 = false

                    if v4 ~= "" then
                        v5 = string.lower((string.gsub(v4, "[_%-%s]", "")))
                        v3 = if not u19[v5] then
                            string.find(v5, "publishplace", 1, true) ~= nil
                        else
                            true
                    end
                end

                if v3 then
                    return true
                end
            end

            return false
        end
    end

    return true
end

local function isSaveAndPublishToolCall(a1) -- Line: 82; upvalues: u30 (val)
    local title = a1.title

    if not (if typeof(title) == "string" then u30[string.lower(title)] == true else false) then
        local kind = a1.kind

        if not (if typeof(kind) == "string" then u30[string.lower(kind)] == true else false) then
            local v1
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                return false
            end

            local v2 = {"tool", "name", "action", "command", "toolName"}
            local v3 = nil
            local v4 = nil

            for i, j in v2, v3, v4 do
                v1 = rawInput[j]

                if if typeof(v1) == "string" then u30[string.lower(v1)] == true else false then
                    return true
                end
            end

            return false
        end
    end

    return true
end

local function parsePublishedVersionNumber(a1) -- Line: 111; types: a1: string
    local v1 = string.match(a1, "^%s*Saved as version%s+(%d+)%s*%.?%s*$")

    if v1 == nil then
        return nil
    end

    return (tonumber(v1))
end

local u40 = {"version", "versionNumber", "publishedVersionNumber"}
local u44 = {failed = true, failure = true, error = true}

local function decodeJson(a1) -- Line: 122; upvalues: HttpService (val); types: a1: string
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success and typeof(err) == "table" then
        return err
    end

    return nil
end

local function readVersionField(a1) -- Line: 132; upvalues: u44 (val), u40 (val)
    local v1, v2

    if typeof(a1) ~= "table" then
        return nil
    end

    if typeof(a1.status) == "string" and u44[string.lower(a1.status)] then
        return nil
    end

    local v3 = nil
    local v4 = nil

    for i, j in u40, v3, v4 do
        v1 = a1[j]
        v2 = if typeof(v1) == "number" then
            tonumber(v1)
        else
            if typeof(v1) ~= "string" then nil else tonumber(v1)

        if v2 ~= nil and v2 >= 1 and v2 % 1 == 0 then
            return v2
        end
    end

    return nil
end

local function getValuePublishedVersionNumber(a1, a2)
    -- Line: 149
    -- upvalues: readVersionField (val), HttpService (val)
    -- types: a2: boolean
    local text_2, v1

    if typeof(a1) == "table" then
        return (readVersionField(a1))
    end

    if typeof(a1) ~= "string" then
        return nil
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)
    local v2 = readVersionField(if not success then nil else if typeof(err) == "table" then err else nil)

    if v2 ~= nil then
        return v2
    end

    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.type == "text" then
            v3 = typeof(v1.text) == "string"
        end
    end

    if (if not v3 then if not a2 then nil else a1 else v1.text) == nil then
        return nil
    end

    local v4 = string.match(text_2, "^%s*Saved as version%s+(%d+)%s*%.?%s*$")

    if v4 == nil then
        return nil
    end

    return (tonumber(v4))
end

local function getToolCallPublishedVersionNumber(a1, a2)
    -- Line: 171
    -- upvalues: getValuePublishedVersionNumber (val), readVersionField (val)
    -- types: a2: boolean
    local content = a1.content

    if typeof(content) == "table" then
        local content_3, v1
        local v2 = nil
        local v3 = nil

        for i, j in content, v2, v3 do
            content_3 = if typeof(j.content) ~= "table" then j else j.content
            v1 = getValuePublishedVersionNumber(content_3.text, a2) or readVersionField(content_3)

            if v1 ~= nil then
                return v1
            end
        end
    end

    return (getValuePublishedVersionNumber(a1.rawOutput, a2))
end

return {
    PUBLISH_PLACE_TOOL_IDENTIFIERS = v1,
    includesPublishPlaceTool = function(a1) -- Line: 99; upvalues: toolCallMatchesPublishPlace (val)
        for i, j in a1.toolCalls do
            if j.status ~= "failed" and toolCallMatchesPublishPlace(j) then
                return true
            end
        end

        return false
    end,
    toolCallMatchesPublishPlace = toolCallMatchesPublishPlace,
    getLatestSuccessfulResult = function(a1, a2)
        -- Line: 187
        -- upvalues: isSaveAndPublishToolCall (val), getToolCallPublishedVersionNumber (val), debug (val)
        -- types: a2: table?
        local v1

        if a1 == nil then
            return nil
        end

        local v2 = nil
        local v3 = nil
        local v4 = nil

        for i, j in a1.toolCalls, v3, v4 do
            if j.status == "completed" and isSaveAndPublishToolCall(j) then
                v1 = getToolCallPublishedVersionNumber(j, true)

                if v1 ~= nil then
                    v2 = {
                        toolCallId = i,
                        publishedVersionNumber = v1,
                        rollbackTargetVersionNumber = if not (v1 > 1) then nil else v1 - 1,
                    }
                else
                    debug.log(
                        "warn",
                        "completed save_and_publish result is not parseable",
                        {
                            toolCallId = j.toolCallId,
                            title = j.title,
                            status = j.status,
                            contentBlockCount = if typeof(j.content) ~= "table" then 0 else #j.content,
                            hasRawOutput = j.rawOutput ~= nil,
                        }
                    )
                end
            end
        end

        return v2
    end,
}
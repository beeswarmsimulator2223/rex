-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioManageDevProductTool
-- Decompile time: 13.03 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagBuildExperienceRemoveDevProductPriceCap = require(Parent.SharedFlags).FFlagBuildExperienceRemoveDevProductPriceCap

require(script.Parent.types)

local FFlagCreatorAgentChatMonetizationToolHelpers = require(script.Parent.FFlagCreatorAgentChatMonetizationToolHelpers)
local monetizationClientTool = if not FFlagCreatorAgentChatMonetizationToolHelpers then
    nil
else
    require(script.Parent.monetizationClientTool)
local u31 = {
    create = true,
    list = true,
    update = true,
    activate = true,
    deactivate = true,
}

local function valueLooksLikeToolName(a1) -- Line: 63
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.lower(a1) == "manage_developer_product"
    end

    return v1
end

local function toolCallLooksLikeRequest(a1)
    -- Line: 67
    -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), monetizationClientTool (val)
    if FFlagCreatorAgentChatMonetizationToolHelpers then
        return monetizationClientTool.toolCallLooksLikeRequest(a1, "manage_developer_product")
    end

    local kind = a1.kind
    local v1 = false

    if typeof(kind) == "string" then
        v1 = string.lower(kind) == "manage_developer_product"
    end

    if not v1 then
        local title = a1.title
        v1 = false

        if typeof(title) == "string" then
            v1 = string.lower(title) == "manage_developer_product"
        end

        if not v1 then
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                return false
            end

            local name = rawInput.name
            local v2 = false

            if typeof(name) == "string" then
                v2 = string.lower(name) == "manage_developer_product"
            end

            if not v2 then
                local toolName = rawInput.toolName
                v2 = false

                if typeof(toolName) == "string" then
                    v2 = string.lower(toolName) == "manage_developer_product"
                end
            end

            return v2
        end
    end

    return true
end

local function parseInteger(a1) -- Line: 84
    local v1 = tonumber(a1)

    if v1 ~= nil and v1 % 1 == 0 then
        return v1
    end

    return nil
end

local function hasPersistedToolResult(a1) -- Line: 96; upvalues: HttpService (val)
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

return {
    TOOL_NAME = "manage_developer_product",
    LOCAL_TOOL_DEFINITION = {
        name = "manage_developer_product",
        inputSchema = {
            type = "object",
            additionalProperties = false,
            required = {"action"},
            properties = {
                action = {type = "string", enum = {"create", "list", "update", "activate", "deactivate"}},
                name = {type = "string"},
                description = {type = "string"},
                priceInRobux = {
                    type = "integer",
                    minimum = 1,
                    maximum = if not FFlagBuildExperienceRemoveDevProductPriceCap then 100 else nil,
                },
                productId = {type = "integer"},
                imageAssetId = {type = "integer", minimum = 1},
            },
        },
    },
    toolCallLooksLikeRequest = toolCallLooksLikeRequest,
    findManageDevProductRequestInTurnState = function(a1, a2)
        -- Line: 122
        -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), monetizationClientTool (val)
        -- upvalues: hasPersistedToolResult (val), toolCallLooksLikeRequest (val)
        -- types: a2: table?
        local v1

        if FFlagCreatorAgentChatMonetizationToolHelpers then
            return monetizationClientTool.findRequestInTurnState(a1, "manage_developer_product", a2)
        end

        local v2 = {}

        for i in a1.toolCalls do
            table.insert(v2, i)
        end

        table.sort(v2)

        local v3 = nil
        local v4 = nil
        local v5, v6 = a2, a1

        for j, k in v2, v3, v4 do
            if v5 and v5[k] then
                continue
            end

            v1 = v6.toolCalls[k]

            if v1.status ~= nil and v1.status ~= "pending" and v1.status ~= "in_progress" then
                continue
            end

            if not hasPersistedToolResult(v1) and toolCallLooksLikeRequest(v1) then
                return k, v1.rawInput, v1.turnId, v1.referenceId
            end
        end

        return nil, nil, nil, nil
    end,
    parseManageDevProductInput = function(a1) -- Line: 155; upvalues: u31 (val), FFlagBuildExperienceRemoveDevProductPriceCap (val)
        local v1, v2, v3, v4

        if typeof(a1) ~= "table" then
            return nil
        end

        local action = a1.action

        if typeof(action) ~= "string" then
            return nil
        end

        local v5 = string.lower(action)

        if not u31[v5] then
            return nil
        end

        local v6 = {action = v5}

        if typeof(a1.name) == "string" then
            v6.name = a1.name
        end

        if typeof(a1.description) == "string" then
            v6.description = a1.description
        end

        if a1.priceInRobux == nil then
            v3 = tonumber(a1.productId)
            v1 = if v3 == nil then nil else if v3 % 1 == 0 then v3 else nil

            if v1 ~= nil then
                v6.productId = v1
            end

            if a1.imageAssetId ~= nil then
                v4 = tonumber(a1.imageAssetId)
                v2 = if v4 == nil then nil else if v4 % 1 == 0 then v4 else nil

                if v2 ~= nil and not (v2 < 1) and v5 == "create" then
                    v6.imageAssetId = v2

                    if v5 == "create" then
                        if v6.name ~= nil and v6.name ~= "" and v6.priceInRobux ~= nil then
                            return v6
                        end

                        return nil
                    end

                    if v5 ~= "update" then
                        if v5 ~= "activate" and v5 ~= "deactivate" then
                            return v6
                        end

                        if v6.productId == nil then
                            return nil
                        end

                        return v6
                    end

                    if v6.productId == nil then
                        return nil
                    end

                    if v6.name == nil and v6.description == nil and v6.priceInRobux == nil then
                        return nil
                    end

                    return v6
                end

                return nil
            end

            if v5 == "create" then
                if v6.name ~= nil and v6.name ~= "" and v6.priceInRobux ~= nil then
                    return v6
                end

                return nil
            end

            if v5 == "update" then
                if v6.productId == nil then
                    return nil
                end

                if v6.name == nil and v6.description == nil and v6.priceInRobux == nil then
                    return nil
                end

                return v6
            end

            if v5 ~= "activate" and v5 ~= "deactivate" then
                return v6
            end

            if v6.productId == nil then
                return nil
            end

            return v6
        end

        v3 = tonumber(a1.priceInRobux)
        v1 = if v3 == nil then nil else if v3 % 1 == 0 then v3 else nil

        if v1 ~= nil and not (v1 < 1) then
            if not FFlagBuildExperienceRemoveDevProductPriceCap and v1 > 100 then
                return nil
            end

            v6.priceInRobux = v1
            v3 = tonumber(a1.productId)
            v1 = if v3 == nil then nil else if v3 % 1 == 0 then v3 else nil

            if v1 ~= nil then
                v6.productId = v1
            end

            if a1.imageAssetId == nil then
                if v5 == "create" then
                    if v6.name ~= nil and v6.name ~= "" and v6.priceInRobux ~= nil then
                        return v6
                    end

                    return nil
                end

                if v5 == "update" then
                    if v6.productId == nil then
                        return nil
                    end

                    if v6.name == nil and v6.description == nil and v6.priceInRobux == nil then
                        return nil
                    end

                    return v6
                end

                if v5 ~= "activate" and v5 ~= "deactivate" then
                    return v6
                end

                if v6.productId == nil then
                    return nil
                end

                return v6
            end

            v4 = tonumber(a1.imageAssetId)
            v2 = if v4 == nil then nil else if v4 % 1 == 0 then v4 else nil

            if v2 ~= nil and not (v2 < 1) and v5 == "create" then
                v6.imageAssetId = v2

                if v5 == "create" then
                    if v6.name ~= nil and v6.name ~= "" and v6.priceInRobux ~= nil then
                        return v6
                    end

                    return nil
                end

                if v5 ~= "update" then
                    if v5 ~= "activate" and v5 ~= "deactivate" then
                        return v6
                    end

                    if v6.productId == nil then
                        return nil
                    end

                    return v6
                end

                if v6.productId == nil then
                    return nil
                end

                if v6.name == nil and v6.description == nil and v6.priceInRobux == nil then
                    return nil
                end

                return v6
            end

            return nil
        end

        return nil
    end,
    getActionKind = function(a1)
        -- Line: 221
        -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), monetizationClientTool (val)
        -- types: a1: string
        if FFlagCreatorAgentChatMonetizationToolHelpers then
            return monetizationClientTool.getActionKind(a1)
        end

        if a1 == "list" then
            return "read"
        end

        return "mutation"
    end,
    formatResultContent = function(a1)
        -- Line: 229
        -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), monetizationClientTool (val), HttpService (val)
        if FFlagCreatorAgentChatMonetizationToolHelpers then
            return monetizationClientTool.formatResultContent(a1)
        end

        local action_2 = if typeof(a1) ~= "table" then
            "unknown"
        else
            if typeof(a1.action) ~= "string" then "unknown" else a1.action
        local success, err = pcall(HttpService.JSONEncode, HttpService, a1)

        if not success then
            return {
                text = HttpService:JSONEncode({
                    status = "error",
                    detailCode = "result_serialization_failed",
                    message = "The client tool result could not be serialized.",
                    action = action_2,
                }),
            }, true
        end

        if #err > 524288 then
            return {
                text = HttpService:JSONEncode({
                    status = "error",
                    detailCode = "result_too_large",
                    message = "The client tool result exceeded the response size limit.",
                    action = action_2,
                }),
            }, true
        end

        return {text = err}, false
    end,
    formatRejectionContent = function(a1, a2)
        -- Line: 265
        -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), monetizationClientTool (val), HttpService (val)
        -- types: a1: string, a2: string?
        if FFlagCreatorAgentChatMonetizationToolHelpers then
            return monetizationClientTool.formatRejectionContent(a1, a2)
        end

        return {
            text = HttpService:JSONEncode({
                status = "cancelled",
                accepted = false,
                message = "The creator declined the change.",
                action = a1,
                feedbackText = a2,
            }),
        }
    end,
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioManageMonetizationTool
-- Decompile time: 12.67 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
require(script.Parent.types)

local monetizationClientTool = require(script.Parent.monetizationClientTool)
local FFlagCreatorAgentChatMonetizationOneConsent = require(script.Parent.FFlagCreatorAgentChatMonetizationOneConsent)
local FFlagBuildExperienceRemoveDevProductPriceCap = (require(Parent.SharedFlags)).FFlagBuildExperienceRemoveDevProductPriceCap
local FFlagBuildExperienceGamePassRemoveFromInventory = require(Parent.SharedFlags).FFlagBuildExperienceGamePassRemoveFromInventory
local StudioManageDevProductTool = require(script.Parent.StudioManageDevProductTool)
local StudioManageGamePassTool = require(script.Parent.StudioManageGamePassTool)
local StudioManageSubscriptionTool = require(script.Parent.StudioManageSubscriptionTool)
local TOOL_NAME = StudioManageDevProductTool.TOOL_NAME
local MAXIMUM_SAFE_INTEGER = monetizationClientTool.MAXIMUM_SAFE_INTEGER
local u52 = "Per-kind ranges are checked on the client: developerProduct "
    .. (if not FFlagBuildExperienceRemoveDevProductPriceCap then "1 through 100" else "at least 1")
        .. ", gamePass 1 through 999,999,999, subscription at least 49."
local u57 = {developerproduct = "developerProduct", gamepass = "gamePass", subscription = "subscription"}
local u58 = {developerProduct = "productId", gamePass = "gamePassId", subscription = "subscriptionId"}
local u59 = {
    developerProduct = {"gamePassId", "subscriptionId", "productType", "cancelRenewals", "createAndGoLive"},
    gamePass = {"productId", "subscriptionId", "productType", "cancelRenewals"},
    subscription = {"productId", "gamePassId"},
}

local function resolveKind(a1) -- Line: 79; upvalues: u57 (val)
    if typeof(a1) == "table" and typeof(a1.kind) == "string" then
        return u57[string.lower(a1.kind)]
    end

    return nil
end

local function describeKindError(a1) -- Line: 86
    if typeof(a1) == "table" and a1.kind ~= nil then
        return ("Unsupported kind '%s'. Use developerProduct, gamePass or subscription."):format((tostring(a1.kind)))
    end

    return "kind is required: developerProduct, gamePass or subscription."
end

local function findCrossKindError(a1, a2)
    -- Line: 94
    -- upvalues: u59 (val), u58 (val), FFlagBuildExperienceGamePassRemoveFromInventory (val)
    -- types: a2: string
    local v1

    for i, j in u59[a2] do
        if a1[j] ~= nil then
            v1 = u58[a2]

            if string.sub(j, -2) == "Id" then
                return (("%s does not apply to kind=%s. Use %s."):format(j, a2, v1))
            end

            return (("%s does not apply to kind=%s."):format(j, a2))
        end
    end

    if a2 ~= "subscription"
        and typeof(a1.action) == "string"
        and string.lower(a1.action) == "delete" then
        return "delete is only supported for kind=subscription."
    end

    if FFlagBuildExperienceGamePassRemoveFromInventory
        and a2 ~= "gamePass"
        and typeof(a1.action) == "string"
        and string.lower(a1.action) == "removefrominventory" then
        return "removeFromInventory is only supported for kind=gamePass."
    end

    return nil
end

local u83 = {}

function u83.developerProduct(a1) -- Line: 169; upvalues: StudioManageDevProductTool (val)
    return (StudioManageDevProductTool.parseManageDevProductInput(a1)), nil
end

function u83.gamePass(a1) -- Line: 175; upvalues: StudioManageGamePassTool (val)
    return StudioManageGamePassTool.parseInput(a1, true)
end

u83.subscription = StudioManageSubscriptionTool.parseInput

local function withLegacyKind(a1) -- Line: 182
    if typeof(a1) ~= "table" then
        return a1
    end

    local v1 = table.clone(a1)
    v1.kind = "developerProduct"

    return v1
end

return {
    TOOL_NAME = "manage_monetization",
    KINDS = {"developerProduct", "gamePass", "subscription"},
    resolveKind = resolveKind,
    createLocalToolDefinition = function(a1)
        -- Line: 117
        -- upvalues: FFlagBuildExperienceGamePassRemoveFromInventory (val), MAXIMUM_SAFE_INTEGER (val), u52 (val)
        -- upvalues: FFlagCreatorAgentChatMonetizationOneConsent (val)
        -- types: a1: table
        local v1 = {}

        for i, j in a1 do
            v1[j] = true
        end

        local v2 = true

        if v1.gamePass ~= true then
            v2 = v1.subscription == true
        end

        local v3 = {"create", "list", "update", "activate", "deactivate"}

        if v1.subscription then
            table.insert(v3, "delete")
        end

        if FFlagBuildExperienceGamePassRemoveFromInventory and v1.gamePass then
            table.insert(v3, "removeFromInventory")
        end

        local v4 = {name = "manage_monetization"}
        local v5 = {type = "object", additionalProperties = false, required = {"kind", "action"}}
        local v6 = {kind = {type = "string", enum = a1}}
        v6.action = {type = "string", enum = v3}
        v6.name = {type = "string"}
        v6.description = {type = "string"}
        v6.priceInRobux = {type = "integer", minimum = 1, maximum = MAXIMUM_SAFE_INTEGER, description = u52}
        v6.productId = if not v1.developerProduct then nil else {type = "integer"}
        v6.gamePassId = if not v1.gamePass then
            nil
        else
            {type = "integer", minimum = 1, maximum = MAXIMUM_SAFE_INTEGER}
        v6.subscriptionId = if not v1.subscription then nil else {type = "string"}
        v6.productType = if not v1.subscription then
            nil
        else
            {type = "string", enum = {"consumable", "currency", "durable"}}
        v6.cancelRenewals = if not v1.subscription then nil else {type = "boolean"}
        v6.imageAssetId = {type = "integer", minimum = 1, maximum = MAXIMUM_SAFE_INTEGER}
        v6.createAndGoLive = if not FFlagCreatorAgentChatMonetizationOneConsent then
            nil
        else
            if not v2 then
                nil
            else
                {
                    type = "boolean",
                    description = "Only for create of a gamePass or subscription when the creator explicitly requests creation and going live in one approval. Creation stays off sale or inactive until a supported benefit is published and verified; custom or uncertain wiring stays off without another approval.",
                }
        v5.properties = v6
        v4.inputSchema = v5

        return v4
    end,
    forKind = function(a1, a2)
        -- Line: 195
        -- upvalues: u57 (val), monetizationClientTool (val), TOOL_NAME (val), describeKindError (val)
        -- upvalues: findCrossKindError (val), u83 (val), resolveKind (val)
        -- types: a1: string, a2: table?
        local function isKindEnabled(a1) -- Line: 196; upvalues: a2 (val); types: a1: string
            local v1 = true

            if a1 ~= "developerProduct" then
                v1 = true

                if a2 ~= nil then
                    v1 = a2[a1] == true
                end
            end

            return v1
        end

        local function ownsRequest(a1_2) -- Line: 200; upvalues: u57 (upval), a1 (val), a2 (val)
            local v1

            if (if typeof(a1_2) ~= "table" then
                nil
            else
                if typeof(a1_2.kind) == "string" then
                    u57[string.lower(a1_2.kind)]
                else
                    nil)
                == nil then
                return a1 == "developerProduct"
            end

            if v1 == a1 then
                return true
            end

            local v2 = false

            if a1 == "developerProduct" then
                local v3 = true

                if v1 ~= "developerProduct" then
                    v3 = true

                    if a2 ~= nil then
                        v3 = a2[v1] == true
                    end
                end

                v2 = not v3
            end

            return v2
        end

        local function findRequestInTurnState(a1_2, a2_2)
            -- Line: 210
            -- upvalues: monetizationClientTool (upval), a1 (val), TOOL_NAME (upval), u57 (upval), a2 (val)
            -- types: a2_2: table?
            local v1, v2, v3, v4, v5, v6, v7, v8, v9
            local v10 = if a2_2 == nil then {} else table.clone(a2_2)
            local v11 = a1_2

            while true do
                v3, v4, v5, v6 = monetizationClientTool.findRequestInTurnState(v11, "manage_monetization", v10)

                if v3 == nil then
                    break
                end

                v8 = if typeof(v4) ~= "table" then
                    nil
                else
                    if typeof(v4.kind) == "string" then
                        u57[string.lower(v4.kind)]
                    else
                        nil

                if v8 == nil then
                    v7 = a1 == "developerProduct"
                elseif v8 ~= a1 then
                    v7 = false

                    if a1 == "developerProduct" then
                        v9 = true

                        if v8 ~= "developerProduct" then
                            v9 = true

                            if a2 ~= nil then
                                v9 = a2[v8] == true
                            end
                        end

                        v7 = not v9
                    end
                else
                    v7 = true
                end

                if v7 then
                    return v3, v4, v5, v6
                end

                v10[v3] = true
            end

            if a1 ~= "developerProduct" then
                return nil, nil, nil, nil
            end

            v7, v8, v9, v1 = monetizationClientTool.findRequestInTurnState(v11, TOOL_NAME, v10)

            if v7 == nil then
                return nil, nil, nil, nil
            end

            if typeof(v8) == "table" then
                local v12 = table.clone(v8)
                v12.kind = "developerProduct"
                v2 = v12
            else
                v2 = v8
            end

            return v7, v2, v9, v1
        end

        local function parseInput(a1_2)
            -- Line: 239
            -- upvalues: u57 (upval), describeKindError (upval), a1 (val), findCrossKindError (upval), u83 (upval)
            local v1

            if (if typeof(a1_2) ~= "table" then
                nil
            else
                if typeof(a1_2.kind) == "string" then
                    u57[string.lower(a1_2.kind)]
                else
                    nil)
                == nil then
                return nil, describeKindError(a1_2)
            end

            if v1 ~= a1 then
                return nil, (("kind=%s is not available in this session."):format(v1)), "kind_unavailable"
            end

            local v2 = findCrossKindError(a1_2, a1)

            if v2 ~= nil then
                return nil, v2
            end

            local v3 = table.clone(a1_2)
            v3.kind = nil

            return u83[a1](v3)
        end

        return {
            TOOL_NAME = "manage_monetization",
            KIND = a1,
            findRequestInTurnState = findRequestInTurnState,
            parseInput = parseInput,
            getActionKind = monetizationClientTool.getActionKind,
            formatResultContent = function(a1_2) -- Line: 255; upvalues: a1 (val), monetizationClientTool (upval)
                if typeof(a1_2) == "table" and a1_2.kind == nil then
                    a1_2 = table.clone(a1_2)
                    a1_2.kind = a1
                end

                return monetizationClientTool.formatResultContent(a1_2)
            end,
            formatRejectionContent = function(a1_2, a2)
                -- Line: 270
                -- upvalues: monetizationClientTool (upval), a1 (val)
                -- types: a1_2: string, a2: string?
                return monetizationClientTool.formatRejectionContent(a1_2, a2, a1)
            end,
            findManageDevProductRequestInTurnState = findRequestInTurnState,
            parseManageDevProductInput = parseInput,
            resolveRequestKind = resolveKind,
        }
    end,
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioManageSubscriptionTool
-- Decompile time: 9.87 ms

require(script.Parent.types)

local monetizationClientTool = require(script.Parent.monetizationClientTool)
local FFlagCreatorAgentChatMonetizationOneConsent = require(script.Parent.FFlagCreatorAgentChatMonetizationOneConsent)
local u15 = {"create", "list", "update", "activate", "deactivate", "delete"}
local MAXIMUM_SAFE_INTEGER = monetizationClientTool.MAXIMUM_SAFE_INTEGER
local u23 = {"consumable", "currency", "durable"}

local function hasRequiredCreateFields(a1) -- Line: 29; types: a1: table
    local v1 = false

    if a1.name ~= nil then
        v1 = false

        if a1.name ~= "" then
            v1 = false

            if a1.productType ~= nil then
                v1 = a1.priceInRobux ~= nil
            end
        end
    end

    return v1
end

return {
    TOOL_NAME = "manage_subscription",
    LOCAL_TOOL_DEFINITION = {
        name = "manage_subscription",
        inputSchema = {
            type = "object",
            additionalProperties = false,
            required = {"action"},
            properties = {
                action = {type = "string", enum = u15},
                name = {type = "string"},
                description = {type = "string"},
                productType = {type = "string", enum = u23},
                priceInRobux = {type = "integer", minimum = 49, maximum = MAXIMUM_SAFE_INTEGER},
                subscriptionId = {type = "string"},
                cancelRenewals = {type = "boolean"},
                imageAssetId = {type = "integer", minimum = 1, maximum = MAXIMUM_SAFE_INTEGER},
                createAndGoLive = if not FFlagCreatorAgentChatMonetizationOneConsent then
                    nil
                else
                    {
                        type = "boolean",
                        description = "Only for create when the creator explicitly requests creation and activation in one approval. Creation stays inactive until a supported benefit is published and verified; custom or uncertain wiring stays inactive without another approval.",
                    },
            },
        },
    },
    findRequestInTurnState = monetizationClientTool.createRequestFinder("manage_subscription"),
    parseInput = function(a1)
        -- Line: 62
        -- upvalues: monetizationClientTool (val), u15 (val), MAXIMUM_SAFE_INTEGER (val), u23 (val)
        -- upvalues: FFlagCreatorAgentChatMonetizationOneConsent (val)
        local subscriptionId, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
        local dispatch = 0

        while true do
            if dispatch < 34 then
                if dispatch < 17 then
                    if dispatch < 8 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if not (dispatch < 1) then
                                    return nil, v3
                                end

                                v1, v3 = monetizationClientTool.parseAction(a1, u15)
                                dispatch = if v1 ~= nil then 2 else 1
                            else
                                if not (dispatch < 3) then
                                    return nil, v4
                                end

                                v4 = monetizationClientTool.checkStringFields(
                                    a1,
                                    {"name", "description", "productType", "subscriptionId"}
                                )
                                dispatch = if v4 == nil then 4 else 3
                            end
                        elseif dispatch < 6 then
                            dispatch = if dispatch < 5 then
                                if a1.cancelRenewals == nil then 7 else 5
                            else
                                if typeof(a1.cancelRenewals) == "boolean" then 7 else 6
                        elseif dispatch < 7 then
                            return nil, "cancelRenewals must be a boolean."
                        else
                            v5, v6 = monetizationClientTool.parsePrice(a1.priceInRobux, 49, MAXIMUM_SAFE_INTEGER)
                            dispatch = if v6 == nil then 9 else 8
                        end
                    elseif dispatch < 12 then
                        if dispatch < 10 then
                            if dispatch < 9 then
                                return nil, v6
                            else
                                dispatch = if a1.productType == nil then 11 else 10
                            end
                        else
                            v7 = if dispatch < 11 then string.lower(a1.productType) else nil
                            dispatch = 12
                        end
                    elseif dispatch < 14 then
                        dispatch = if dispatch < 13 then
                            if v7 == nil then 15 else 13
                        else
                            if table.find(u23, v7) then 15 else 14
                    elseif dispatch < 15 then
                        return nil, "productType must be consumable, currency or durable."
                    elseif dispatch < 16 then
                        v8 = {
                            action = v1,
                            name = a1.name,
                            description = a1.description,
                            productType = v7,
                            priceInRobux = v5,
                        }
                        dispatch = if a1.subscriptionId == "" then 17 else 16
                    else
                        subscriptionId = a1.subscriptionId
                        dispatch = 18
                    end
                elseif dispatch < 25 then
                    if dispatch < 21 then
                        if not (dispatch < 19) then
                            if not (dispatch < 20) then
                                return nil,
                                    ("imageAssetId must be a positive integer no greater than %.0f."):format(MAXIMUM_SAFE_INTEGER)
                            end

                            dispatch = if v8.imageAssetId ~= nil then 21 else 20
                        elseif dispatch < 18 then
                            subscriptionId = nil
                            dispatch = 18
                        else
                            v8.subscriptionId = subscriptionId
                            v8.cancelRenewals = a1.cancelRenewals
                            v8.imageAssetId = monetizationClientTool.parsePositiveSafeInteger(a1.imageAssetId)
                            dispatch = if a1.imageAssetId == nil then 21 else 19
                        end
                    elseif dispatch < 23 then
                        dispatch = if dispatch < 22 then
                            if a1.createAndGoLive == nil then 24 else 22
                        else
                            if FFlagCreatorAgentChatMonetizationOneConsent then 24 else 23
                    elseif dispatch < 24 then
                        return nil, "createAndGoLive is unavailable."
                    else
                        v9, v10 = monetizationClientTool.parseCreateAndGoLive(a1.createAndGoLive, v1)
                        dispatch = if v10 == nil then 26 else 25
                    end
                elseif dispatch < 29 then
                    if not (dispatch < 27) then
                        dispatch = if dispatch < 28 then
                            if v1 ~= "list" then 30 else 28
                        else
                            if a1.subscriptionId == nil then 30 else 29
                    elseif dispatch < 26 then
                        return nil, v10
                    else
                        v8.createAndGoLive = v9
                        dispatch = if v1 == "create" then 28 else 27
                    end
                elseif not (dispatch < 31) then
                    dispatch = if dispatch < 32 then
                        if v1 == "update" then 36 else 32
                    else
                        if dispatch < 33 then
                            if a1.description ~= nil then 35 else 33
                        else
                            if a1.priceInRobux ~= nil then 35 else 34
                elseif dispatch < 30 then
                    return nil, "subscriptionId is only used to update, activate, deactivate or delete a subscription."
                else
                    dispatch = if v1 == "create" then 36 else 31
                end
            elseif dispatch < 51 then
                if dispatch < 42 then
                    if dispatch < 38 then
                        if dispatch < 36 then
                            if not (dispatch < 35) then
                                return nil,
                                    "Only create and update can set a subscription description, priceInRobux or imageAssetId."
                            end

                            dispatch = if a1.imageAssetId == nil then 36 else 35
                        else
                            dispatch = if dispatch < 37 then
                                if v1 == "create" then 41 else 37
                            else
                                if v1 == "update" then 41 else 38
                        end
                    elseif dispatch < 40 then
                        dispatch = if dispatch < 39 then
                            if a1.name ~= nil then 40 else 39
                        else
                            if a1.productType == nil then 41 else 40
                    elseif dispatch < 41 then
                        return nil, "A subscription name and productType are only used on create."
                    else
                        dispatch = if v1 == "deactivate" then 44 else 42
                    end
                elseif dispatch < 46 then
                    if dispatch < 44 then
                        if not (dispatch < 43) then
                            return nil, "cancelRenewals is only used on deactivate."
                        end

                        dispatch = if a1.cancelRenewals == nil then 44 else 43
                    elseif dispatch < 45 then
                        dispatch = if v1 ~= "create" then 54 else 45
                    else
                        v2 = false
                        dispatch = if v8.name == nil then 51 else 46
                    end
                elseif dispatch < 48 then
                    if dispatch < 47 then
                        v2 = false
                        dispatch = if v8.name == "" then 51 else 47
                    else
                        v2 = false
                        dispatch = if v8.productType == nil then 51 else 48
                    end
                elseif dispatch < 49 then
                    dispatch = if v8.priceInRobux ~= nil then 50 else 49
                else
                    v2 = not (dispatch < 50)
                    dispatch = 51
                end
            elseif dispatch < 61 then
                if dispatch < 56 then
                    if dispatch < 54 then
                        if not (dispatch < 52) then
                            return nil, "A name, productType and priceInRobux are required to create a subscription."
                        end

                        dispatch = if v2 then 70 else 52
                    else
                        dispatch = if dispatch < 55 then
                            if v1 == "list" then 57 else 55
                        else
                            if v8.subscriptionId ~= nil then 57 else 56
                    end
                elseif dispatch < 58 then
                    if dispatch < 57 then
                        return nil, "A subscriptionId is required for this action."
                    else
                        dispatch = if v1 ~= "update" then 67 else 58
                    end
                elseif dispatch < 59 then
                    dispatch = if v8.name == nil then 60 else 59
                elseif dispatch < 60 then
                    return nil, "A subscription's name can't be changed after it is created."
                else
                    dispatch = if v8.productType == nil then 62 else 61
                end
            elseif dispatch < 65 then
                if not (dispatch < 63) then
                    dispatch = if dispatch < 64 then
                        if v8.priceInRobux ~= nil then 70 else 64
                    else
                        if v8.imageAssetId ~= nil then 70 else 65
                elseif dispatch < 62 then
                    return nil, "A subscription's product type can't be changed after it is created."
                else
                    dispatch = if v8.description ~= nil then 70 else 63
                end
            elseif not (dispatch < 68) then
                if not (dispatch < 69) then
                    if not (dispatch < 70) then
                        return v8, nil
                    end

                    return nil, "cancelRenewals is required: ask the creator whether current subscribers keep renewing."
                end

                dispatch = if v8.cancelRenewals ~= nil then 70 else 69
            elseif dispatch < 67 then
                return nil, "An update needs a description, priceInRobux or imageAssetId."
            else
                dispatch = if v1 ~= "deactivate" then 70 else 68
            end
        end
    end,
    getActionKind = monetizationClientTool.getActionKind,
    formatResultContent = monetizationClientTool.formatResultContent,
    formatRejectionContent = monetizationClientTool.formatRejectionContent,
}
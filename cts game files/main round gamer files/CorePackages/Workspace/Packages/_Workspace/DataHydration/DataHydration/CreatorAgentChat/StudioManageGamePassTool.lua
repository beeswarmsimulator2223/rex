-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.StudioManageGamePassTool
-- Decompile time: 5.48 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(script.Parent.types)

local monetizationClientTool = require(script.Parent.monetizationClientTool)
local FFlagCreatorAgentChatMonetizationOneConsent = require(script.Parent.FFlagCreatorAgentChatMonetizationOneConsent)
local FFlagBuildExperienceGamePassRemoveFromInventory = require(Parent.SharedFlags).FFlagBuildExperienceGamePassRemoveFromInventory
local u25 = {"create", "list", "update", "activate", "deactivate"}
local u38 = if not FFlagBuildExperienceGamePassRemoveFromInventory then
    u25
else
    {"create", "list", "update", "activate", "deactivate", "removeFromInventory"}
local MAXIMUM_SAFE_INTEGER = monetizationClientTool.MAXIMUM_SAFE_INTEGER

return {
    TOOL_NAME = "manage_game_pass",
    LOCAL_TOOL_DEFINITION = {
        name = "manage_game_pass",
        inputSchema = {
            type = "object",
            additionalProperties = false,
            required = {"action"},
            properties = {
                action = {type = "string", enum = u25},
                name = {type = "string"},
                description = {type = "string"},
                priceInRobux = {type = "integer", minimum = 1, maximum = 999999999},
                gamePassId = {type = "integer", minimum = 1, maximum = MAXIMUM_SAFE_INTEGER},
                createAndGoLive = if not FFlagCreatorAgentChatMonetizationOneConsent then
                    nil
                else
                    {
                        type = "boolean",
                        description = "Only for create when the creator explicitly requests creation and sale in one approval. Creation stays off sale until a supported benefit is published and verified; custom or uncertain wiring stays off sale without another approval.",
                    },
            },
        },
    },
    findRequestInTurnState = monetizationClientTool.createRequestFinder("manage_game_pass"),
    parseInput = function(a1, a2)
        -- Line: 61
        -- upvalues: monetizationClientTool (val), u38 (val), u25 (val), MAXIMUM_SAFE_INTEGER (val)
        -- upvalues: FFlagCreatorAgentChatMonetizationOneConsent (val)
        -- upvalues: FFlagBuildExperienceGamePassRemoveFromInventory (val)
        -- types: a2: boolean?
        local v1
        local v2, v3 = monetizationClientTool.parseAction(a1, if not a2 then u25 else u38)

        if v2 == nil then
            return nil, v3
        end

        local v4 = monetizationClientTool.checkStringFields(
            a1,
            {"name", "description"}
        )

        if v4 ~= nil then
            return nil, v4
        end

        local v5, v6 = monetizationClientTool.parsePrice(a1.priceInRobux, 1, 999999999)

        if v6 ~= nil then
            return nil, v6
        end

        local v7 = {
            action = v2,
            name = a1.name,
            description = a1.description,
            priceInRobux = v5,
            gamePassId = monetizationClientTool.parsePositiveSafeInteger(a1.gamePassId),
        }

        if a1.gamePassId ~= nil and v7.gamePassId == nil then
            return nil, ("gamePassId must be a positive integer no greater than %.0f."):format(MAXIMUM_SAFE_INTEGER)
        end

        if a2 then
            v7.imageAssetId = monetizationClientTool.parsePositiveSafeInteger(a1.imageAssetId)

            if a1.imageAssetId ~= nil and v7.imageAssetId == nil then
                return nil,
                    ("imageAssetId must be a positive integer no greater than %.0f."):format(MAXIMUM_SAFE_INTEGER)
            end
        end

        if a1.createAndGoLive ~= nil and not FFlagCreatorAgentChatMonetizationOneConsent then
            return nil, "createAndGoLive is unavailable."
        end

        local v8, v9 = monetizationClientTool.parseCreateAndGoLive(a1.createAndGoLive, v2)

        if v9 ~= nil then
            return nil, v9
        end

        v7.createAndGoLive = v8

        if v2 ~= "create" and v2 ~= "list" then
            if v2 ~= "create" and v2 ~= "update" then
                if a1.name == nil
                    and a1.description == nil
                    and a1.priceInRobux == nil
                    and v7.imageAssetId == nil then
                    if v2 == "create" then
                        if v7.name ~= nil and v7.name ~= "" and v7.priceInRobux ~= nil then
                            return v7, nil
                        end

                        return nil, "A name and priceInRobux are required to create a game pass."
                    end

                    if v2 ~= "list" and v7.gamePassId == nil then
                        return nil, "A gamePassId is required for this action."
                    end

                    if v2 == "update"
                        and v7.name == nil
                        and v7.description == nil
                        and v7.priceInRobux == nil
                        and v7.imageAssetId == nil then
                        v1 = nil

                        if a2 then
                            return v1, "An update needs a name, description, priceInRobux or imageAssetId."
                        end

                        return v1, "An update needs a name, description or priceInRobux."
                    end

                    if v2 == "update" and v7.name == "" then
                        return nil, "A game pass name cannot be empty."
                    end

                    return v7, nil
                end

                v1 = nil

                if a2 then
                    return v1,
                        "Only create and update can set a game pass name, description, priceInRobux or imageAssetId."
                end

                return v1, "Only create and update can set a game pass name, description or priceInRobux."
            end

            if v2 == "create" then
                if v7.name ~= nil and v7.name ~= "" and v7.priceInRobux ~= nil then
                    return v7, nil
                end

                return nil, "A name and priceInRobux are required to create a game pass."
            end

            if v2 ~= "list" and v7.gamePassId == nil then
                return nil, "A gamePassId is required for this action."
            end

            if v2 == "update"
                and v7.name == nil
                and v7.description == nil
                and v7.priceInRobux == nil
                and v7.imageAssetId == nil then
                v1 = nil

                if a2 then
                    return v1, "An update needs a name, description, priceInRobux or imageAssetId."
                end

                return v1, "An update needs a name, description or priceInRobux."
            end

            if v2 == "update" and v7.name == "" then
                return nil, "A game pass name cannot be empty."
            end

            return v7, nil
        end

        if a1.gamePassId ~= nil then
            v1 = nil

            if FFlagBuildExperienceGamePassRemoveFromInventory and a2 then
                return v1, "gamePassId is only used to update, activate, deactivate or removeFromInventory a game pass."
            end

            return v1, "gamePassId is only used to update, activate or deactivate a game pass."
        end

        if v2 ~= "create" and v2 ~= "update" then
            if a1.name == nil
                and a1.description == nil
                and a1.priceInRobux == nil
                and v7.imageAssetId == nil then
                if v2 == "create" then
                    if v7.name ~= nil and v7.name ~= "" and v7.priceInRobux ~= nil then
                        return v7, nil
                    end

                    return nil, "A name and priceInRobux are required to create a game pass."
                end

                if v2 ~= "list" and v7.gamePassId == nil then
                    return nil, "A gamePassId is required for this action."
                end

                if v2 == "update"
                    and v7.name == nil
                    and v7.description == nil
                    and v7.priceInRobux == nil
                    and v7.imageAssetId == nil then
                    v1 = nil

                    if a2 then
                        return v1, "An update needs a name, description, priceInRobux or imageAssetId."
                    end

                    return v1, "An update needs a name, description or priceInRobux."
                end

                if v2 == "update" and v7.name == "" then
                    return nil, "A game pass name cannot be empty."
                end

                return v7, nil
            end

            v1 = nil

            if a2 then
                return v1, "Only create and update can set a game pass name, description, priceInRobux or imageAssetId."
            end

            return v1, "Only create and update can set a game pass name, description or priceInRobux."
        end

        if v2 == "create" then
            if v7.name ~= nil and v7.name ~= "" and v7.priceInRobux ~= nil then
                return v7, nil
            end

            return nil, "A name and priceInRobux are required to create a game pass."
        end

        if v2 ~= "list" and v7.gamePassId == nil then
            return nil, "A gamePassId is required for this action."
        end

        if v2 == "update"
            and v7.name == nil
            and v7.description == nil
            and v7.priceInRobux == nil
            and v7.imageAssetId == nil then
            v1 = nil

            if a2 then
                return v1, "An update needs a name, description, priceInRobux or imageAssetId."
            end

            return v1, "An update needs a name, description or priceInRobux."
        end

        if v2 == "update" and v7.name == "" then
            return nil, "A game pass name cannot be empty."
        end

        return v7, nil
    end,
    getActionKind = monetizationClientTool.getActionKind,
    formatResultContent = monetizationClientTool.formatResultContent,
    formatRejectionContent = monetizationClientTool.formatRejectionContent,
}
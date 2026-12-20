-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AgentCard.devProductSummary
-- Decompile time: 18.52 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Localization = require(Parent.Localization)

require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
require(BuildExperience.Components.Chat.activityLabelHelpers)

local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagCreatorAgentChatMonetizationToolHelpers = require(BuildExperience.Flags.FFlagCreatorAgentChatMonetizationToolHelpers)
local FFlagBuildExperienceMonetizationCardFixes = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationCardFixes)
local LocalizationService = game:GetService("LocalizationService")
local NumberLocalization = Localization.NumberLocalization
local u39 = {
    title = LocalizationStrings.AGENT_DEV_PRODUCT_TITLE,
    create = LocalizationStrings.AGENT_DEV_PRODUCT_CREATE,
    update = LocalizationStrings.AGENT_DEV_PRODUCT_UPDATE,
    activate = LocalizationStrings.AGENT_DEV_PRODUCT_ACTIVATE,
    deactivate = LocalizationStrings.AGENT_DEV_PRODUCT_DEACTIVATE,
}
local u45 = {}
u45.gamePass = {
    title = LocalizationStrings.AGENT_GAME_PASS_TITLE,
    create = LocalizationStrings.AGENT_GAME_PASS_CREATE,
    update = LocalizationStrings.AGENT_GAME_PASS_UPDATE,
    activate = LocalizationStrings.AGENT_GAME_PASS_ACTIVATE,
    deactivate = LocalizationStrings.AGENT_GAME_PASS_DEACTIVATE,
    removeFromInventory = LocalizationStrings.AGENT_GAME_PASS_REMOVE_FROM_INVENTORY,
}
u45.subscription = {
    title = LocalizationStrings.AGENT_SUBSCRIPTION_TITLE,
    create = LocalizationStrings.AGENT_SUBSCRIPTION_CREATE,
    update = LocalizationStrings.AGENT_SUBSCRIPTION_UPDATE,
    activate = LocalizationStrings.AGENT_SUBSCRIPTION_ACTIVATE,
    deactivate = LocalizationStrings.AGENT_SUBSCRIPTION_DEACTIVATE,
    deactivateCancelRenewals = LocalizationStrings.AGENT_SUBSCRIPTION_DEACTIVATE_CANCEL_RENEWALS,
    delete = LocalizationStrings.AGENT_SUBSCRIPTION_DELETE,
}
local u61 = {
    consumable = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_CONSUMABLE,
    currency = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_CURRENCY,
    durable = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_DURABLE,
}

local function idActionKey(a1, a2) -- Line: 74; types: a1: table, a2: table
    if a2.action ~= "create" and a2.action ~= "update" and a2.action ~= "title" then
        if a2.action == "deactivate"
            and a2.cancelRenewals == true
            and a1.deactivateCancelRenewals ~= nil then
            return a1.deactivateCancelRenewals
        end

        return a1[a2.action]
    end

    return nil
end

local function itemIdText(a1) -- Line: 84; types: a1: table
    return a1.itemId or tostring(a1.productId)
end

local function formatSummary(a1, a2, a3) -- Line: 90; types: a2: string, a3: table
    return a1:Format(a2, a3)
end

local function formatPrice(a1)
    -- Line: 94
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(tostring(a1), LocalizationService.RobloxLocaleId)
end

local function kindText(a1, a2)
    -- Line: 98
    -- upvalues: formatSummary (val), LocalizationStrings (val), u45 (val), u39 (val)
    -- types: a1: table
    return formatSummary(
        a2,
        LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE,
        {
            PRODUCT_TYPE = a2:Format(
                (not (a1.itemKind == nil) and u45[a1.itemKind] or u39).title,
                {}
            ),
        }
    )
end

local function appendSubscriptionProductType(a1, a2, a3)
    -- Line: 116
    -- upvalues: u61 (val), formatSummary (val), LocalizationStrings (val)
    -- types: a1: table, a2: table
    if a2.itemKind == "subscription" and a2.productType ~= nil then
        local v1 = u61[a2.productType]

        if v1 == nil then
            return
        end

        table.insert(
            a1,
            (formatSummary(
                a3,
                LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE,
                {
                    PRODUCT_TYPE = a3:Format(
                        v1,
                        {}
                    ),
                }
            ))
        )
    end
end

local function devProductSummaryText(a1, a2, a3, a4)
    -- Line: 132
    -- upvalues: NumberLocalization (val), LocalizationService (val), FFlagBuildExperienceMonetizationNativeUI (val)
    -- upvalues: LocalizationStrings (val), FFlagBuildExperienceMonetizationCardFixes (val), kindText (val)
    -- upvalues: formatSummary (val)
    -- types: a1: table, a3: string, a4: string
    local v1
    local action = a1.action

    if action == "create" then
        local v2
        local v3 = a1.name or a3
        v1 = if a1.priceInRobux == nil then
            a4
        else
            NumberLocalization.localize(tostring(a1.priceInRobux), LocalizationService.RobloxLocaleId)

        if FFlagBuildExperienceMonetizationNativeUI then
            v2 = a2:Format(
                LocalizationStrings.AGENT_DEV_PRODUCT_PRICE,
                {PRICE = v1}
            )

            if FFlagBuildExperienceMonetizationCardFixes then
                return (("%*\n%*"):format(v2, (kindText(a1, a2))))
            end

            return v2
        end

        v2 = {
            formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_CREATE,
                {NAME = v3, PRICE = v1}
            ),
        }

        if a1.description ~= nil then
            table.insert(
                v2,
                (formatSummary(
                    a2,
                    LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION,
                    {DESCRIPTION = a1.description}
                ))
            )
        end

        return table.concat(v2, "\n")
    end

    if action ~= "update" then
        if action == "activate" then
            return formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_ACTIVATE,
                {PRODUCT_ID = tostring(a1.productId)}
            )
        end

        if action == "deactivate" then
            return formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_DEACTIVATE,
                {PRODUCT_ID = tostring(a1.productId)}
            )
        end

        return formatSummary(
            a2,
            LocalizationStrings.AGENT_DEV_PRODUCT_MANAGE,
            {}
        )
    end

    v1 = {
        formatSummary(
            a2,
            LocalizationStrings.AGENT_DEV_PRODUCT_UPDATE,
            {PRODUCT_ID = tostring(a1.productId)}
        ),
    }

    if a1.name ~= nil then
        table.insert(
            v1,
            (formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_NAME,
                {NAME = a1.name}
            ))
        )
    end

    if a1.description ~= nil then
        table.insert(
            v1,
            (formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION,
                {DESCRIPTION = a1.description}
            ))
        )
    end

    if a1.priceInRobux ~= nil then
        table.insert(
            v1,
            (formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_PRICE,
                {
                    PRICE = NumberLocalization.localize(tostring(a1.priceInRobux), LocalizationService.RobloxLocaleId),
                }
            ))
        )
    end

    return table.concat(v1, "\n")
end

local function itemSummaryText(a1, a2, a3, a4)
    -- Line: 218
    -- upvalues: u45 (val), u39 (val), NumberLocalization (val), LocalizationService (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), formatSummary (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildExperienceMonetizationCardFixes (val), kindText (val), appendSubscriptionProductType (val)
    -- types: a1: table, a3: string, a4: string
    local v1, v2
    local action = a1.action
    local v3 = not (a1.itemKind == nil) and u45[a1.itemKind] or u39

    if action == "create" then
        v2 = a1.name or a3
        local v4 = if a1.priceInRobux == nil then
            a4
        else
            NumberLocalization.localize(tostring(a1.priceInRobux), LocalizationService.RobloxLocaleId)
        local v5 = if not FFlagBuildExperienceMonetizationNativeUI then
            {
                formatSummary(
                    a2,
                    v3.create,
                    {NAME = v2, PRICE = v4}
                ),
            }
        else
            {
                formatSummary(
                    a2,
                    LocalizationStrings.AGENT_DEV_PRODUCT_PRICE,
                    {PRICE = v4}
                ),
            }

        if FFlagBuildExperienceMonetizationCardFixes and FFlagBuildExperienceMonetizationNativeUI then
            table.insert(v5, (kindText(a1, a2)))
        end

        appendSubscriptionProductType(v5, a1, a2)

        if FFlagBuildExperienceMonetizationNativeUI then
            return table.concat(v5, "\n")
        end

        if a1.description ~= nil then
            table.insert(
                v5,
                (formatSummary(
                    a2,
                    LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION,
                    {DESCRIPTION = a1.description}
                ))
            )
        end

        return table.concat(v5, "\n")
    end

    if action ~= "update" then
        local deactivateCancelRenewals = if a1.action == "create" then
            nil
        else
            if a1.action == "update" then
                nil
            else
                if a1.action ~= "title" then
                    if a1.action ~= "deactivate" then
                        v3[a1.action]
                    else
                        if a1.cancelRenewals ~= true then
                            v3[a1.action]
                        else
                            if v3.deactivateCancelRenewals == nil then
                                v3[a1.action]
                            else
                                v3.deactivateCancelRenewals
                else
                    nil

        if deactivateCancelRenewals ~= nil then
            v1 = {}
            local itemId_2 = a1.itemId or tostring(a1.productId)
            v1.PRODUCT_ID = itemId_2

            return formatSummary(a2, deactivateCancelRenewals, v1)
        end

        return formatSummary(
            a2,
            LocalizationStrings.AGENT_DEV_PRODUCT_MANAGE,
            {}
        )
    end

    v2 = {}
    local update = v3.update
    v1 = {}
    local itemId = a1.itemId or tostring(a1.productId)
    v1.PRODUCT_ID = itemId
    v2[1] = formatSummary(a2, update, v1)

    if a1.name ~= nil then
        table.insert(
            v2,
            (formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_NAME,
                {NAME = a1.name}
            ))
        )
    end

    if a1.description ~= nil then
        table.insert(
            v2,
            (formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION,
                {DESCRIPTION = a1.description}
            ))
        )
    end

    if a1.priceInRobux ~= nil then
        table.insert(
            v2,
            (formatSummary(
                a2,
                LocalizationStrings.AGENT_DEV_PRODUCT_PRICE,
                {
                    PRICE = NumberLocalization.localize(tostring(a1.priceInRobux), LocalizationService.RobloxLocaleId),
                }
            ))
        )
    end

    return table.concat(v2, "\n")
end

return {
    summaryKeys = function(a1) -- Line: 70; upvalues: u45 (val), u39 (val); types: a1: table
        if a1.itemKind == nil then
            return u39
        end

        local v1 = u45[a1.itemKind]

        if not v1 then
            return u39
        end

        return v1
    end,
    createCardTitle = function(a1, a2, a3, a4)
        -- Line: 104
        -- upvalues: formatSummary (val), LocalizationStrings (val), NumberLocalization (val), LocalizationService (val)
        -- types: a1: table, a3: string, a4: string
        return formatSummary(
            a2,
            LocalizationStrings.AGENT_MONETIZATION_CREATE_TITLE,
            {
                NAME = a1.name or a3,
                PRICE = if a1.priceInRobux == nil then
                    a4
                else
                    NumberLocalization.localize(tostring(a1.priceInRobux), LocalizationService.RobloxLocaleId),
            }
        )
    end,
    summaryText = function(a1, a2, a3, a4)
        -- Line: 286
        -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), devProductSummaryText (val)
        -- upvalues: itemSummaryText (val)
        -- types: a1: table, a3: string, a4: string
        if not FFlagCreatorAgentChatMonetizationToolHelpers and a1.itemKind == nil then
            return devProductSummaryText(a1, a2, a3, a4)
        end

        return itemSummaryText(a1, a2, a3, a4)
    end,
    usesCreateCardLayout = function(a1)
        -- Line: 299
        -- upvalues: FFlagBuildExperienceMonetizationCardFixes (val), FFlagBuildExperienceMonetizationNativeUI (val)
        -- types: a1: table
        return FFlagBuildExperienceMonetizationCardFixes
            and FFlagBuildExperienceMonetizationNativeUI and a1.action == "create"
    end,
    cardText = function(a1, a2, a3, a4)
        -- Line: 306
        -- upvalues: FFlagBuildExperienceMonetizationCardFixes (val), FFlagBuildExperienceMonetizationNativeUI (val)
        -- upvalues: LocalizationStrings (val), NumberLocalization (val), LocalizationService (val)
        -- upvalues: FFlagCreatorAgentChatMonetizationToolHelpers (val), devProductSummaryText (val)
        -- upvalues: itemSummaryText (val)
        -- types: a1: table, a3: string, a4: string
        local v1 = FFlagBuildExperienceMonetizationCardFixes
            and FFlagBuildExperienceMonetizationNativeUI and a1.action == "create"

        if not v1 then
            v1 = if FFlagCreatorAgentChatMonetizationToolHelpers then
                itemSummaryText(a1, a2, a3, a4)
            else
                if a1.itemKind ~= nil then
                    itemSummaryText(a1, a2, a3, a4)
                else
                    devProductSummaryText(a1, a2, a3, a4)

            if FFlagBuildExperienceMonetizationNativeUI and a1.action == "create" then
                return (("%*\n%*"):format(a1.name or a3, v1))
            end

            return v1
        end

        v1 = a2:Format(
            LocalizationStrings.AGENT_MONETIZATION_CREATE_TITLE,
            {
                NAME = a1.name or a3,
                PRICE = if a1.priceInRobux == nil then
                    a4
                else
                    NumberLocalization.localize(tostring(a1.priceInRobux), LocalizationService.RobloxLocaleId),
            }
        )

        if a1.description ~= nil and a1.description ~= "" then
            return (("%*\n%*"):format(v1, a1.description))
        end

        return v1
    end,
}
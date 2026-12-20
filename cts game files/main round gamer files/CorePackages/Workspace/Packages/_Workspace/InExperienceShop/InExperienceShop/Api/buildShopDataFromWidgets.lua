-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.buildShopDataFromWidgets
-- Decompile time: 17.16 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagEnableBonusJwtInShop = SharedFlags.FFlagEnableBonusJwtInShop

require(script.Parent.multiGetProductInfo)

local parseGamePassTrialAvailabilities = require(script.Parent.parseGamePassTrialAvailabilities)
local shopItemMapping = require(script.Parent.shopItemMapping)
local robuxWidgetMapping = require(script.Parent.robuxWidgetMapping)
local hydrateRobuxBonusItems = require(script.Parent.hydrateRobuxBonusItems)
local toRobuxPackageItem = robuxWidgetMapping.toRobuxPackageItem
local appendBonusItemRequests = hydrateRobuxBonusItems.appendBonusItemRequests
local mergeBonusItemDetailsIntoSections = hydrateRobuxBonusItems.mergeBonusItemDetailsIntoSections
local makeRequestKey = shopItemMapping.makeRequestKey
local toShopItem = shopItemMapping.toShopItem
local logCounter = require(InExperienceShop.Internal.logCounter)
local ProductInfoFailedItemsCounter = require(InExperienceShop.Events.ProductInfoFailedItemsCounter)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagIdentifyTopPicksByCategoryType = require(InExperienceShop.Flags.FFlagIdentifyTopPicksByCategoryType)
local FFlagParseStableCategoryId = require(InExperienceShop.Flags.FFlagParseStableCategoryId)
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local u79 = game:DefineFastString("FreeTrialTopBarChipSettingName", "FreeTrialTopBarChip")

local function isNotificationSettingEnabled(a1) -- Line: 42
    if typeof(a1) == "boolean" then
        return a1
    end

    if typeof(a1) == "string" then
        return a1 == "true"
    end

    return false
end

local function readFreeTrialTopBarChipFromNotificationSettings(a1) -- Line: 52; upvalues: u79 (val)
    local isEnabled
    local notificationSettings = a1.notificationSettings

    if notificationSettings == nil then
        return false
    end

    for i, v in ipairs(notificationSettings) do
        if v.name == u79 then
            isEnabled = v.isEnabled

            if typeof(isEnabled) == "boolean" then
                return isEnabled
            end

            if typeof(isEnabled) == "string" then
                return isEnabled == "true"
            end

            return false
        end
    end

    return false
end

local u82 = {name = "CommonUI.Features.Label.Home", id = Constants.HOME_CATEGORY_ID}

return function(a1, a2)
    -- Line: 121
    -- upvalues: u82 (val), FFlagLuaAppEnableGamePassFreeTrials (val), parseGamePassTrialAvailabilities (val)
    -- upvalues: Constants (val), FFlagIdentifyTopPicksByCategoryType (val), FFlagParseStableCategoryId (val)
    -- upvalues: FFlagEnableInExperienceShop (val), FFlagEnableBonusJwtInShop (val), toRobuxPackageItem (val)
    -- upvalues: Promise (val), FFlagEnableExperienceShopGlobalIcon (val)
    -- upvalues: readFreeTrialTopBarChipFromNotificationSettings (val), appendBonusItemRequests (val)
    -- upvalues: makeRequestKey (val), toShopItem (val), logCounter (val), ProductInfoFailedItemsCounter (val)
    -- upvalues: mergeBonusItemDetailsIntoSections (val)
    -- types: a2: function?
    local Product, metadata_2, robuxPackages, type, v1, v2, v3, v4, v5, v6
    local u269 = {u82}
    local u273 = {}
    local u282 = {}
    local u290 = {}
    local u298 = {}
    local u306 = nil

    if FFlagLuaAppEnableGamePassFreeTrials and typeof(a1.gamePassTrialAvailabilities) == "table" then
        u306 = parseGamePassTrialAvailabilities(a1.gamePassTrialAvailabilities)
    end

    local v7 = a2

    for i, v in ipairs(a1.categories) do
        if not Constants.BLACKLISTED_CATEGORY_NAMES[string.lower(v.name)] then
            v1 = tostring(v.id)
            table.insert(
                u269,
                {id = v1, name = v.name}
            )

            v2 = #u273 + 1
            v3 = {id = v1, name = v.name}
            v3.items = {}
            metadata_2 = v.metadata

            if FFlagIdentifyTopPicksByCategoryType
                and metadata_2 ~= nil
                and metadata_2.categoryType ~= nil then
                v3.categoryType = metadata_2.categoryType
            end

            if FFlagParseStableCategoryId and metadata_2 ~= nil and metadata_2.categoryId ~= nil then
                v3.stableCategoryId = metadata_2.categoryId
            end

            if FFlagParseStableCategoryId and metadata_2 ~= nil and metadata_2.categoryGroup ~= nil then
                v3.categoryGroup = metadata_2.categoryGroup
            end

            if FFlagEnableInExperienceShop and metadata_2 ~= nil and metadata_2.paymentSessionId ~= nil then
                v3.paymentSessionId = metadata_2.paymentSessionId
            end

            if FFlagEnableBonusJwtInShop and metadata_2 ~= nil and metadata_2.bonusJwt ~= nil then
                v3.bonusJwt = metadata_2.bonusJwt
            end

            u273[v2] = v3
            v5 = 0

            for i2, i3 in ipairs(v.items) do
                type = i3.type

                if type == "Product" then
                    Product = Enum.InfoType.Product
                    v5 = v5 + 1
                    u298[v2] = true

                    table.insert(
                        u282,
                        {id = i3.id, infoType = Product}
                    )

                    table.insert(
                        u290,
                        {
                            categoryIndex = v2,
                            sectionId = v1,
                            itemType = type,
                            sectionItemIndex = v5,
                        }
                    )
                elseif type == "GamePass" then
                    Product = Enum.InfoType.GamePass
                    v5 = v5 + 1
                    u298[v2] = true

                    table.insert(
                        u282,
                        {id = i3.id, infoType = Product}
                    )

                    table.insert(
                        u290,
                        {
                            categoryIndex = v2,
                            sectionId = v1,
                            itemType = type,
                            sectionItemIndex = v5,
                        }
                    )
                elseif type == "Robux" and FFlagEnableInExperienceShop then
                    v6 = toRobuxPackageItem(i3)

                    if v6 ~= nil then
                        if v3.robuxPackages == nil then
                            v3.robuxPackages = {}
                        end

                        robuxPackages = v3.robuxPackages

                        if #robuxPackages == 0 then
                            v6.isPrimaryRobuxPackage = true
                        end

                        table.insert(robuxPackages, v6)
                    end
                end
            end
        end
    end

    local function filterOutput(a1)
        -- Line: 245
        -- upvalues: u298 (val), u269 (val), Constants (upval)
        -- types: a1: table
        local v1 = {}
        local v2 = {}

        for i, v in ipairs(a1) do
            if u298[i] or v.robuxPackages ~= nil and #v.robuxPackages > 0 then
                table.insert(v1, v)

                v2[v.id] = true
            end
        end

        local v3 = {}

        for i2, i3 in ipairs(u269) do
            if i3.id == Constants.HOME_CATEGORY_ID or v2[i3.id] then
                table.insert(v3, i3)
            end
        end

        return v3, v1
    end

    if v7 ~= nil then
        local u86 = #u282

        if FFlagEnableInExperienceShop then
            appendBonusItemRequests(u282, u273)
        end

        return ((v7(u282)):andThen(function(a1_2)
            -- Line: 292
            -- upvalues: makeRequestKey (upval), u86 (val), u282 (val), u290 (val), u273 (val), toShopItem (upval)
            -- upvalues: logCounter (upval), ProductInfoFailedItemsCounter (upval), FFlagEnableInExperienceShop (upval)
            -- upvalues: mergeBonusItemDetailsIntoSections (upval), filterOutput (val)
            -- upvalues: FFlagEnableExperienceShopGlobalIcon (upval), a1 (val)
            -- upvalues: readFreeTrialTopBarChipFromNotificationSettings (upval), u306 (ref)
            -- types: a1_2: table
            local v1, v2, v3, v4, v5
            local v6 = {}

            for i, v in ipairs(a1_2) do
                v6[makeRequestKey(v.request.id, v.request.infoType)] = v
            end

            local v7 = {}

            for i2 = 1, u86 do
                v2 = u282[i2]
                v3 = u290[i2]
                v4 = v6[makeRequestKey(v2.id, v2.infoType)]

                if v4 == nil then
                    table.insert(
                        v7,
                        {
                            id = v2.id,
                            infoType = v2.infoType,
                            itemType = v3.itemType,
                            sectionId = v3.sectionId,
                            originalIndex = v3.sectionItemIndex,
                        }
                    )
                elseif v4.ok then
                    v5 = u273[v3.categoryIndex]
                    v1 = toShopItem(v4.value, v3.itemType, v2.id)
                    v1.originalIndex = v3.sectionItemIndex

                    table.insert(v5.items, v1)
                else
                    table.insert(
                        v7,
                        {
                            id = v2.id,
                            infoType = v2.infoType,
                            itemType = v3.itemType,
                            sectionId = v3.sectionId,
                            originalIndex = v3.sectionItemIndex,
                        }
                    )
                end
            end

            if #v7 > 0 then
                logCounter(ProductInfoFailedItemsCounter, #v7)
            end

            local v8 = u273

            if FFlagEnableInExperienceShop then
                v8 = mergeBonusItemDetailsIntoSections(u273, a1_2)
            end

            local v9, v10 = filterOutput(v8)

            return {
                categories = v9,
                sections = v10,
                failedItems = v7,
                metadata = if not FFlagEnableExperienceShopGlobalIcon then nil else a1.metadata,
                notificationFreeTrialTopBarChip = readFreeTrialTopBarChipFromNotificationSettings(a1),
                gamePassTrialAvailabilities = u306,
            }
        end))
    end

    local v8 = table.create(#u282)

    for i4, j in ipairs(u282) do
        v3 = u290[i4]
        v4 = {
            id = j.id,
            infoType = j.infoType,
            itemType = v3.itemType,
            sectionId = v3.sectionId,
            originalIndex = v3.sectionItemIndex,
        }
        v8[i4] = v4
    end

    local v9, v10 = filterOutput(u273)

    return (Promise.resolve({
        categories = v9,
        sections = v10,
        failedItems = v8,
        metadata = if not FFlagEnableExperienceShopGlobalIcon then nil else a1.metadata,
        notificationFreeTrialTopBarChip = readFreeTrialTopBarChipFromNotificationSettings(a1),
        gamePassTrialAvailabilities = u306,
    }))
end
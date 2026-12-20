-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MonetizationPage.useMonetizationPageViewModel
-- Decompile time: 325.27 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(BuildExperience.Components.Chat.ChatComposer)
require(BuildExperience.Components.Chat.ChatActions)
require(BuildExperience.Chat.chatTypes)

local limitComposerText = require(BuildExperience.Chat.limitComposerText)
local useOnScreenKeyboardHeight = require(BuildExperience.utils.useOnScreenKeyboardHeight)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local GetBuildPromptDraftStore = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local formatError = require(BuildExperience.utils.formatError)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationMultiKind = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildExperienceSingleLineComposer = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local useDictationTelemetryGranularity = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local FFlagBuildChatLimitAndroidComposerText = require(BuildExperience.Flags.FFlagBuildChatLimitAndroidComposerText)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceMonetizationProductEditing = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationProductEditing)
local FFlagBuildExperienceMonetizationManageKinds = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationManageKinds)
local FFlagBuildExperienceMonetizationKindRegionalPricing = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationKindRegionalPricing)
local u107 = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationPageFixes)
    and FFlagBuildExperienceDeveloperProductContext
local FFlagBuildExperienceRemoveDevProductPriceCap = require(Parent.SharedFlags).FFlagBuildExperienceRemoveDevProductPriceCap

require(script.Parent.MonetizationPageView)

local getProductKindCapabilities = require(script.Parent.getProductKindCapabilities)
local u122 = {}
local u126 = if not FFlagBuildExperienceDeveloperProductContext then
    nil
else
    UrlBuilder.fromString("apis:developer-products/v2/universes/{universeId}/developer-products/{productId}/creator")
local u132 = if not u107 then
    nil
else
    UrlBuilder.fromString("apis:game-passes/v1/universes/{universeId}/game-passes/{productId}/creator")
local u138 = if not u107 then
    nil
else
    UrlBuilder.fromString("apis:experience-subscriptions/v1/experiences/{universeId}/experience-subscriptions/{productId}")
local FFlagBuildExperienceDevProductModerationReadback = require(BuildExperience.Flags.FFlagBuildExperienceDevProductModerationReadback)
local wasDeveloperProductTextModerated = require(BuildExperience.utils.wasDeveloperProductTextModerated)

local function logProductMutationFailure(a1, a2, a3)
    -- Line: 143
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), formatError (val)
    -- types: a1: string
    if not FFlagBuildExperienceMonetizationNativeUI then
        return
    end

    local v1 = string.gsub(formatError(a3), "[\r\n]+", " ")
    local v2 = a2.productKind or "DeveloperProduct"

    warn((("[%*] action=%* productId=%* failed=%*"):format(v2, a1, a2.id, (string.sub(v1, 1, 200)))))
end

local function formatLogError(a1) -- Line: 152; upvalues: formatError (val)
    return (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200))
end

local function sendMonetizationEvent(a1, a2, a3)
    -- Line: 157
    -- upvalues: sendBuildExperienceEvent (val)
    -- types: a3: table?
    if a3 == nil then
        sendBuildExperienceEvent(a1, a2)
        return
    end

    sendBuildExperienceEvent(a1, a2, a3)
end

local function noop(a1) -- Line: 207
end

local u163 = {
    isProductSaleStatusPending = false,
    productSaleStatusError = false,
    isProductEditPending = false,
    editName = "",
    editDescription = "",
    editPrice = "",
    selectedProductIdRef = {},
    setIsProductSaleStatusPending = noop,
    setProductSaleStatusError = noop,
    setIsProductEditPending = noop,
    setProductEditError = noop,
    setEditName = noop,
    setEditDescription = noop,
    setEditPrice = noop,
}
local u165 = {
    loadStatus = "NotReady",
    canMonetize = false,
    canChangeManagedPricing = false,
    managedPricingState = "Unavailable",
    shopButtonEnabled = false,
    isManagedPricingPending = false,
    isShopButtonPending = false,
    showAcknowledgement = false,
    onManagedPricingChanged = noop,
    onShopButtonChanged = noop,
}

function u165.onConfirmManagedPricing() -- Line: 241
end

function u165.onCancelManagedPricing() -- Line: 242
end

function u165.onRetry() -- Line: 243
end

u165.labels = {
    options = LocalizationStrings.MONETIZATION_OPTIONS,
    pricingOptions = LocalizationStrings.MONETIZATION_PRICING_OPTIONS,
    pricingOptionsDescription = LocalizationStrings.MONETIZATION_PRICING_OPTIONS_DESCRIPTION,
    managedPricing = LocalizationStrings.MONETIZATION_MANAGED_PRICING,
    managedPricingDescription = LocalizationStrings.MONETIZATION_MANAGED_PRICING_DESCRIPTION,
    shopUI = LocalizationStrings.MONETIZATION_SHOP_UI,
    shopButton = LocalizationStrings.MONETIZATION_SHOP_BUTTON,
    shopButtonDescription = LocalizationStrings.MONETIZATION_SHOP_BUTTON_DESCRIPTION,
    optionsLoadError = LocalizationStrings.MONETIZATION_OPTIONS_LOAD_ERROR,
    permissionDenied = LocalizationStrings.MONETIZATION_PERMISSION_DENIED,
    mixed = LocalizationStrings.MONETIZATION_MANAGED_PRICING_MIXED,
    unavailable = LocalizationStrings.MONETIZATION_MANAGED_PRICING_UNAVAILABLE,
    noEligibleProducts = LocalizationStrings.MONETIZATION_NO_ELIGIBLE_PRODUCTS,
    optionsUpdateError = LocalizationStrings.MONETIZATION_OPTIONS_UPDATE_ERROR,
    partialUpdateError = LocalizationStrings.MONETIZATION_MANAGED_PRICING_PARTIAL_ERROR,
    acknowledgementTitle = LocalizationStrings.MONETIZATION_MANAGED_PRICING_ACK_TITLE,
    acknowledgementDescription = LocalizationStrings.MONETIZATION_MANAGED_PRICING_ACK_DESCRIPTION,
    agree = LocalizationStrings.MONETIZATION_AGREE,
}

local function trim(a1) -- Line: 266; types: a1: string
    return string.match(a1, "^%s*(.-)%s*$") or ""
end

local function textLength(a1) -- Line: 270; types: a1: string
    return utf8.len(a1) or #a1
end

local function productIdentity(a1) -- Line: 274
    return a1.identity or a1.id
end

local function canManageProduct(a1) -- Line: 278
    local v1 = false

    if a1 ~= nil then
        if a1.productKind == nil then
            v1 = a1.canManage ~= false
        else
            v1 = false

            if a1.productKind == "DeveloperProduct" then
                v1 = a1.canManage ~= false
            end
        end
    end

    return v1
end

local function canDescribeKindProduct(a1) -- Line: 285; upvalues: u107 (val)
    local v1 = u107

    if v1 then
        v1 = false

        if a1 ~= nil then
            v1 = true

            if a1.productKind ~= "GamePass" then
                v1 = a1.productKind == "Subscription"
            end
        end
    end

    return v1
end

local function hasProductComposer(a1) -- Line: 291; upvalues: u107 (val)
    local v1 = false

    if a1 ~= nil then
        if a1.productKind == nil then
            v1 = a1.canManage ~= false
        else
            v1 = false

            if a1.productKind == "DeveloperProduct" then
                v1 = a1.canManage ~= false
            end
        end
    end

    if not v1 then
        v1 = u107

        if v1 then
            v1 = false

            if a1 ~= nil then
                v1 = true

                if a1.productKind ~= "GamePass" then
                    v1 = a1.productKind == "Subscription"
                end
            end
        end
    end

    return v1
end

local function productResourceUrl(a1, a2)
    -- Line: 295
    -- upvalues: u107 (val), u132 (val), u138 (val), u126 (val)
    -- types: a1: number
    local v1 = {universeId = a1, productId = a2.id}
    local v2 = u107

    if v2 then
        v2 = false

        if a2 ~= nil then
            v2 = true

            if a2.productKind ~= "GamePass" then
                v2 = a2.productKind == "Subscription"
            end
        end
    end

    if not v2 then
        return u126(v1)
    end

    if a2.productKind == "GamePass" then
        return (u132(v1))
    end

    return (u138(v1))
end

local function getKindSaleCapabilities(a1)
    -- Line: 303
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    if not FFlagBuildExperienceMonetizationManageKinds then
        return nil
    end

    return getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
end

local function getKindRegionalPricingCapabilities(a1)
    -- Line: 310
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val)
    local v1 = if FFlagBuildExperienceMonetizationManageKinds then
        getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
    else
        nil

    if FFlagBuildExperienceMonetizationKindRegionalPricing and v1 ~= nil and v1.regionalPricing then
        return v1
    end

    return nil
end

local function canEditKindProduct(a1)
    -- Line: 319
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: getProductKindCapabilities (val)
    local v1 = FFlagBuildExperienceMonetizationProductEditing

    if v1 then
        v1 = (if FFlagBuildExperienceMonetizationManageKinds then
            getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
        else
            nil)
            ~= nil
    end

    return v1
end

local function canEditProduct(a1)
    -- Line: 323
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: getProductKindCapabilities (val)
    local v1 = false

    if a1 ~= nil then
        if a1.productKind == nil then
            v1 = a1.canManage ~= false
        else
            v1 = false

            if a1.productKind == "DeveloperProduct" then
                v1 = a1.canManage ~= false
            end
        end
    end

    if not v1 then
        v1 = FFlagBuildExperienceMonetizationProductEditing

        if v1 then
            v1 = (if FFlagBuildExperienceMonetizationManageKinds then
                getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
            else
                nil)
                ~= nil
        end
    end

    return v1
end

local function canOpenProductEdit(a1, a2)
    -- Line: 328
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: getProductKindCapabilities (val)
    -- types: a1: table
    local v1 = false

    if a2 ~= nil then
        if a2.productKind == nil then
            v1 = a2.canManage ~= false
        else
            v1 = false

            if a2.productKind == "DeveloperProduct" then
                v1 = a2.canManage ~= false
            end
        end
    end

    if not v1 then
        v1 = FFlagBuildExperienceMonetizationProductEditing

        if v1 then
            v1 = (if FFlagBuildExperienceMonetizationManageKinds then
                getProductKindCapabilities(if a2 == nil then nil else a2.productKind)
            else
                nil)
                ~= nil
        end
    end

    if v1 then
        v1 = true

        if a1.onUpdateProductKind == nil then
            local v2 = FFlagBuildExperienceMonetizationProductEditing

            if v2 then
                v2 = (if FFlagBuildExperienceMonetizationManageKinds then
                    getProductKindCapabilities(if a2 == nil then nil else a2.productKind)
                else
                    nil)
                    ~= nil
            end

            v1 = not v2
        end
    end

    return v1
end

local function canEditProductName(a1)
    -- Line: 332
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    local v1 = if FFlagBuildExperienceMonetizationManageKinds then
        getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
    else
        nil
    local editableName = true

    if v1 ~= nil then
        editableName = v1.editableName
    end

    return editableName
end

local function getEditedProductName(a1, a2)
    -- Line: 337
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    -- types: a2: string
    local v1 = if FFlagBuildExperienceMonetizationManageKinds then
        getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
    else
        nil
    local editableName = true

    if v1 ~= nil then
        editableName = v1.editableName
    end

    if editableName then
        return string.match(a2, "^%s*(.-)%s*$") or ""
    end

    return nil
end

local function canEditProductPrice(a1)
    -- Line: 341
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    local v1 = if FFlagBuildExperienceMonetizationManageKinds then
        getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
    else
        nil
    local editablePrice = true

    if v1 ~= nil then
        editablePrice = v1.editablePrice
    end

    return editablePrice
end

local function getEditTelemetryParameters(a1)
    -- Line: 346
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: getProductKindCapabilities (val)
    local v1 = {productId = a1.id}
    local v2 = FFlagBuildExperienceMonetizationProductEditing

    if v2 then
        v2 = (if FFlagBuildExperienceMonetizationManageKinds then
            getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
        else
            nil)
            ~= nil
    end

    if v2 and a1.productKind ~= nil then
        v1.productKind = a1.productKind
    end

    return v1
end

local function findProduct(a1, a2) -- Line: 354; types: a1: table, a2: string?
    local identity

    if a2 == nil then
        return nil
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        identity = j.identity or j.id

        if identity == v3 then
            return j
        end
    end

    return nil
end

local u227 = {
    managedPricing = {"isManagedPricingEnabled"},
    saleStatus = {"isForSale"},
    details = {"name", "description", "priceInRobux", "price"},
}

local function withOverride(a1, a2) -- Line: 372; types: a2: string
    return function(a1_2) -- Line: 373; upvalues: a1 (val), a2 (val)
        local identity = a1.identity or a1.id
        local v1 = table.clone(
            a1_2[identity] or {}
        )
        v1[a2] = a1
        local v2 = table.clone(a1_2)
        v2[identity] = v1

        return v2
    end
end

local function withoutOverride(a1, a2) -- Line: 383; types: a1: string, a2: string
    return function(a1_2) -- Line: 384; upvalues: a1 (val), a2 (val)
        local v1 = a1_2[a1] or {}

        if v1[a2] == nil then
            return a1_2
        end

        local v2 = table.clone(a1_2[a1])
        v2[a2] = nil
        v1 = table.clone(a1_2)
        v1[a1] = v2

        if next(v2) == nil then
            v1[a1] = nil
        end

        return v1
    end
end

local function applyProductOverrides(a1, a2) -- Line: 399; upvalues: u227 (val); types: a2: table?
    if a2 == nil then
        return a1
    end

    local v1 = table.clone(a1)
    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        for k, n in u227[i] do
            v1[n] = j[n]
        end
    end

    return v1
end

local function clearReadBackOverrides(a1, a2, a3) -- Line: 412; types: a1: table, a2: table, a3: function
    local clearReadBackToggle, details, identity, managedPricing, saleStatus, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a2, v3, v4 do
        if i ~= nil then
            v1 = nil
            v2 = nil

            for k, n in a1, v1, v2 do
                identity = n.identity or n.id

                if identity == i then
                    u25 = n
                    details = j.details

                    if u25 ~= nil
                        and details ~= nil
                        and u25.name == details.name
                        and u25.description == details.description
                        and u25.priceInRobux == details.priceInRobux then
                        local u52 = "details"
                        a3(function(a1) -- Line: 384; upvalues: i (val), u52 (val)
                            local v1 = a1[i] or {}

                            if v1[u52] == nil then
                                return a1
                            end

                            local v2 = table.clone(a1[i])
                            v2[u52] = nil
                            v1 = table.clone(a1)
                            v1[i] = v2

                            if next(v2) == nil then
                                v1[i] = nil
                            end

                            return v1
                        end)
                    end

                    function clearReadBackToggle(a1, a2)
                        -- Line: 430
                        -- upvalues: j (val), u25 (val), a3 (val), i (val)
                        -- types: a1: string, a2: string
                        local v1 = j[a1]

                        if u25 ~= nil and v1 ~= nil then
                            if u25[a2] == true == (v1[a2] == true) then
                                local u18 = i
                                a3(function(a1_2) -- Line: 384; upvalues: u18 (val), a1 (val)
                                    local v1 = a1_2[u18] or {}

                                    if v1[a1] == nil then
                                        return a1_2
                                    end

                                    local v2 = table.clone(a1_2[u18])
                                    v2[a1] = nil
                                    v1 = table.clone(a1_2)
                                    v1[u18] = v2

                                    if next(v2) == nil then
                                        v1[u18] = nil
                                    end

                                    return v1
                                end)
                            end
                        end
                    end

                    managedPricing = j.managedPricing

                    if u25 ~= nil
                        and managedPricing ~= nil
                        and u25.isManagedPricingEnabled == true
                            == (managedPricing.isManagedPricingEnabled == true) then
                        local u75 = "managedPricing"
                        a3(function(a1) -- Line: 384; upvalues: i (val), u75 (val)
                            local v1 = a1[i] or {}

                            if v1[u75] == nil then
                                return a1
                            end

                            local v2 = table.clone(a1[i])
                            v2[u75] = nil
                            v1 = table.clone(a1)
                            v1[i] = v2

                            if next(v2) == nil then
                                v1[i] = nil
                            end

                            return v1
                        end)
                    end

                    saleStatus = j.saleStatus

                    if u25 ~= nil
                        and saleStatus ~= nil
                        and u25.isForSale == true == (saleStatus.isForSale == true) then
                        local u101 = "saleStatus"
                        a3(function(a1) -- Line: 384; upvalues: i (val), u101 (val)
                            local v1 = a1[i] or {}

                            if v1[u101] == nil then
                                return a1
                            end

                            local v2 = table.clone(a1[i])
                            v2[u101] = nil
                            v1 = table.clone(a1)
                            v1[i] = v2

                            if next(v2) == nil then
                                v1[i] = nil
                            end

                            return v1
                        end)
                    end

                    break
                end
            end

            u25 = nil
        else
            local u25 = nil
        end

        details = j.details

        if u25 ~= nil
            and details ~= nil
            and u25.name == details.name
            and u25.description == details.description
            and u25.priceInRobux == details.priceInRobux then
            local u52 = "details"
            a3(function(a1) -- Line: 384; upvalues: i (val), u52 (val)
                local v1 = a1[i] or {}

                if v1[u52] == nil then
                    return a1
                end

                local v2 = table.clone(a1[i])
                v2[u52] = nil
                v1 = table.clone(a1)
                v1[i] = v2

                if next(v2) == nil then
                    v1[i] = nil
                end

                return v1
            end)
        end

        function clearReadBackToggle(a1, a2)
            -- Line: 430
            -- upvalues: j (val), u25 (val), a3 (val), i (val)
            -- types: a1: string, a2: string
            local v1 = j[a1]

            if u25 ~= nil and v1 ~= nil then
                if u25[a2] == true == (v1[a2] == true) then
                    local u18 = i
                    a3(function(a1_2) -- Line: 384; upvalues: u18 (val), a1 (val)
                        local v1 = a1_2[u18] or {}

                        if v1[a1] == nil then
                            return a1_2
                        end

                        local v2 = table.clone(a1_2[u18])
                        v2[a1] = nil
                        v1 = table.clone(a1_2)
                        v1[u18] = v2

                        if next(v2) == nil then
                            v1[u18] = nil
                        end

                        return v1
                    end)
                end
            end
        end

        managedPricing = j.managedPricing

        if u25 ~= nil
            and managedPricing ~= nil
            and u25.isManagedPricingEnabled == true == (managedPricing.isManagedPricingEnabled == true) then
            local u75 = "managedPricing"
            a3(function(a1) -- Line: 384; upvalues: i (val), u75 (val)
                local v1 = a1[i] or {}

                if v1[u75] == nil then
                    return a1
                end

                local v2 = table.clone(a1[i])
                v2[u75] = nil
                v1 = table.clone(a1)
                v1[i] = v2

                if next(v2) == nil then
                    v1[i] = nil
                end

                return v1
            end)
        end

        saleStatus = j.saleStatus

        if u25 ~= nil
            and saleStatus ~= nil
            and u25.isForSale == true == (saleStatus.isForSale == true) then
            local u101 = "saleStatus"
            a3(function(a1) -- Line: 384; upvalues: i (val), u101 (val)
                local v1 = a1[i] or {}

                if v1[u101] == nil then
                    return a1
                end

                local v2 = table.clone(a1[i])
                v2[u101] = nil
                v1 = table.clone(a1)
                v1[i] = v2

                if next(v2) == nil then
                    v1[i] = nil
                end

                return v1
            end)
        end
    end
end

local function useManageProductState(a1) -- Line: 446; upvalues: React (val)
    local v1 = React.useRef(if a1 == nil then nil else a1.identity or a1.id)
    local v2, v3 = React.useState(false)
    local v4, v5 = React.useState(false)
    local v6, v7 = React.useState(false)
    local v8, v9 = React.useState(nil)
    local v10, v11 = React.useState(if a1 == nil then "" else a1.name)
    local v12, v13 = React.useState(if a1 == nil then "" else a1.description)
    local v14, v15 = React.useState(if a1 == nil or a1.priceInRobux == nil then "" else tostring(a1.priceInRobux))

    return {
        selectedProductIdRef = v1,
        isProductSaleStatusPending = v2,
        setIsProductSaleStatusPending = v3,
        productSaleStatusError = v4,
        setProductSaleStatusError = v5,
        isProductEditPending = v6,
        setIsProductEditPending = v7,
        productEditError = v8,
        setProductEditError = v9,
        editName = v10,
        setEditName = v11,
        editDescription = v12,
        setEditDescription = v13,
        editPrice = v14,
        setEditPrice = v15,
    }
end

local function getEligibleProducts(a1) -- Line: 482; types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = false

        if j ~= nil then
            if j.productKind == nil then
                v1 = j.canManage ~= false
            else
                v1 = false

                if j.productKind == "DeveloperProduct" then
                    v1 = j.canManage ~= false
                end
            end
        end

        if v1
            and j.isForSale == true
            and j.isArchived ~= true
            and j.isImmutable ~= true
            and j.isInActivePriceOptimizationExperiment ~= true
            and j.priceInRobux ~= nil
            and 0 < j.priceInRobux then
            table.insert(v2, j)
        end
    end

    return v2
end

local function isProductMutationDisabled(a1) -- Line: 500
    local v1 = false

    if a1 ~= nil then
        v1 = true

        if a1.isArchived ~= true then
            v1 = true

            if a1.isImmutable ~= true then
                v1 = a1.isInActivePriceOptimizationExperiment == true
            end
        end
    end

    return v1
end

local function validateProductEdit(a1, a2, a3, a4, a5)
    -- Line: 517
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    -- upvalues: FFlagBuildExperienceRemoveDevProductPriceCap (val)
    -- types: a2: string?, a3: string, a4: string, a5: table
    local v1

    if a2 ~= nil then
        if a2 == "" then
            return a5.nameRequiredError
        end

        v1 = utf8.len(a2) or #a2

        if v1 > 50 then
            return a5.nameLengthError
        end
    end

    v1 = utf8.len(a3) or #a3

    if v1 > 1000 then
        return a5.descriptionLengthError
    end

    local v2 = if FFlagBuildExperienceMonetizationManageKinds then
        getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
    else
        nil
    local editablePrice = true

    if v2 ~= nil then
        editablePrice = v2.editablePrice
    end

    if not editablePrice then
        return nil, nil
    end

    v1 = tonumber(a4)
    v2 = a1.isForSale == true

    if a4 == "" and v2 then
        return a5.priceError
    end

    if a4 ~= "" and v1 == nil then
        return a5.priceError
    end

    if v1 ~= nil and v1 % 1 ~= 0 then
        return a5.priceError
    end

    if v1 ~= nil and v1 < 1 then
        return a5.priceError
    end

    if not FFlagBuildExperienceRemoveDevProductPriceCap and v1 ~= nil and v1 > 1000000000 then
        return a5.priceError
    end

    return nil, v1
end

local function resolveProductEditSubmit(a1, a2)
    -- Line: 553
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: getProductKindCapabilities (val), Promise (val)
    -- types: a1: table
    local v1 = FFlagBuildExperienceMonetizationProductEditing

    if v1 then
        v1 = (if FFlagBuildExperienceMonetizationManageKinds then
            getProductKindCapabilities(if a2 == nil then nil else a2.productKind)
        else
            nil)
            ~= nil
    end

    if v1 then
        local onUpdateProductKind = a1.onUpdateProductKind

        if onUpdateProductKind == nil then
            return nil
        end

        return function(a1) -- Line: 562; upvalues: onUpdateProductKind (val), a2 (val)
            return onUpdateProductKind(a2.productKind, a2.id, a1)
        end
    end

    local onUpdateProduct = a1.onUpdateProduct
    local u27 = tonumber(a2.id)

    if onUpdateProduct ~= nil and u27 ~= nil then
        return function(a1) -- Line: 571; upvalues: Promise (upval), onUpdateProduct (val), u27 (val)
            local name = a1.name

            if name == nil then
                return Promise.reject("A name is required to update a developer product.")
            end

            return onUpdateProduct(
                u27,
                {
                    name = name,
                    description = a1.description,
                    priceInRobux = a1.priceInRobux,
                }
            )
        end
    end

    return nil
end

local function applyProductEditResult(a1, a2, a3, a4, a5)
    -- Line: 586
    -- upvalues: FFlagBuildExperienceDevProductModerationReadback (val), wasDeveloperProductTextModerated (val)
    -- types: a2: table, a3: string?, a4: string, a5: number?
    local v1
    local v2 = table.clone(a1)

    if a3 ~= nil then
        v2.name = if not FFlagBuildExperienceDevProductModerationReadback then
            a2.name or a3
        else
            a2.name or ""
    else
        local name = a2.name or a1.name
        v2.name = name
    end

    v2.description = if not FFlagBuildExperienceDevProductModerationReadback then
        if a2.description == nil then a4 else a2.description
    else
        a2.description or ""
    local priceInRobux = (if a2.priceInformation == nil then
        nil
    else
        a2.priceInformation.defaultPriceInRobux)
        or a5 or a1.priceInRobux
    v2.priceInRobux = priceInRobux
    local price = if priceInRobux == nil then a1.price else tostring(priceInRobux)
    v2.price = price

    if FFlagBuildExperienceDevProductModerationReadback then
        v1 = wasDeveloperProductTextModerated(a3, a2.name)
            or wasDeveloperProductTextModerated(a4, a2.description)
    elseif a3 == nil or a2.name == nil then
        v1 = false

        if a2.description ~= nil then
            v1 = a2.description ~= a4
        end
    else
        v1 = true

        if a2.name == a3 then
            v1 = false

            if a2.description ~= nil then
                v1 = a2.description ~= a4
            end
        end
    end

    return v2, v1
end

local function getKindEditState(a1, a2, a3)
    -- Line: 622
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: getProductKindCapabilities (val)
    -- types: a2: boolean, a3: table
    if a1 ~= nil then
        local v1 = FFlagBuildExperienceMonetizationProductEditing

        if v1 then
            v1 = (if FFlagBuildExperienceMonetizationManageKinds then
                getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
            else
                nil)
                ~= nil
        end

        if v1 and a2 and a3.onUpdateProductKind ~= nil then
            v1 = {canEdit = true}
            local v2 = if FFlagBuildExperienceMonetizationManageKinds then
                getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
            else
                nil
            local editableName = true

            if v2 ~= nil then
                editableName = v2.editableName
            end

            v1.canEditName = editableName
            v2 = if FFlagBuildExperienceMonetizationManageKinds then
                getProductKindCapabilities(if a1 == nil then nil else a1.productKind)
            else
                nil
            local editablePrice = true

            if v2 ~= nil then
                editablePrice = v2.editablePrice
            end

            v1.canEditPrice = editablePrice

            return v1
        end
    end

    return {}
end

local function getManagedPricingState(a1, a2) -- Line: 642; types: a1: string?, a2: table
    if a1 ~= nil and a1 ~= "Disabled" then
        local v1 = 0

        for i, j in a2 do
            if j.isManagedPricingEnabled == true then
                v1 = v1 + 1
            end
        end

        if v1 == 0 then
            return "AllOff"
        end

        if v1 == #a2 then
            return "AllOn"
        end

        return "Mixed"
    end

    return "Unavailable"
end

local function getShopButtonEnabled(a1) -- Line: 665; types: a1: table?
    local v1 = if a1 == nil then nil else a1[1]

    for i, j in if v1 == nil then {} else if v1.entryPoints == nil then {} else v1.entryPoints do
        if j.name == "InExperienceGlobalIconEnabled" then
            return j.isEnabled == true
        end
    end

    return false
end

local function combineLoadStatus(a1) -- Line: 678; types: a1: table
    for i, j in a1 do
        if j == "Failed" then
            return "Failed"
        end
    end

    for k, n in a1 do
        if n ~= "Ready" then
            return "NotReady"
        end
    end

    return "Ready"
end

local function getDisplayedManagedPricingState(a1, a2) -- Line: 692; types: a1: boolean?
    if a1 == nil then
        return a2
    end

    if a1 then
        return "AllOn"
    end

    return "AllOff"
end

local function useOptionsState(a1, a2, a3, a4, a5)
    -- Line: 705
    -- upvalues: useLocalization (val), LocalizationStrings (val), getEligibleProducts (val), getShopButtonEnabled (val)
    -- upvalues: React (val), sendBuildExperienceEvent (val), formatError (val)
    -- types: a1: table, a2: table, a4: table, a5: table
    local onRetryOptions, u112, u116, u117, u121, u122, u126, u127, u131, u132, u137, u142, u147, u151, u155, u236,
        u64, useCallback, useCallback_2, useCallback_3, useLayoutEffect, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local u43 = useLocalization({
        options = LocalizationStrings.MONETIZATION_OPTIONS,
        pricingOptions = LocalizationStrings.MONETIZATION_PRICING_OPTIONS,
        pricingOptionsDescription = LocalizationStrings.MONETIZATION_PRICING_OPTIONS_DESCRIPTION,
        managedPricing = LocalizationStrings.MONETIZATION_MANAGED_PRICING,
        managedPricingDescription = LocalizationStrings.MONETIZATION_MANAGED_PRICING_DESCRIPTION,
        shopUI = LocalizationStrings.MONETIZATION_SHOP_UI,
        shopButton = LocalizationStrings.MONETIZATION_SHOP_BUTTON,
        shopButtonDescription = LocalizationStrings.MONETIZATION_SHOP_BUTTON_DESCRIPTION,
        optionsLoadError = LocalizationStrings.MONETIZATION_OPTIONS_LOAD_ERROR,
        permissionDenied = LocalizationStrings.MONETIZATION_PERMISSION_DENIED,
        mixed = LocalizationStrings.MONETIZATION_MANAGED_PRICING_MIXED,
        unavailable = LocalizationStrings.MONETIZATION_MANAGED_PRICING_UNAVAILABLE,
        noEligibleProducts = LocalizationStrings.MONETIZATION_NO_ELIGIBLE_PRODUCTS,
        optionsUpdateError = LocalizationStrings.MONETIZATION_OPTIONS_UPDATE_ERROR,
        partialUpdateError = LocalizationStrings.MONETIZATION_MANAGED_PRICING_PARTIAL_ERROR,
        acknowledgementTitle = LocalizationStrings.MONETIZATION_MANAGED_PRICING_ACK_TITLE,
        acknowledgementDescription = LocalizationStrings.MONETIZATION_MANAGED_PRICING_ACK_DESCRIPTION,
        agree = LocalizationStrings.MONETIZATION_AGREE,
    })
    local u46 = getEligibleProducts(a2)
    local managedPricingStatus = a1.managedPricingStatus

    if managedPricingStatus == nil then
        u64 = "Unavailable"
    elseif managedPricingStatus ~= "Disabled" then
        v10 = 0

        for i, j in u46 do
            if j.isManagedPricingEnabled == true then
                v10 = v10 + 1
            end
        end

        u64 = if v10 ~= 0 then if v10 ~= #u46 then "Mixed" else "AllOn" else "AllOff"
    else
        u64 = "Unavailable"
    end

    local u73 = getShopButtonEnabled(a1.shops)
    v10 = {
        a1.managedPricingLoadStatus or "NotReady",
        a1.shopsLoadStatus or "NotReady",
        a1.permissionLoadStatus or "NotReady",
    }

    for k, n in v10 do
        if n == "Failed" then
            u112 = false

            if false then
                u112 = a1.permissionCanMonetize == true
            end

            u116, u117 = React.useState(false)
            u121, u122 = React.useState(false)
            u126, u127 = React.useState(nil)
            u131, u132 = React.useState(nil)
            v2, u137 = React.useState(nil)
            v3, u142 = React.useState(nil)
            v4, u147 = React.useState(false)
            u151 = React.useRef(nil)
            u155 = React.useRef(nil)
            useLayoutEffect = React.useLayoutEffect
            v6 = {a1.universeId or 0}

            useLayoutEffect(
                function()
                    -- Line: 754
                    -- upvalues: u151 (val), u155 (val), u117 (val), u122 (val), u127 (val), u132 (val), u137 (val)
                    -- upvalues: u142 (val), u147 (val)
                    u151.current = nil
                    u155.current = nil

                    u117(false)
                    u122(false)
                    u127(nil)
                    u132(nil)
                    u137(nil)
                    u142(nil)
                    u147(false)
                end,
                v6
            )

            v6 = {u64, u126}
            React.useEffect(
                function() -- Line: 766; upvalues: u126 (val), u64 (val), u127 (val)
                    if u126 ~= nil then
                        if not u126 then
                            if not u126 and u64 == "AllOff" then
                                u127(nil)
                            end
                        elseif u64 == "AllOn" or not u126 and u64 == "AllOff" then
                            u127(nil)
                        end
                    end
                end,
                v6
            )

            v6 = {u131, u73}
            React.useEffect(
                function() -- Line: 778; upvalues: u131 (val), u73 (val), u132 (val)
                    if u131 ~= nil and u131 == u73 then
                        u132(nil)
                    end
                end,
                v6
            )

            useCallback = React.useCallback
            v6 = {
                u112,
                u46,
                u116,
                u43.optionsUpdateError,
                u43.partialUpdateError,
                a1.managedPricingStatus,
                a1.onAcceptManagedPricing,
                a1.onUpdateManagedPricing,
                a3,
                a5,
            }
            u236 = useCallback(
                function(a1_2, a2)
                    -- Line: 785
                    -- upvalues: a1 (val), a4 (val), a5 (val), u151 (val), u116 (val), u112 (val), u46 (val), u147 (val)
                    -- upvalues: u137 (val), u127 (val), u117 (val), a3 (val), sendBuildExperienceEvent (upval)
                    -- upvalues: u43 (val), formatError (upval)
                    -- types: a1_2: boolean, a2: boolean
                    local onUpdateManagedPricing = a1.onUpdateManagedPricing

                    if a4.current == a5
                        and u151.current == nil
                        and not u116
                        and u112
                        and onUpdateManagedPricing ~= nil
                        and a1.managedPricingStatus ~= nil
                        and a1.managedPricingStatus ~= "Disabled"
                        and #u46 ~= 0 then
                        local v1
                        local u17 = {}

                        for i, j in u46 do
                            v1 = tonumber(j.id)

                            if v1 ~= nil then
                                table.insert(u17, v1)
                            end
                        end

                        if #u17 == 0 then
                            u147(false)
                            return
                        end

                        local u33 = {}
                        u151.current = u33

                        u137(nil)
                        u127(a1_2)
                        u117(true)

                        local v2 = if not a2 or a1.onAcceptManagedPricing == nil then
                            onUpdateManagedPricing(u17, a1_2)
                        else
                            (a1.onAcceptManagedPricing()):andThen(function()
                                -- Line: 817
                                -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val)
                                -- upvalues: onUpdateManagedPricing (val), u17 (val), a1_2 (val)
                                if a4.current == a5 and u151.current == u33 then
                                    return onUpdateManagedPricing(u17, a1_2)
                                end

                                return nil
                            end)
                        ;((v2:andThen(function(a1)
                            -- Line: 828
                            -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), u147 (upval), a3 (upval)
                            -- upvalues: sendBuildExperienceEvent (upval), u127 (upval), u137 (upval), u43 (upval)
                            if a4.current == a5 and u151.current == u33 then
                                local v1, v2
                                u147(false)

                                if type(a1) == "table" and type(a1.errors) == "table" then
                                    v1 = #a1.errors

                                    if v1 > 0 then
                                        warn((("[MonetizationOptions] Managed Pricing update partially failed (universeId=%*)"):format((tostring(a3.universeId)))))

                                        v1 = a3
                                        v2 = {action = "managed_pricing", failureType = "partial"}

                                        if v2 ~= nil then
                                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                        else
                                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                        end

                                        u127(nil)
                                        u137(u43.partialUpdateError)

                                        return
                                    end
                                end

                                v1 = a3
                                v2 = {action = "managed_pricing"}

                                if v2 == nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1)
                                    return
                                end

                                sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1, v2)
                            end
                        end)):catch(function(a1)
                            -- Line: 854
                            -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), a3 (upval)
                            -- upvalues: formatError (upval), sendBuildExperienceEvent (upval), u147 (upval)
                            -- upvalues: u127 (upval), u137 (upval), u43 (upval)
                            if a4.current == a5 and u151.current == u33 then
                                warn((("[MonetizationOptions] Managed Pricing update failed (universeId=%*): %*"):format(tostring(a3.universeId), (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200)))))

                                local v1 = a3
                                local v2 = {action = "managed_pricing", failureType = "request"}

                                if v2 ~= nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                else
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                end

                                u147(false)
                                u127(nil)
                                u137(u43.optionsUpdateError)
                            end
                        end)):finally(function()
                            -- Line: 874
                            -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), u117 (upval)
                            if a4.current == a5 and u151.current == u33 then
                                u151.current = nil
                                u117(false)
                            end
                        end)
                    end
                end,
                v6
            )
            useCallback_2 = React.useCallback
            v7 = {u112, u46, a1.managedPricingStatus, a1.onUpdateManagedPricing, u236}
            v5 = useCallback_2(
                function(a1_2)
                    -- Line: 899
                    -- upvalues: a4 (val), a5 (val), u112 (val), a1 (val), u46 (val), u147 (val), u236 (val)
                    -- types: a1_2: boolean
                    if a4.current == a5
                        and u112
                        and a1.onUpdateManagedPricing ~= nil
                        and a1.managedPricingStatus ~= nil
                        and a1.managedPricingStatus ~= "Disabled"
                        and #u46 ~= 0 then
                        if a1.managedPricingStatus == "Pending" and a1_2 then
                            u147(true)
                            return
                        end

                        u236(a1_2, false)
                    end
                end,
                v7
            )
            useCallback_3 = React.useCallback
            v8 = {u112, u121, u43.optionsUpdateError, a1.onSetShopButton, a3, a5}
            v6 = useCallback_3(
                function(a1_2)
                    -- Line: 926
                    -- upvalues: a1 (val), a4 (val), a5 (val), u155 (val), u121 (val), u112 (val), u142 (val)
                    -- upvalues: u132 (val), u122 (val), a3 (val), sendBuildExperienceEvent (upval), formatError (upval)
                    -- upvalues: u43 (val)
                    -- types: a1_2: boolean
                    local onSetShopButton = a1.onSetShopButton

                    if a4.current == a5
                        and u155.current == nil
                        and not u121
                        and u112
                        and onSetShopButton ~= nil then
                        local u10 = {}
                        u155.current = u10

                        u142(nil)
                        u132(a1_2)
                        u122(true)

                        ;(((onSetShopButton(a1_2)):andThen(function()
                            -- Line: 943
                            -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), a3 (upval)
                            -- upvalues: sendBuildExperienceEvent (upval)
                            if a4.current == a5 and u155.current == u10 then
                                local v1 = a3
                                local v2 = {action = "shop_button"}

                                if v2 == nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1)
                                    return
                                end

                                sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1, v2)
                            end
                        end)):catch(function(a1)
                            -- Line: 954
                            -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), a3 (upval)
                            -- upvalues: formatError (upval), sendBuildExperienceEvent (upval), u132 (upval)
                            -- upvalues: u142 (upval), u43 (upval)
                            if a4.current == a5 and u155.current == u10 then
                                warn((("[MonetizationOptions] Shop button update failed (universeId=%*): %*"):format(tostring(a3.universeId), (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200)))))

                                local v1 = a3
                                local v2 = {action = "shop_button", failureType = "request"}

                                if v2 ~= nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                else
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                end

                                u132(nil)
                                u142(u43.optionsUpdateError)
                            end
                        end)):finally(function()
                            -- Line: 973
                            -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), u122 (upval)
                            if a4.current == a5 and u155.current == u10 then
                                u155.current = nil
                                u122(false)
                            end
                        end)
                    end
                end,
                v8
            )
            v7 = if u126 ~= nil then if not u126 then "AllOff" else "AllOn" else u64
            v8 = {loadStatus = v1, canMonetize = u112}
            v9 = u112

            if v9 then
                v9 = false

                if a1.onUpdateManagedPricing ~= nil then
                    v9 = false

                    if #u46 > 0 then
                        v9 = v7 ~= "Unavailable"
                    end
                end
            end

            v8.canChangeManagedPricing = v9
            v8.managedPricingState = v7
            v8.managedPricingSupportingText = if #u46 ~= 0 then
                nil
            else
                if v7 == "Unavailable" then nil else u43.noEligibleProducts
            v9 = if u131 == nil then u73 else u131
            v8.shopButtonEnabled = v9
            v8.isManagedPricingPending = u116
            v8.isShopButtonPending = u121
            v8.managedPricingError = v2
            v8.shopButtonError = v3
            v8.showAcknowledgement = v4
            v8.onManagedPricingChanged = v5
            v8.onShopButtonChanged = v6

            function v8.onConfirmManagedPricing() -- Line: 1015; upvalues: u236 (val)
                u236(true, true)
            end

            function v8.onCancelManagedPricing() -- Line: 1018; upvalues: u116 (val), u147 (val)
                if not u116 then
                    u147(false)
                end
            end

            onRetryOptions = a1.onRetryOptions
                or function() -- Line: 1023
                end
            v8.onRetry = onRetryOptions
            v8.labels = u43

            return v8
        end
    end

    for m, i5 in v10 do
        if i5 ~= "Ready" then
            u112 = false

            if false then
                u112 = a1.permissionCanMonetize == true
            end

            u116, u117 = React.useState(false)
            u121, u122 = React.useState(false)
            u126, u127 = React.useState(nil)
            u131, u132 = React.useState(nil)
            v2, u137 = React.useState(nil)
            v3, u142 = React.useState(nil)
            v4, u147 = React.useState(false)
            u151 = React.useRef(nil)
            u155 = React.useRef(nil)
            useLayoutEffect = React.useLayoutEffect
            v6 = {a1.universeId or 0}

            useLayoutEffect(
                function()
                    -- Line: 754
                    -- upvalues: u151 (val), u155 (val), u117 (val), u122 (val), u127 (val), u132 (val), u137 (val)
                    -- upvalues: u142 (val), u147 (val)
                    u151.current = nil
                    u155.current = nil

                    u117(false)
                    u122(false)
                    u127(nil)
                    u132(nil)
                    u137(nil)
                    u142(nil)
                    u147(false)
                end,
                v6
            )

            v6 = {u64, u126}
            React.useEffect(
                function() -- Line: 766; upvalues: u126 (val), u64 (val), u127 (val)
                    if u126 ~= nil then
                        if not u126 then
                            if not u126 and u64 == "AllOff" then
                                u127(nil)
                            end
                        elseif u64 == "AllOn" or not u126 and u64 == "AllOff" then
                            u127(nil)
                        end
                    end
                end,
                v6
            )

            v6 = {u131, u73}
            React.useEffect(
                function() -- Line: 778; upvalues: u131 (val), u73 (val), u132 (val)
                    if u131 ~= nil and u131 == u73 then
                        u132(nil)
                    end
                end,
                v6
            )

            useCallback = React.useCallback
            v6 = {
                u112,
                u46,
                u116,
                u43.optionsUpdateError,
                u43.partialUpdateError,
                a1.managedPricingStatus,
                a1.onAcceptManagedPricing,
                a1.onUpdateManagedPricing,
                a3,
                a5,
            }
            u236 = useCallback(
                function(a1_2, a2)
                    -- Line: 785
                    -- upvalues: a1 (val), a4 (val), a5 (val), u151 (val), u116 (val), u112 (val), u46 (val), u147 (val)
                    -- upvalues: u137 (val), u127 (val), u117 (val), a3 (val), sendBuildExperienceEvent (upval)
                    -- upvalues: u43 (val), formatError (upval)
                    -- types: a1_2: boolean, a2: boolean
                    local onUpdateManagedPricing = a1.onUpdateManagedPricing

                    if a4.current == a5
                        and u151.current == nil
                        and not u116
                        and u112
                        and onUpdateManagedPricing ~= nil
                        and a1.managedPricingStatus ~= nil
                        and a1.managedPricingStatus ~= "Disabled"
                        and #u46 ~= 0 then
                        local v1
                        local u17 = {}

                        for i, j in u46 do
                            v1 = tonumber(j.id)

                            if v1 ~= nil then
                                table.insert(u17, v1)
                            end
                        end

                        if #u17 == 0 then
                            u147(false)
                            return
                        end

                        local u33 = {}
                        u151.current = u33

                        u137(nil)
                        u127(a1_2)
                        u117(true)

                        local v2 = if not a2 or a1.onAcceptManagedPricing == nil then
                            onUpdateManagedPricing(u17, a1_2)
                        else
                            (a1.onAcceptManagedPricing()):andThen(function()
                                -- Line: 817
                                -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val)
                                -- upvalues: onUpdateManagedPricing (val), u17 (val), a1_2 (val)
                                if a4.current == a5 and u151.current == u33 then
                                    return onUpdateManagedPricing(u17, a1_2)
                                end

                                return nil
                            end)
                        ;((v2:andThen(function(a1)
                            -- Line: 828
                            -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), u147 (upval), a3 (upval)
                            -- upvalues: sendBuildExperienceEvent (upval), u127 (upval), u137 (upval), u43 (upval)
                            if a4.current == a5 and u151.current == u33 then
                                local v1, v2
                                u147(false)

                                if type(a1) == "table" and type(a1.errors) == "table" then
                                    v1 = #a1.errors

                                    if v1 > 0 then
                                        warn((("[MonetizationOptions] Managed Pricing update partially failed (universeId=%*)"):format((tostring(a3.universeId)))))

                                        v1 = a3
                                        v2 = {action = "managed_pricing", failureType = "partial"}

                                        if v2 ~= nil then
                                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                        else
                                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                        end

                                        u127(nil)
                                        u137(u43.partialUpdateError)

                                        return
                                    end
                                end

                                v1 = a3
                                v2 = {action = "managed_pricing"}

                                if v2 == nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1)
                                    return
                                end

                                sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1, v2)
                            end
                        end)):catch(function(a1)
                            -- Line: 854
                            -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), a3 (upval)
                            -- upvalues: formatError (upval), sendBuildExperienceEvent (upval), u147 (upval)
                            -- upvalues: u127 (upval), u137 (upval), u43 (upval)
                            if a4.current == a5 and u151.current == u33 then
                                warn((("[MonetizationOptions] Managed Pricing update failed (universeId=%*): %*"):format(tostring(a3.universeId), (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200)))))

                                local v1 = a3
                                local v2 = {action = "managed_pricing", failureType = "request"}

                                if v2 ~= nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                else
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                end

                                u147(false)
                                u127(nil)
                                u137(u43.optionsUpdateError)
                            end
                        end)):finally(function()
                            -- Line: 874
                            -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), u117 (upval)
                            if a4.current == a5 and u151.current == u33 then
                                u151.current = nil
                                u117(false)
                            end
                        end)
                    end
                end,
                v6
            )
            useCallback_2 = React.useCallback
            v7 = {u112, u46, a1.managedPricingStatus, a1.onUpdateManagedPricing, u236}
            v5 = useCallback_2(
                function(a1_2)
                    -- Line: 899
                    -- upvalues: a4 (val), a5 (val), u112 (val), a1 (val), u46 (val), u147 (val), u236 (val)
                    -- types: a1_2: boolean
                    if a4.current == a5
                        and u112
                        and a1.onUpdateManagedPricing ~= nil
                        and a1.managedPricingStatus ~= nil
                        and a1.managedPricingStatus ~= "Disabled"
                        and #u46 ~= 0 then
                        if a1.managedPricingStatus == "Pending" and a1_2 then
                            u147(true)
                            return
                        end

                        u236(a1_2, false)
                    end
                end,
                v7
            )
            useCallback_3 = React.useCallback
            v8 = {u112, u121, u43.optionsUpdateError, a1.onSetShopButton, a3, a5}
            v6 = useCallback_3(
                function(a1_2)
                    -- Line: 926
                    -- upvalues: a1 (val), a4 (val), a5 (val), u155 (val), u121 (val), u112 (val), u142 (val)
                    -- upvalues: u132 (val), u122 (val), a3 (val), sendBuildExperienceEvent (upval), formatError (upval)
                    -- upvalues: u43 (val)
                    -- types: a1_2: boolean
                    local onSetShopButton = a1.onSetShopButton

                    if a4.current == a5
                        and u155.current == nil
                        and not u121
                        and u112
                        and onSetShopButton ~= nil then
                        local u10 = {}
                        u155.current = u10

                        u142(nil)
                        u132(a1_2)
                        u122(true)

                        ;(((onSetShopButton(a1_2)):andThen(function()
                            -- Line: 943
                            -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), a3 (upval)
                            -- upvalues: sendBuildExperienceEvent (upval)
                            if a4.current == a5 and u155.current == u10 then
                                local v1 = a3
                                local v2 = {action = "shop_button"}

                                if v2 == nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1)
                                    return
                                end

                                sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1, v2)
                            end
                        end)):catch(function(a1)
                            -- Line: 954
                            -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), a3 (upval)
                            -- upvalues: formatError (upval), sendBuildExperienceEvent (upval), u132 (upval)
                            -- upvalues: u142 (upval), u43 (upval)
                            if a4.current == a5 and u155.current == u10 then
                                warn((("[MonetizationOptions] Shop button update failed (universeId=%*): %*"):format(tostring(a3.universeId), (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200)))))

                                local v1 = a3
                                local v2 = {action = "shop_button", failureType = "request"}

                                if v2 ~= nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                else
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                end

                                u132(nil)
                                u142(u43.optionsUpdateError)
                            end
                        end)):finally(function()
                            -- Line: 973
                            -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), u122 (upval)
                            if a4.current == a5 and u155.current == u10 then
                                u155.current = nil
                                u122(false)
                            end
                        end)
                    end
                end,
                v8
            )
            v7 = if u126 ~= nil then if not u126 then "AllOff" else "AllOn" else u64
            v8 = {loadStatus = v1, canMonetize = u112}
            v9 = u112

            if v9 then
                v9 = false

                if a1.onUpdateManagedPricing ~= nil then
                    v9 = false

                    if #u46 > 0 then
                        v9 = v7 ~= "Unavailable"
                    end
                end
            end

            v8.canChangeManagedPricing = v9
            v8.managedPricingState = v7
            v8.managedPricingSupportingText = if #u46 ~= 0 then
                nil
            else
                if v7 == "Unavailable" then nil else u43.noEligibleProducts
            v9 = if u131 == nil then u73 else u131
            v8.shopButtonEnabled = v9
            v8.isManagedPricingPending = u116
            v8.isShopButtonPending = u121
            v8.managedPricingError = v2
            v8.shopButtonError = v3
            v8.showAcknowledgement = v4
            v8.onManagedPricingChanged = v5
            v8.onShopButtonChanged = v6

            function v8.onConfirmManagedPricing() -- Line: 1015; upvalues: u236 (val)
                u236(true, true)
            end

            function v8.onCancelManagedPricing() -- Line: 1018; upvalues: u116 (val), u147 (val)
                if not u116 then
                    u147(false)
                end
            end

            onRetryOptions = a1.onRetryOptions
                or function() -- Line: 1023
                end
            v8.onRetry = onRetryOptions
            v8.labels = u43

            return v8
        end
    end

    u112 = false

    if true then
        u112 = a1.permissionCanMonetize == true
    end

    u116, u117 = React.useState(false)
    u121, u122 = React.useState(false)
    u126, u127 = React.useState(nil)
    u131, u132 = React.useState(nil)
    v2, u137 = React.useState(nil)
    v3, u142 = React.useState(nil)
    v4, u147 = React.useState(false)
    u151 = React.useRef(nil)
    u155 = React.useRef(nil)
    useLayoutEffect = React.useLayoutEffect
    v6 = {a1.universeId or 0}

    useLayoutEffect(
        function()
            -- Line: 754
            -- upvalues: u151 (val), u155 (val), u117 (val), u122 (val), u127 (val), u132 (val), u137 (val), u142 (val)
            -- upvalues: u147 (val)
            u151.current = nil
            u155.current = nil

            u117(false)
            u122(false)
            u127(nil)
            u132(nil)
            u137(nil)
            u142(nil)
            u147(false)
        end,
        v6
    )

    v6 = {u64, u126}
    React.useEffect(
        function() -- Line: 766; upvalues: u126 (val), u64 (val), u127 (val)
            if u126 ~= nil then
                if not u126 then
                    if not u126 and u64 == "AllOff" then
                        u127(nil)
                    end
                elseif u64 == "AllOn" or not u126 and u64 == "AllOff" then
                    u127(nil)
                end
            end
        end,
        v6
    )

    v6 = {u131, u73}
    React.useEffect(
        function() -- Line: 778; upvalues: u131 (val), u73 (val), u132 (val)
            if u131 ~= nil and u131 == u73 then
                u132(nil)
            end
        end,
        v6
    )

    useCallback = React.useCallback
    v6 = {
        u112,
        u46,
        u116,
        u43.optionsUpdateError,
        u43.partialUpdateError,
        a1.managedPricingStatus,
        a1.onAcceptManagedPricing,
        a1.onUpdateManagedPricing,
        a3,
        a5,
    }
    u236 = useCallback(
        function(a1_2, a2)
            -- Line: 785
            -- upvalues: a1 (val), a4 (val), a5 (val), u151 (val), u116 (val), u112 (val), u46 (val), u147 (val)
            -- upvalues: u137 (val), u127 (val), u117 (val), a3 (val), sendBuildExperienceEvent (upval), u43 (val)
            -- upvalues: formatError (upval)
            -- types: a1_2: boolean, a2: boolean
            local onUpdateManagedPricing = a1.onUpdateManagedPricing

            if a4.current == a5
                and u151.current == nil
                and not u116
                and u112
                and onUpdateManagedPricing ~= nil
                and a1.managedPricingStatus ~= nil
                and a1.managedPricingStatus ~= "Disabled"
                and #u46 ~= 0 then
                local v1
                local u17 = {}

                for i, j in u46 do
                    v1 = tonumber(j.id)

                    if v1 ~= nil then
                        table.insert(u17, v1)
                    end
                end

                if #u17 == 0 then
                    u147(false)
                    return
                end

                local u33 = {}
                u151.current = u33

                u137(nil)
                u127(a1_2)
                u117(true)

                local v2 = if not a2 or a1.onAcceptManagedPricing == nil then
                    onUpdateManagedPricing(u17, a1_2)
                else
                    (a1.onAcceptManagedPricing()):andThen(function()
                        -- Line: 817
                        -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), onUpdateManagedPricing (val)
                        -- upvalues: u17 (val), a1_2 (val)
                        if a4.current == a5 and u151.current == u33 then
                            return onUpdateManagedPricing(u17, a1_2)
                        end

                        return nil
                    end)
                ;((v2:andThen(function(a1)
                    -- Line: 828
                    -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), u147 (upval), a3 (upval)
                    -- upvalues: sendBuildExperienceEvent (upval), u127 (upval), u137 (upval), u43 (upval)
                    if a4.current == a5 and u151.current == u33 then
                        local v1, v2
                        u147(false)

                        if type(a1) == "table" and type(a1.errors) == "table" then
                            v1 = #a1.errors

                            if v1 > 0 then
                                warn((("[MonetizationOptions] Managed Pricing update partially failed (universeId=%*)"):format((tostring(a3.universeId)))))

                                v1 = a3
                                v2 = {action = "managed_pricing", failureType = "partial"}

                                if v2 ~= nil then
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                                else
                                    sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                                end

                                u127(nil)
                                u137(u43.partialUpdateError)

                                return
                            end
                        end

                        v1 = a3
                        v2 = {action = "managed_pricing"}

                        if v2 == nil then
                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1)
                            return
                        end

                        sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1, v2)
                    end
                end)):catch(function(a1)
                    -- Line: 854
                    -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), a3 (upval), formatError (upval)
                    -- upvalues: sendBuildExperienceEvent (upval), u147 (upval), u127 (upval), u137 (upval), u43 (upval)
                    if a4.current == a5 and u151.current == u33 then
                        warn((("[MonetizationOptions] Managed Pricing update failed (universeId=%*): %*"):format(tostring(a3.universeId), (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200)))))

                        local v1 = a3
                        local v2 = {action = "managed_pricing", failureType = "request"}

                        if v2 ~= nil then
                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                        else
                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                        end

                        u147(false)
                        u127(nil)
                        u137(u43.optionsUpdateError)
                    end
                end)):finally(function()
                    -- Line: 874
                    -- upvalues: a4 (upval), a5 (upval), u151 (upval), u33 (val), u117 (upval)
                    if a4.current == a5 and u151.current == u33 then
                        u151.current = nil
                        u117(false)
                    end
                end)
            end
        end,
        v6
    )
    useCallback_2 = React.useCallback
    v7 = {u112, u46, a1.managedPricingStatus, a1.onUpdateManagedPricing, u236}
    v5 = useCallback_2(
        function(a1_2)
            -- Line: 899
            -- upvalues: a4 (val), a5 (val), u112 (val), a1 (val), u46 (val), u147 (val), u236 (val)
            -- types: a1_2: boolean
            if a4.current == a5
                and u112
                and a1.onUpdateManagedPricing ~= nil
                and a1.managedPricingStatus ~= nil
                and a1.managedPricingStatus ~= "Disabled"
                and #u46 ~= 0 then
                if a1.managedPricingStatus == "Pending" and a1_2 then
                    u147(true)
                    return
                end

                u236(a1_2, false)
            end
        end,
        v7
    )
    useCallback_3 = React.useCallback
    v8 = {u112, u121, u43.optionsUpdateError, a1.onSetShopButton, a3, a5}
    v6 = useCallback_3(
        function(a1_2)
            -- Line: 926
            -- upvalues: a1 (val), a4 (val), a5 (val), u155 (val), u121 (val), u112 (val), u142 (val), u132 (val)
            -- upvalues: u122 (val), a3 (val), sendBuildExperienceEvent (upval), formatError (upval), u43 (val)
            -- types: a1_2: boolean
            local onSetShopButton = a1.onSetShopButton

            if a4.current == a5
                and u155.current == nil
                and not u121
                and u112
                and onSetShopButton ~= nil then
                local u10 = {}
                u155.current = u10

                u142(nil)
                u132(a1_2)
                u122(true)

                ;(((onSetShopButton(a1_2)):andThen(function()
                    -- Line: 943
                    -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), a3 (upval)
                    -- upvalues: sendBuildExperienceEvent (upval)
                    if a4.current == a5 and u155.current == u10 then
                        local v1 = a3
                        local v2 = {action = "shop_button"}

                        if v2 == nil then
                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1)
                            return
                        end

                        sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_SUCCESS", v1, v2)
                    end
                end)):catch(function(a1)
                    -- Line: 954
                    -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), a3 (upval), formatError (upval)
                    -- upvalues: sendBuildExperienceEvent (upval), u132 (upval), u142 (upval), u43 (upval)
                    if a4.current == a5 and u155.current == u10 then
                        warn((("[MonetizationOptions] Shop button update failed (universeId=%*): %*"):format(tostring(a3.universeId), (string.sub(string.gsub(formatError(a1), "[\r\n]+", " "), 1, 200)))))

                        local v1 = a3
                        local v2 = {action = "shop_button", failureType = "request"}

                        if v2 ~= nil then
                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1, v2)
                        else
                            sendBuildExperienceEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", v1)
                        end

                        u132(nil)
                        u142(u43.optionsUpdateError)
                    end
                end)):finally(function()
                    -- Line: 973
                    -- upvalues: a4 (upval), a5 (upval), u155 (upval), u10 (val), u122 (upval)
                    if a4.current == a5 and u155.current == u10 then
                        u155.current = nil
                        u122(false)
                    end
                end)
            end
        end,
        v8
    )
    v7 = if u126 ~= nil then if not u126 then "AllOff" else "AllOn" else u64
    v8 = {loadStatus = v1, canMonetize = u112}
    v9 = u112

    if v9 then
        v9 = false

        if a1.onUpdateManagedPricing ~= nil then
            v9 = false

            if #u46 > 0 then
                v9 = v7 ~= "Unavailable"
            end
        end
    end

    v8.canChangeManagedPricing = v9
    v8.managedPricingState = v7
    v8.managedPricingSupportingText = if #u46 ~= 0 then
        nil
    else
        if v7 == "Unavailable" then nil else u43.noEligibleProducts
    v9 = if u131 == nil then u73 else u131
    v8.shopButtonEnabled = v9
    v8.isManagedPricingPending = u116
    v8.isShopButtonPending = u121
    v8.managedPricingError = v2
    v8.shopButtonError = v3
    v8.showAcknowledgement = v4
    v8.onManagedPricingChanged = v5
    v8.onShopButtonChanged = v6

    function v8.onConfirmManagedPricing() -- Line: 1015; upvalues: u236 (val)
        u236(true, true)
    end

    function v8.onCancelManagedPricing() -- Line: 1018; upvalues: u116 (val), u147 (val)
        if not u116 then
            u147(false)
        end
    end

    onRetryOptions = a1.onRetryOptions
        or function() -- Line: 1023
        end
    v8.onRetry = onRetryOptions
    v8.labels = u43

    return v8
end

local function getRegionalPricingViewState(a1, a2, a3, a4, a5)
    -- Line: 1028
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val)
    -- types: a1: table, a3: boolean, a4: boolean
    local v1
    local v2 = if FFlagBuildExperienceMonetizationManageKinds then
        getProductKindCapabilities(if a2 == nil then nil else a2.productKind)
    else
        nil
    local v3 = if not FFlagBuildExperienceMonetizationKindRegionalPricing then
        nil
    else
        if v2 == nil then nil else if not v2.regionalPricing then nil else v2
    local priceInRobux = if a2 == nil then nil else a2.priceInRobux
    local v4 = {
        canUpdate = if v3 == nil then
            a1.onUpdateProductManagedPricing ~= nil
        else
            a1.onUpdateProductKindManagedPricing ~= nil,
    }

    if not FFlagBuildExperienceMonetizationKindRegionalPricing then
        v1 = nil
    else
        v1 = a3

        if v1 then
            v1 = false

            if v3 ~= nil then
                v1 = a1.onUpdateProductKindManagedPricing ~= nil
            end
        end
    end

    v4.canChangeKind = v1
    v4.errorLabel = if v3 == nil then
        nil
    else
        if not a4 then
            nil
        else
            if priceInRobux ~= nil then a5.updateError else a5.kindPriceRequiredForRegionalPricing

    return v4
end

local function getInitialSelection(a1, a2)
    -- Line: 1052
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), FFlagBuildExperienceMonetizationProductEditing (val)
    -- types: a1: table, a2: table
    local initialMode = if FFlagBuildExperienceMonetizationNativeUI then
        a1.initialMode
    else
        if a1.initialMode == "options" then nil else a1.initialMode

    if initialMode == "detail" then
        return initialMode, a2[1]
    end

    if FFlagBuildExperienceMonetizationProductEditing and initialMode == "edit" then
        return initialMode, a2[1]
    end

    return initialMode, nil
end

local function useMonetizationLocalization()
    -- Line: 1064
    -- upvalues: useLocalization (val), FFlagBuildExperienceDeveloperProductContext (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val)
    return useLocalization({
        composerPlaceholder = if not FFlagBuildExperienceDeveloperProductContext then
            nil
        else
            LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER,
        title = LocalizationStrings.MONETIZATION_TITLE,
        emptyTitle = LocalizationStrings.MONETIZATION_EMPTY_TITLE,
        emptyDescription = LocalizationStrings.MONETIZATION_EMPTY_DESCRIPTION,
        emptyCreateProduct = LocalizationStrings.MONETIZATION_EMPTY_CREATE_PRODUCT,
        createProductPrompt = LocalizationStrings.MONETIZATION_CREATE_PRODUCT_PROMPT,
        pricing = LocalizationStrings.MONETIZATION_PRICING,
        regionalPricing = LocalizationStrings.MONETIZATION_REGIONAL_PRICING,
        loading = LocalizationStrings.MONETIZATION_LOADING,
        loadErrorTitle = LocalizationStrings.BUILD_ELIGIBILITY_ERROR_TITLE,
        loadErrorDescription = LocalizationStrings.CHAT_ERROR_UPSTREAM_UNAVAILABLE,
        updateError = LocalizationStrings.CHAT_DEFAULT_FAILURE,
        retry = LocalizationStrings.MONETIZATION_RETRY,
        availableForPurchase = LocalizationStrings.MONETIZATION_AVAILABLE_FOR_PURCHASE,
        edit = LocalizationStrings.MONETIZATION_EDIT,
        editProduct = LocalizationStrings.MONETIZATION_EDIT_PRODUCT,
        name = LocalizationStrings.MONETIZATION_NAME,
        description = LocalizationStrings.MONETIZATION_DESCRIPTION,
        price = LocalizationStrings.MONETIZATION_PRICE,
        cancel = LocalizationStrings.MONETIZATION_CANCEL,
        save = LocalizationStrings.MONETIZATION_SAVE,
        nameRequiredError = LocalizationStrings.MONETIZATION_NAME_REQUIRED_ERROR,
        nameLengthError = LocalizationStrings.MONETIZATION_NAME_LENGTH_ERROR,
        descriptionLengthError = LocalizationStrings.MONETIZATION_DESCRIPTION_LENGTH_ERROR,
        priceError = LocalizationStrings.MONETIZATION_PRICE_ERROR,
        priceRequiredForSale = LocalizationStrings.MONETIZATION_PRICE_REQUIRED_FOR_SALE,
        moderationError = LocalizationStrings.MONETIZATION_MODERATION_ERROR,
        kindPriceRequiredForSale = if not FFlagBuildExperienceMonetizationManageKinds then
            nil
        else
            LocalizationStrings.MONETIZATION_PRICE_REQUIRED_FOR_KIND_SALE,
        kindPriceRequiredForRegionalPricing = if not FFlagBuildExperienceMonetizationKindRegionalPricing then
            nil
        else
            LocalizationStrings.MONETIZATION_PRICE_REQUIRED_FOR_REGIONAL_PRICING,
    })
end

return function(a1)
    -- Line: 1105
    -- upvalues: useMonetizationLocalization (val), u122 (val), FFlagBuildExperienceMonetizationNativeUI (val)
    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (val), React (val), u165 (val), useOptionsState (val)
    -- upvalues: FFlagBuildExperienceMonetizationMultiKind (val), noop (val), applyProductOverrides (val), u163 (val)
    -- upvalues: useManageProductState (val), sendBuildExperienceEvent (val), clearReadBackOverrides (val)
    -- upvalues: FFlagBuildExperienceMonetizationManageKinds (val), getProductKindCapabilities (val)
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val), formatError (val)
    -- upvalues: resolveProductEditSubmit (val), validateProductEdit (val), applyProductEditResult (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), FFlagBuildExperienceDeveloperProductContext (val)
    -- upvalues: useOnScreenKeyboardHeight (val), GetBuildPromptDraftStore (val), productResourceUrl (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), useDictationTelemetryGranularity (val), u107 (val)
    -- upvalues: FFlagBuildChatLimitAndroidComposerText (val), limitComposerText (val)
    -- upvalues: FFlagBuildExperienceSingleLineComposer (val), getRegionalPricingViewState (val), getKindEditState (val)
    -- types: a1: table
    local editDescription, editName, editPrice, id, identity, identity_2, initialMode, isProductEditPending,
        isProductSaleStatusPending, kindPriceRequiredForSale, onComposerActivated, priceInRobux, productEditError,
        productKind, productKind_2, productKind_3, productSaleStatusError, products, selectedProductIdRef,
        setEditDescription, setEditName, setEditPrice, setIsProductEditPending, setIsProductSaleStatusPending,
        setProductEditError, setProductSaleStatusError, u115, u121, u122_2, u1253, u158, u1607, u175, u179, u180,
        u185, u189, u199, u230, u238, u246, u269, u426, u440, u663, u670, u671, u675, u860, u993, useCallback,
        useCallback_11, useCallback_12, useCallback_13, useCallback_14, useCallback_15, useCallback_4, useCallback_5,
        useEffect_4, useLayoutEffect_2, useMemo, useMemo_2, useState, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33,
        v34, v35, v36, v37
    local dispatch = 0

    while true do
        if dispatch < 95 then
            if dispatch < 50 then
                if dispatch < 22 then
                    if dispatch < 11 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    u1607 = useMonetizationLocalization()
                                    products = a1.products
                                    dispatch = if products then 2 else 1
                                else
                                    products = u122
                                    dispatch = 2
                                end
                            elseif dispatch < 3 then
                                dispatch = if FFlagBuildExperienceMonetizationNativeUI then 4 else 3
                            elseif dispatch < 4 then
                                dispatch = if a1.initialMode == "options" then 5 else 4
                            else
                                initialMode = a1.initialMode
                                dispatch = 6
                            end
                        elseif dispatch < 8 then
                            if dispatch < 6 then
                                initialMode = nil
                                dispatch = 6
                            else
                                dispatch = if dispatch < 7 then
                                    if initialMode == "detail" then 9 else 7
                                else
                                    if not FFlagBuildExperienceMonetizationProductEditing then 10 else 8
                            end
                        elseif dispatch < 9 then
                            dispatch = if initialMode ~= "edit" then 10 else 9
                        else
                            v26 = if dispatch < 10 then products[1] else nil
                            dispatch = 11
                        end
                    elseif dispatch < 16 then
                        if dispatch < 13 then
                            if dispatch < 12 then
                                u238 = initialMode
                                u199 = v26
                                useMemo = React.useMemo
                                v36 = {
                                    a1.placeId or 0,
                                    a1.sessionId or "",
                                    a1.universeId or 0,
                                }
                                u860 = useMemo(
                                    function() -- Line: 1109; upvalues: a1 (val)
                                        return {
                                            universeId = a1.universeId,
                                            placeId = a1.placeId,
                                            conversationId = a1.sessionId,
                                        }
                                    end,
                                    v36
                                )
                                useMemo_2 = React.useMemo
                                v37 = {a1.universeId or 0}
                                u440 = useMemo_2(
                                    function() -- Line: 1119
                                        return {}
                                    end,
                                    v37
                                )
                                u426 = React.useRef(nil)
                                v1 = {u440}

                                React.useLayoutEffect(
                                    function() -- Line: 1123; upvalues: u426 (val), u440 (val)
                                        u426.current = u440
                                        return function() -- Line: 1125; upvalues: u426 (upval), u440 (upval)
                                            if u426.current == u440 then
                                                u426.current = nil
                                            end
                                        end
                                    end,
                                    v1
                                )

                                v37 = u165
                                dispatch = if not FFlagBuildExperienceMonetizationNativeUI then 13 else 12
                            else
                                v37 = useOptionsState(a1, products, u860, u426, u440)
                                dispatch = 13
                            end
                        elseif dispatch < 14 then
                            u1253 = not FFlagBuildExperienceMonetizationMultiKind
                            dispatch = if u1253 then 18 else 14
                        elseif dispatch < 15 then
                            u1253 = false
                            dispatch = if a1.permissionLoadStatus ~= "Ready" then 18 else 15
                        else
                            dispatch = if a1.permissionCanMonetize == true then 17 else 16
                        end
                    elseif dispatch < 19 then
                        if dispatch < 17 then
                            u1253 = false
                            dispatch = 18
                        elseif dispatch < 18 then
                            u1253 = true
                            dispatch = 18
                        else
                            dispatch = if not (#products > 0) then 20 else 19
                        end
                    elseif dispatch < 20 then
                        u246 = "catalog"
                        dispatch = 21
                    elseif dispatch < 21 then
                        u246 = "empty"
                        dispatch = 21
                    else
                        u993, u230 = React.useState(u238 or u246)
                        v2, u269 = React.useState(u199)
                        u158 = nil
                        u115 = noop
                        u121 = {}
                        u122_2 = noop
                        dispatch = if not FFlagBuildExperienceMonetizationMultiKind then 27 else 22
                    end
                elseif dispatch < 38 then
                    if dispatch < 27 then
                        if dispatch < 24 then
                            if dispatch < 23 then
                                useState = React.useState
                                dispatch = if u199 == nil then 25 else 23
                            else
                                identity = u199.identity
                                dispatch = if identity then 26 else 24
                            end
                        elseif dispatch < 25 then
                            identity = u199.id
                            dispatch = 26
                        elseif dispatch < 26 then
                            identity = nil
                            dispatch = 26
                        else
                            v3, v4 = useState(identity)
                            u158 = v3
                            u115 = v4
                            v3, v4 = React.useState({})
                            u121 = v3
                            u122_2 = v4
                            dispatch = 27
                        end
                    elseif dispatch < 30 then
                        if dispatch < 28 then
                            dispatch = if not FFlagBuildExperienceMonetizationMultiKind then 37 else 28
                        elseif dispatch < 29 then
                            v4 = u158
                            dispatch = if v4 ~= nil then 30 else 29
                        else
                            v3 = nil
                            dispatch = 38
                        end
                    elseif dispatch < 36 then
                        v5 = products
                        v6 = nil
                        v7 = nil
                        local dispatchExit = nil

                        for k, n in v5, v6, v7 do
                            local dispatch2 = 31

                            while true do
                                if not (dispatch2 < 33) then
                                    if not (dispatch2 < 34) then
                                        v3 = n
                                        dispatchExit = 38
                                        break
                                    end

                                    if identity_2 ~= v4 then
                                        break
                                    else
                                        dispatch2 = 34
                                    end
                                elseif dispatch2 < 32 then
                                    identity_2 = n.identity
                                    dispatch2 = if identity_2 then 33 else 32
                                else
                                    identity_2 = n.id
                                    dispatch2 = 33
                                end
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = if dispatchExit == 38 then 38 else 36
                    else
                        if dispatch < 37 then end

                        v3 = nil
                        dispatch = 38
                    end
                elseif dispatch < 44 then
                    if dispatch < 41 then
                        if dispatch < 39 then
                            dispatch = if not FFlagBuildExperienceMonetizationMultiKind then 45 else 39
                        elseif dispatch < 40 then
                            dispatch = if v3 == nil then 44 else 40
                        else
                            v4 = applyProductOverrides
                            dispatch = if u158 == nil then 42 else 41
                        end
                    elseif dispatch < 42 then
                        v6 = u121[u158]
                        dispatch = 43
                    elseif dispatch < 43 then
                        v6 = nil
                        dispatch = 43
                    else
                        u175 = v4(v3, v6)
                        dispatch = 46
                    end
                elseif dispatch < 47 then
                    if dispatch < 45 then
                        u175 = nil
                        dispatch = 46
                    elseif dispatch < 46 then
                        u175 = v2
                        dispatch = 46
                    else
                        u179, u180 = React.useState(false)
                        v7, u185 = React.useState(false)
                        u189 = React.useRef(nil)
                        v8 = u163
                        dispatch = if not FFlagBuildExperienceMonetizationProductEditing then 48 else 47
                    end
                elseif dispatch < 48 then
                    v8 = useManageProductState(u199)
                    dispatch = 48
                elseif dispatch < 49 then
                    selectedProductIdRef = v8.selectedProductIdRef
                    isProductSaleStatusPending = v8.isProductSaleStatusPending
                    setIsProductSaleStatusPending = v8.setIsProductSaleStatusPending
                    productSaleStatusError = v8.productSaleStatusError
                    setProductSaleStatusError = v8.setProductSaleStatusError
                    isProductEditPending = v8.isProductEditPending
                    setIsProductEditPending = v8.setIsProductEditPending
                    productEditError = v8.productEditError
                    setProductEditError = v8.setProductEditError
                    editName = v8.editName
                    setEditName = v8.setEditName
                    editDescription = v8.editDescription
                    setEditDescription = v8.setEditDescription
                    editPrice = v8.editPrice
                    setEditPrice = v8.setEditPrice
                    useLayoutEffect_2 = React.useLayoutEffect
                    v11 = {a1.universeId or 0}

                    useLayoutEffect_2(
                        function()
                            -- Line: 1190
                            -- upvalues: u189 (val), u230 (val), u238 (val), u246 (val)
                            -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), u115 (ref), u199 (val)
                            -- upvalues: u122_2 (ref), u269 (val), u180 (val), u185 (val)
                            -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval)
                            -- upvalues: selectedProductIdRef (val), setIsProductSaleStatusPending (val)
                            -- upvalues: setProductSaleStatusError (val), setIsProductEditPending (val)
                            -- upvalues: setProductEditError (val), setEditName (val), setEditDescription (val)
                            -- upvalues: setEditPrice (val)
                            u189.current = nil
                            u230(u238 or u246)

                            if not FFlagBuildExperienceMonetizationMultiKind then
                                u269(u199)
                            else
                                u115(if u199 == nil then nil else u199.identity or u199.id)
                                u122_2({})
                            end

                            u180(false)
                            u185(false)

                            if FFlagBuildExperienceMonetizationProductEditing then
                                selectedProductIdRef.current = if u199 == nil then
                                    nil
                                else
                                    u199.identity or u199.id
                                setIsProductSaleStatusPending(false)
                                setProductSaleStatusError(false)
                                setIsProductEditPending(false)
                                setProductEditError(nil)
                                setEditName(if u199 == nil then "" else u199.name)
                                setEditDescription(if u199 == nil then "" else u199.description)
                                setEditPrice(if u199 == nil or u199.priceInRobux == nil then "" else tostring(u199.priceInRobux))
                            end
                        end,
                        v11
                    )

                    v11 = {u860}
                    React.useEffect(
                        function() -- Line: 1218; upvalues: u860 (val), sendBuildExperienceEvent (upval)
                            local v1 = {source = "monetization_page"}

                            if v1 ~= nil then
                                sendBuildExperienceEvent("MONETIZATION_ENTRY_CLICK", u860, v1)
                            else
                                sendBuildExperienceEvent("MONETIZATION_ENTRY_CLICK", u860)
                            end

                            sendBuildExperienceEvent("MONETIZATION_PAGE_IMPRESSION", u860)
                        end,
                        v11
                    )

                    v11 = {u246, u238, u993}
                    React.useEffect(
                        function() -- Line: 1223; upvalues: u238 (val), u993 (val), u246 (val), u230 (val)
                            if u238 == nil then
                                if u993 == "catalog" then
                                    if u993 ~= u246 then
                                        u230(u246)
                                    end
                                elseif u993 == "empty" and u993 ~= u246 then
                                    u230(u246)
                                end
                            end
                        end,
                        v11
                    )

                    dispatch = if not FFlagBuildExperienceMonetizationMultiKind then 50 else 49
                else
                    v11 = {u246, u121, products, u158}
                    React.useEffect(
                        function()
                            -- Line: 1231
                            -- upvalues: u158 (ref), products (val), selectedProductIdRef (val), u115 (ref), u230 (val)
                            -- upvalues: u246 (val), clearReadBackOverrides (upval), u121 (ref), u122_2 (ref)
                            if u158 ~= nil then
                                local v1 = u158

                                if v1 ~= nil then
                                    local identity
                                    local v2 = nil
                                    local v3 = nil

                                    for i, j in products, v2, v3 do
                                        identity = j.identity or j.id

                                        if identity == v1 then
                                            if j == nil then
                                                selectedProductIdRef.current = nil
                                                u115(nil)
                                                u230(u246)
                                            end

                                            clearReadBackOverrides(products, u121, u122_2)

                                            return
                                        end
                                    end
                                end

                                if true then
                                    selectedProductIdRef.current = nil
                                    u115(nil)
                                    u230(u246)
                                end
                            end

                            clearReadBackOverrides(products, u121, u122_2)
                        end,
                        v11
                    )

                    dispatch = 50
                end
            elseif dispatch < 72 then
                if dispatch < 61 then
                    if dispatch < 55 then
                        if dispatch < 52 then
                            if dispatch < 51 then
                                useCallback = React.useCallback
                                v11 = {}
                                dispatch = if not FFlagBuildExperienceMonetizationProductEditing then 52 else 51
                            else
                                v13 = isProductEditPending
                                dispatch = 53
                            end
                        elseif dispatch < 53 then
                            v13 = nil
                            dispatch = 53
                        elseif dispatch < 54 then
                            v11[1] = u246
                            v11[2] = v13
                            v11[3] = u993
                            v11[4] = u238
                            v11[5] = a1.onClose
                            v11[6] = u860
                            v11[7] = setProductEditError
                            v9 = useCallback(
                                function()
                                    -- Line: 1242
                                    -- upvalues: u860 (val), u993 (val), sendBuildExperienceEvent (upval)
                                    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval)
                                    -- upvalues: isProductEditPending (val), u189 (val), setProductEditError (val)
                                    -- upvalues: u230 (val), selectedProductIdRef (val)
                                    -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), u115 (ref)
                                    -- upvalues: u269 (val), u246 (val)
                                    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval), u238 (val), a1 (val)
                                    local v1 = {mode = tostring(u993)}

                                    if v1 ~= nil then
                                        sendBuildExperienceEvent("MONETIZATION_CLOSE_CLICK", u860, v1)
                                    else
                                        sendBuildExperienceEvent("MONETIZATION_CLOSE_CLICK", u860)
                                    end

                                    if FFlagBuildExperienceMonetizationProductEditing and u993 == "edit" then
                                        if not isProductEditPending and u189.current == nil then
                                            setProductEditError(nil)
                                            u230("detail")

                                            return
                                        end

                                        return
                                    end

                                    if u993 == "detail" then
                                        if FFlagBuildExperienceMonetizationProductEditing then
                                            selectedProductIdRef.current = nil
                                        end

                                        if not FFlagBuildExperienceMonetizationMultiKind then
                                            u269(nil)
                                        else
                                            u115(nil)
                                        end

                                        u230(u246)

                                        return
                                    end

                                    if FFlagBuildExperienceMonetizationNativeUI
                                        and u993 == "options"
                                        and u238 ~= "options" then
                                        u230(u246)
                                        return
                                    end

                                    a1.onClose()
                                end,
                                v11
                            )
                            v12 = {products, setProductEditError, setProductSaleStatusError, u860}
                            v10 = React.useCallback(
                                function(a1)
                                    -- Line: 1277
                                    -- upvalues: products (val), FFlagBuildExperienceMonetizationMultiKind (upval)
                                    -- upvalues: u860 (val), sendBuildExperienceEvent (upval)
                                    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval), u185 (val)
                                    -- upvalues: setProductSaleStatusError (val), setProductEditError (val)
                                    -- upvalues: selectedProductIdRef (val), u115 (ref), u269 (val), u230 (val)
                                    -- types: a1: string
                                    local identity, identity_2, v1, v2
                                    local v3 = nil
                                    local v4 = nil

                                    for i, j in products, v3, v4 do
                                        identity = j.identity or j.id

                                        if identity == v1 then
                                            v2 = {productId = j.id}

                                            if FFlagBuildExperienceMonetizationMultiKind then
                                                v2.productKind = j.productKind
                                            end

                                            if v2 ~= nil then
                                                sendBuildExperienceEvent("MONETIZATION_PRODUCT_CLICK", u860, v2)
                                            else
                                                sendBuildExperienceEvent("MONETIZATION_PRODUCT_CLICK", u860)
                                            end

                                            if FFlagBuildExperienceMonetizationProductEditing then
                                                u185(false)
                                                setProductSaleStatusError(false)
                                                setProductEditError(nil)
                                            end

                                            if FFlagBuildExperienceMonetizationProductEditing then
                                                identity_2 = j.identity or j.id
                                                selectedProductIdRef.current = identity_2
                                            end

                                            if not FFlagBuildExperienceMonetizationMultiKind then
                                                u269(j)
                                            else
                                                u115(v1)
                                            end

                                            u230("detail")

                                            return
                                        end
                                    end
                                end,
                                v12
                            )

                            function v11() -- Line: 1304
                            end

                            dispatch = if not FFlagBuildExperienceMonetizationNativeUI then 55 else 54
                        else
                            v11 = React.useCallback(
                                function() -- Line: 1307; upvalues: u230 (val)
                                    u230("options")
                                end,
                                {}
                            )
                            dispatch = 55
                        end
                    elseif dispatch < 58 then
                        if dispatch < 56 then
                            useCallback_4 = React.useCallback
                            v14 = {}
                            dispatch = if not FFlagBuildExperienceMonetizationProductEditing then 57 else 56
                        else
                            v17 = if dispatch < 57 then isProductSaleStatusPending else nil
                            dispatch = 58
                        end
                    elseif dispatch < 59 then
                        v14[1] = u1253
                        v14[2] = u179
                        v14[3] = v17
                        v14[4] = a1.onUpdateProductManagedPricing
                        v14[5] = u175
                        v14[6] = u860
                        v14[7] = u440
                        v14[8] = a1.onUpdateProductKindManagedPricing or false
                        v12 = useCallback_4(
                            function(a1_2)
                                -- Line: 1313
                                -- upvalues: u175 (val), a1 (val), FFlagBuildExperienceMonetizationManageKinds (upval)
                                -- upvalues: getProductKindCapabilities (upval)
                                -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (upval), u426 (val)
                                -- upvalues: u440 (val), u189 (val), u1253 (val), u179 (val)
                                -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval)
                                -- upvalues: isProductSaleStatusPending (val)
                                -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval), u185 (val), u860 (val)
                                -- upvalues: sendBuildExperienceEvent (upval)
                                -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), u122_2 (ref), u269 (val)
                                -- upvalues: u180 (val), formatError (upval), selectedProductIdRef (val)
                                -- types: a1_2: boolean
                                local u1 = u175
                                local v1 = if u1 == nil then nil else tonumber(u1.id)
                                local onUpdateProductManagedPricing = a1.onUpdateProductManagedPricing
                                local v2 = if FFlagBuildExperienceMonetizationManageKinds then
                                    getProductKindCapabilities(if u1 == nil then nil else u1.productKind)
                                else
                                    nil
                                local v3 = if not FFlagBuildExperienceMonetizationKindRegionalPricing then
                                    nil
                                else
                                    if v2 == nil then
                                        nil
                                    else
                                        if not v2.regionalPricing then nil else v2
                                local onUpdateProductKindManagedPricing = a1.onUpdateProductKindManagedPricing

                                if u426.current == u440 and u189.current == nil and u1 ~= nil then
                                    local v4 = false

                                    if u1 ~= nil then
                                        if u1.productKind == nil then
                                            v4 = u1.canManage ~= false
                                        else
                                            v4 = false

                                            if u1.productKind == "DeveloperProduct" then
                                                v4 = u1.canManage ~= false
                                            end
                                        end
                                    end

                                    if not v4 and v3 == nil then
                                        return
                                    end

                                    if u1253 then
                                        if v3 == nil then
                                            v4 = true

                                            if v1 ~= nil then
                                                v4 = onUpdateProductManagedPricing == nil
                                            end
                                        else
                                            v4 = onUpdateProductKindManagedPricing == nil
                                        end

                                        if not v4 and not u179 then
                                            if FFlagBuildExperienceMonetizationProductEditing
                                                and isProductSaleStatusPending then
                                                return
                                            end

                                            v4 = false

                                            if u1 ~= nil then
                                                v4 = true

                                                if u1.isArchived ~= true then
                                                    v4 = true

                                                    if u1.isImmutable ~= true then
                                                        v4 = u1.isInActivePriceOptimizationExperiment == true
                                                    end
                                                end
                                            end

                                            if not v4 then
                                                if FFlagBuildExperienceMonetizationNativeUI
                                                    and a1_2
                                                    and u1.priceInRobux == nil then
                                                    u185(true)
                                                    return
                                                end

                                                local u107 = {}
                                                u189.current = u107
                                                local productKind = if v3 == nil then
                                                    nil
                                                else
                                                    u1.productKind
                                                local v5 = u860
                                                local v6 = {isEnabled = tostring(a1_2), productId = u1.id, productKind = productKind}

                                                if v6 ~= nil then
                                                    sendBuildExperienceEvent("MONETIZATION_MANAGED_PRICING_CLICK", v5, v6)
                                                else
                                                    sendBuildExperienceEvent("MONETIZATION_MANAGED_PRICING_CLICK", v5)
                                                end

                                                local u139 = table.clone(u1)
                                                u139.isManagedPricingEnabled = a1_2

                                                if not FFlagBuildExperienceMonetizationMultiKind then
                                                    u269(u139)
                                                else
                                                    v6 = u122_2
                                                    local u143 = "managedPricing"

                                                    v6(function(a1) -- Line: 373; upvalues: u139 (val), u143 (val)
                                                        local identity = u139.identity or u139.id
                                                        local v1 = table.clone(
                                                            a1[identity] or {}
                                                        )
                                                        v1[u143] = u139
                                                        local v2 = table.clone(a1)
                                                        v2[identity] = v1

                                                        return v2
                                                    end)
                                                end

                                                u185(false)
                                                u180(true)

                                                ;(((if v3 == nil then onUpdateProductManagedPricing(v1, a1_2) else onUpdateProductKindManagedPricing(u1.productKind, u1.id, a1_2)):andThen(function()
                                                    -- Line: 1363
                                                    -- upvalues: u426 (upval), u440 (upval), u189 (upval), u107 (val)
                                                    -- upvalues: u860 (upval), u1 (val), productKind (val)
                                                    -- upvalues: sendBuildExperienceEvent (upval)
                                                    if u426.current == u440
                                                        and u189.current == u107 then
                                                        local v1 = u860
                                                        local v2 = {action = "managed_pricing", productId = u1.id, productKind = productKind}

                                                        if v2 == nil then
                                                            sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v1)
                                                            return
                                                        end

                                                        sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v1, v2)
                                                    end
                                                end)):catch(function(a1)
                                                    -- Line: 1376
                                                    -- upvalues: u426 (upval), u440 (upval), u189 (upval), u107 (val)
                                                    -- upvalues: u1 (val)
                                                    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval)
                                                    -- upvalues: formatError (upval)
                                                    -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval)
                                                    -- upvalues: u122_2 (upval), u860 (upval), productKind (val)
                                                    -- upvalues: sendBuildExperienceEvent (upval)
                                                    -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval)
                                                    -- upvalues: selectedProductIdRef (upval), u269 (upval)
                                                    -- upvalues: u185 (upval)
                                                    if u426.current == u440
                                                        and u189.current == u107 then
                                                        local v1, v2

                                                        if FFlagBuildExperienceMonetizationNativeUI then
                                                            v2 = string.gsub(formatError(a1), "[\r\n]+", " ")
                                                            local v3 = u1.productKind or "DeveloperProduct"

                                                            warn((("[%*] action=managed_pricing productId=%* failed=%*"):format(v3, u1.id, (string.sub(v2, 1, 200)))))
                                                        end

                                                        if FFlagBuildExperienceMonetizationMultiKind then
                                                            v1 = u122_2
                                                            local identity = u1.identity

                                                            if not identity then
                                                                identity = u1.id
                                                            end

                                                            local u36 = "managedPricing"
                                                            v1(function(a1)
                                                                -- Line: 384
                                                                -- upvalues: identity (val), u36 (val)
                                                                local v1 = a1[identity] or {}

                                                                if v1[u36] == nil then
                                                                    return a1
                                                                end

                                                                local v2 = table.clone(a1[identity])
                                                                v2[u36] = nil
                                                                v1 = table.clone(a1)
                                                                v1[identity] = v2

                                                                if next(v2) == nil then
                                                                    v1[identity] = nil
                                                                end

                                                                return v1
                                                            end)
                                                        end

                                                        v1 = u860
                                                        v2 = {action = "managed_pricing", productId = u1.id, productKind = productKind}

                                                        if v2 ~= nil then
                                                            sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1, v2)
                                                        else
                                                            sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1)
                                                        end

                                                        if not FFlagBuildExperienceMonetizationProductEditing then
                                                            if not FFlagBuildExperienceMonetizationMultiKind then
                                                                u269(u1)
                                                            end

                                                            u185(true)
                                                        else
                                                            local current = selectedProductIdRef.current
                                                            local identity_2 = u1.identity or u1.id

                                                            if current == identity_2 then
                                                                if not FFlagBuildExperienceMonetizationMultiKind then
                                                                    u269(u1)
                                                                end

                                                                u185(true)
                                                            end
                                                        end
                                                    end
                                                end)):finally(function()
                                                    -- Line: 1402
                                                    -- upvalues: u426 (upval), u440 (upval), u189 (upval), u107 (val)
                                                    -- upvalues: u180 (upval)
                                                    if u426.current == u440
                                                        and u189.current == u107 then
                                                        u189.current = nil
                                                        u180(false)
                                                    end
                                                end)
                                            end
                                        end
                                    end
                                end
                            end,
                            v14
                        )
                        useCallback_5 = React.useCallback
                        v15 = {
                            u1253,
                            u179,
                            isProductSaleStatusPending,
                            a1.onUpdateProductSaleStatus,
                            u175,
                            setIsProductSaleStatusPending,
                            setProductSaleStatusError,
                            u860,
                            u440,
                            a1.onUpdateProductKindSaleStatus or false,
                        }
                        v13 = useCallback_5(
                            function(a1_2)
                                -- Line: 1425
                                -- upvalues: u175 (val), a1 (val), FFlagBuildExperienceMonetizationManageKinds (upval)
                                -- upvalues: getProductKindCapabilities (upval)
                                -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval), u426 (val)
                                -- upvalues: u440 (val), u189 (val), u1253 (val), isProductSaleStatusPending (val)
                                -- upvalues: u179 (val), FFlagBuildExperienceMonetizationNativeUI (upval)
                                -- upvalues: setProductSaleStatusError (val), u860 (val)
                                -- upvalues: sendBuildExperienceEvent (upval)
                                -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), u122_2 (ref), u269 (val)
                                -- upvalues: setIsProductSaleStatusPending (val), formatError (upval)
                                -- upvalues: selectedProductIdRef (val)
                                -- types: a1_2: boolean
                                local u1 = u175
                                local v1 = if u1 == nil then nil else tonumber(u1.id)
                                local onUpdateProductSaleStatus = a1.onUpdateProductSaleStatus
                                local v2 = if FFlagBuildExperienceMonetizationManageKinds then
                                    getProductKindCapabilities(if u1 == nil then nil else u1.productKind)
                                else
                                    nil
                                local onUpdateProductKindSaleStatus = a1.onUpdateProductKindSaleStatus

                                if FFlagBuildExperienceMonetizationProductEditing
                                    and u426.current == u440
                                    and u189.current == nil
                                    and u1 ~= nil then
                                    local v3 = false

                                    if u1 ~= nil then
                                        if u1.productKind == nil then
                                            v3 = u1.canManage ~= false
                                        else
                                            v3 = false

                                            if u1.productKind == "DeveloperProduct" then
                                                v3 = u1.canManage ~= false
                                            end
                                        end
                                    end

                                    if not v3 and v2 == nil then
                                        return
                                    end

                                    if u1253 then
                                        if v2 == nil then
                                            v3 = true

                                            if v1 ~= nil then
                                                v3 = onUpdateProductSaleStatus == nil
                                            end
                                        else
                                            v3 = onUpdateProductKindSaleStatus == nil
                                        end

                                        if not v3 and not isProductSaleStatusPending and not u179 then
                                            v3 = false

                                            if u1 ~= nil then
                                                v3 = true

                                                if u1.isArchived ~= true then
                                                    v3 = true

                                                    if u1.isImmutable ~= true then
                                                        v3 = u1.isInActivePriceOptimizationExperiment == true
                                                    end
                                                end
                                            end

                                            if not v3 then
                                                local productKind, u124, u128, u96, v4, v5

                                                if FFlagBuildExperienceMonetizationNativeUI
                                                    and a1_2
                                                    and u1.priceInRobux == nil then
                                                    if v2 ~= nil and not v2.priceRequiredForSale then
                                                        u96 = {}
                                                        u189.current = u96
                                                        productKind = if v2 == nil then
                                                            nil
                                                        else
                                                            u1.productKind
                                                        v4 = u860
                                                        v5 = {isEnabled = tostring(a1_2), productId = u1.id, productKind = productKind}

                                                        if v5 ~= nil then
                                                            sendBuildExperienceEvent("MONETIZATION_SALE_STATUS_CLICK", v4, v5)
                                                        else
                                                            sendBuildExperienceEvent("MONETIZATION_SALE_STATUS_CLICK", v4)
                                                        end

                                                        u124 = table.clone(u1)
                                                        u124.isForSale = a1_2

                                                        if not FFlagBuildExperienceMonetizationMultiKind then
                                                            u269(u124)
                                                        else
                                                            v5 = u122_2
                                                            u128 = "saleStatus"

                                                            v5(function(a1)
                                                                -- Line: 373
                                                                -- upvalues: u124 (val), u128 (val)
                                                                local identity = u124.identity
                                                                    or u124.id
                                                                local v1 = table.clone(
                                                                    a1[identity] or {}
                                                                )
                                                                v1[u128] = u124
                                                                local v2 = table.clone(a1)
                                                                v2[identity] = v1

                                                                return v2
                                                            end)
                                                        end

                                                        setProductSaleStatusError(false)
                                                        setIsProductSaleStatusPending(true)

                                                        ;(((if v2 == nil then onUpdateProductSaleStatus(v1, a1_2) else onUpdateProductKindSaleStatus(u1.productKind, u1.id, a1_2)):andThen(function()
                                                            -- Line: 1481
                                                            -- upvalues: u426 (upval), u440 (upval), u189 (upval)
                                                            -- upvalues: u96 (val), u860 (upval), u1 (val)
                                                            -- upvalues: productKind (val)
                                                            -- upvalues: sendBuildExperienceEvent (upval)
                                                            if u426.current == u440
                                                                and u189.current == u96 then
                                                                local v1 = u860
                                                                local v2 = {action = "sale_status", productId = u1.id, productKind = productKind}

                                                                if v2 == nil then
                                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v1)
                                                                    return
                                                                end

                                                                sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v1, v2)
                                                            end
                                                        end)):catch(function(a1)
                                                            -- Line: 1494
                                                            -- upvalues: u426 (upval), u440 (upval), u189 (upval)
                                                            -- upvalues: u96 (val), u1 (val)
                                                            -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval)
                                                            -- upvalues: formatError (upval)
                                                            -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval)
                                                            -- upvalues: u122_2 (upval), u860 (upval), productKind (val)
                                                            -- upvalues: sendBuildExperienceEvent (upval)
                                                            -- upvalues: selectedProductIdRef (upval), u269 (upval)
                                                            -- upvalues: setProductSaleStatusError (upval)
                                                            if u426.current == u440
                                                                and u189.current == u96 then
                                                                local v1, v2

                                                                if FFlagBuildExperienceMonetizationNativeUI then
                                                                    v2 = string.gsub(formatError(a1), "[\r\n]+", " ")
                                                                    local v3 = u1.productKind
                                                                        or "DeveloperProduct"

                                                                    warn((("[%*] action=sale_status productId=%* failed=%*"):format(v3, u1.id, (string.sub(v2, 1, 200)))))
                                                                end

                                                                if FFlagBuildExperienceMonetizationMultiKind then
                                                                    v1 = u122_2
                                                                    local identity = u1.identity

                                                                    if not identity then
                                                                        identity = u1.id
                                                                    end

                                                                    local u36 = "saleStatus"
                                                                    v1(function(a1)
                                                                        -- Line: 384
                                                                        -- upvalues: identity (val), u36 (val)
                                                                        local v1 = a1[identity] or {}

                                                                        if v1[u36] == nil then
                                                                            return a1
                                                                        end

                                                                        local v2 = table.clone(a1[identity])
                                                                        v2[u36] = nil
                                                                        v1 = table.clone(a1)
                                                                        v1[identity] = v2

                                                                        if next(v2) == nil then
                                                                            v1[identity] = nil
                                                                        end

                                                                        return v1
                                                                    end)
                                                                end

                                                                v1 = u860
                                                                v2 = {action = "sale_status", productId = u1.id, productKind = productKind}

                                                                if v2 ~= nil then
                                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1, v2)
                                                                else
                                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1)
                                                                end

                                                                local current = selectedProductIdRef.current
                                                                local identity_2 = u1.identity or u1.id

                                                                if current == identity_2 then
                                                                    if not FFlagBuildExperienceMonetizationMultiKind then
                                                                        u269(u1)
                                                                    end

                                                                    setProductSaleStatusError(true)
                                                                end
                                                            end
                                                        end)):finally(function()
                                                            -- Line: 1517
                                                            -- upvalues: u426 (upval), u440 (upval), u189 (upval)
                                                            -- upvalues: u96 (val)
                                                            -- upvalues: setIsProductSaleStatusPending (upval)
                                                            if u426.current == u440
                                                                and u189.current == u96 then
                                                                u189.current = nil
                                                                setIsProductSaleStatusPending(false)
                                                            end
                                                        end)

                                                        return
                                                    end

                                                    setProductSaleStatusError(true)

                                                    return
                                                end

                                                u96 = {}
                                                u189.current = u96
                                                productKind = if v2 == nil then nil else u1.productKind
                                                v4 = u860
                                                v5 = {isEnabled = tostring(a1_2), productId = u1.id, productKind = productKind}

                                                if v5 ~= nil then
                                                    sendBuildExperienceEvent("MONETIZATION_SALE_STATUS_CLICK", v4, v5)
                                                else
                                                    sendBuildExperienceEvent("MONETIZATION_SALE_STATUS_CLICK", v4)
                                                end

                                                u124 = table.clone(u1)
                                                u124.isForSale = a1_2

                                                if not FFlagBuildExperienceMonetizationMultiKind then
                                                    u269(u124)
                                                else
                                                    v5 = u122_2
                                                    u128 = "saleStatus"

                                                    v5(function(a1) -- Line: 373; upvalues: u124 (val), u128 (val)
                                                        local identity = u124.identity or u124.id
                                                        local v1 = table.clone(
                                                            a1[identity] or {}
                                                        )
                                                        v1[u128] = u124
                                                        local v2 = table.clone(a1)
                                                        v2[identity] = v1

                                                        return v2
                                                    end)
                                                end

                                                setProductSaleStatusError(false)
                                                setIsProductSaleStatusPending(true)

                                                ;(((if v2 == nil then onUpdateProductSaleStatus(v1, a1_2) else onUpdateProductKindSaleStatus(u1.productKind, u1.id, a1_2)):andThen(function()
                                                    -- Line: 1481
                                                    -- upvalues: u426 (upval), u440 (upval), u189 (upval), u96 (val)
                                                    -- upvalues: u860 (upval), u1 (val), productKind (val)
                                                    -- upvalues: sendBuildExperienceEvent (upval)
                                                    if u426.current == u440 and u189.current == u96 then
                                                        local v1 = u860
                                                        local v2 = {action = "sale_status", productId = u1.id, productKind = productKind}

                                                        if v2 == nil then
                                                            sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v1)
                                                            return
                                                        end

                                                        sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v1, v2)
                                                    end
                                                end)):catch(function(a1)
                                                    -- Line: 1494
                                                    -- upvalues: u426 (upval), u440 (upval), u189 (upval), u96 (val)
                                                    -- upvalues: u1 (val)
                                                    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval)
                                                    -- upvalues: formatError (upval)
                                                    -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval)
                                                    -- upvalues: u122_2 (upval), u860 (upval), productKind (val)
                                                    -- upvalues: sendBuildExperienceEvent (upval)
                                                    -- upvalues: selectedProductIdRef (upval), u269 (upval)
                                                    -- upvalues: setProductSaleStatusError (upval)
                                                    if u426.current == u440 and u189.current == u96 then
                                                        local v1, v2

                                                        if FFlagBuildExperienceMonetizationNativeUI then
                                                            v2 = string.gsub(formatError(a1), "[\r\n]+", " ")
                                                            local v3 = u1.productKind or "DeveloperProduct"

                                                            warn((("[%*] action=sale_status productId=%* failed=%*"):format(v3, u1.id, (string.sub(v2, 1, 200)))))
                                                        end

                                                        if FFlagBuildExperienceMonetizationMultiKind then
                                                            v1 = u122_2
                                                            local identity = u1.identity

                                                            if not identity then
                                                                identity = u1.id
                                                            end

                                                            local u36 = "saleStatus"
                                                            v1(function(a1)
                                                                -- Line: 384
                                                                -- upvalues: identity (val), u36 (val)
                                                                local v1 = a1[identity] or {}

                                                                if v1[u36] == nil then
                                                                    return a1
                                                                end

                                                                local v2 = table.clone(a1[identity])
                                                                v2[u36] = nil
                                                                v1 = table.clone(a1)
                                                                v1[identity] = v2

                                                                if next(v2) == nil then
                                                                    v1[identity] = nil
                                                                end

                                                                return v1
                                                            end)
                                                        end

                                                        v1 = u860
                                                        v2 = {action = "sale_status", productId = u1.id, productKind = productKind}

                                                        if v2 ~= nil then
                                                            sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1, v2)
                                                        else
                                                            sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1)
                                                        end

                                                        local current = selectedProductIdRef.current
                                                        local identity_2 = u1.identity or u1.id

                                                        if current == identity_2 then
                                                            if not FFlagBuildExperienceMonetizationMultiKind then
                                                                u269(u1)
                                                            end

                                                            setProductSaleStatusError(true)
                                                        end
                                                    end
                                                end)):finally(function()
                                                    -- Line: 1517
                                                    -- upvalues: u426 (upval), u440 (upval), u189 (upval), u96 (val)
                                                    -- upvalues: setIsProductSaleStatusPending (upval)
                                                    if u426.current == u440 and u189.current == u96 then
                                                        u189.current = nil
                                                        setIsProductSaleStatusPending(false)
                                                    end
                                                end)
                                            end
                                        end
                                    end
                                end
                            end,
                            v15
                        )
                        v14 = a1.onUpdateProductKind or false
                        v17 = {
                            u1253,
                            v14,
                            u175,
                            setEditDescription,
                            setEditName,
                            setEditPrice,
                            setProductEditError,
                            u860,
                        }
                        v15 = React.useCallback(
                            function()
                                -- Line: 1543
                                -- upvalues: u175 (val), FFlagBuildExperienceMonetizationProductEditing (upval)
                                -- upvalues: a1 (val), FFlagBuildExperienceMonetizationManageKinds (upval)
                                -- upvalues: getProductKindCapabilities (upval), u1253 (val), u860 (val)
                                -- upvalues: sendBuildExperienceEvent (upval), setEditName (val)
                                -- upvalues: setEditDescription (val), setEditPrice (val), setProductEditError (val)
                                -- upvalues: u230 (val)
                                local v1 = u175

                                if FFlagBuildExperienceMonetizationProductEditing and v1 ~= nil then
                                    local v2
                                    local v3 = a1
                                    local v4 = false

                                    if v1 ~= nil then
                                        if v1.productKind == nil then
                                            v4 = v1.canManage ~= false
                                        else
                                            v4 = false

                                            if v1.productKind == "DeveloperProduct" then
                                                v4 = v1.canManage ~= false
                                            end
                                        end
                                    end

                                    if not v4 then
                                        v4 = FFlagBuildExperienceMonetizationProductEditing

                                        if v4 then
                                            v4 = (if FFlagBuildExperienceMonetizationManageKinds then
                                                getProductKindCapabilities(if v1 == nil then nil else v1.productKind)
                                            else
                                                nil)
                                                ~= nil
                                        end
                                    end

                                    if v4 then
                                        v4 = true

                                        if v3.onUpdateProductKind == nil then
                                            v2 = FFlagBuildExperienceMonetizationProductEditing

                                            if v2 then
                                                v2 = (if FFlagBuildExperienceMonetizationManageKinds then
                                                    getProductKindCapabilities(if v1 == nil then nil else v1.productKind)
                                                else
                                                    nil)
                                                    ~= nil
                                            end

                                            v4 = not v2
                                        end
                                    end

                                    if v4 and u1253 then
                                        v4 = false

                                        if v1 ~= nil then
                                            v4 = true

                                            if v1.isArchived ~= true then
                                                v4 = true

                                                if v1.isImmutable ~= true then
                                                    v4 = v1.isInActivePriceOptimizationExperiment == true
                                                end
                                            end
                                        end

                                        if not v4 then
                                            v4 = u860
                                            v3 = {productId = v1.id}
                                            v2 = FFlagBuildExperienceMonetizationProductEditing

                                            if v2 then
                                                v2 = (if FFlagBuildExperienceMonetizationManageKinds then
                                                    getProductKindCapabilities(if v1 == nil then nil else v1.productKind)
                                                else
                                                    nil)
                                                    ~= nil
                                            end

                                            if v2 and v1.productKind ~= nil then
                                                v3.productKind = v1.productKind
                                            end

                                            if v3 ~= nil then
                                                sendBuildExperienceEvent("MONETIZATION_EDIT_CLICK", v4, v3)
                                            else
                                                sendBuildExperienceEvent("MONETIZATION_EDIT_CLICK", v4)
                                            end

                                            setEditName(v1.name)
                                            setEditDescription(v1.description)
                                            setEditPrice(if v1.priceInRobux == nil then "" else tostring(v1.priceInRobux))
                                            setProductEditError(nil)
                                            u230("edit")
                                        end
                                    end
                                end
                            end,
                            v17
                        )
                        v16 = React.useCallback(
                            function(a1)
                                -- Line: 1573
                                -- upvalues: setEditName (val), setProductEditError (val)
                                -- types: a1: string
                                setEditName(a1)
                                setProductEditError(nil)
                            end,
                            {}
                        )
                        v17 = React.useCallback(
                            function(a1)
                                -- Line: 1577
                                -- upvalues: setEditDescription (val), setProductEditError (val)
                                -- types: a1: string
                                setEditDescription(a1)
                                setProductEditError(nil)
                            end,
                            {}
                        )
                        v18 = React.useCallback(
                            function(a1)
                                -- Line: 1581
                                -- upvalues: setEditPrice (val), setProductEditError (val)
                                -- types: a1: string
                                setEditPrice(a1)
                                setProductEditError(nil)
                            end,
                            {}
                        )
                        v21 = {isProductEditPending, u175, u860}
                        v19 = React.useCallback(
                            function()
                                -- Line: 1586
                                -- upvalues: isProductEditPending (val), u189 (val), u175 (val), u860 (val)
                                -- upvalues: sendBuildExperienceEvent (upval), setProductEditError (val), u230 (val)
                                if not isProductEditPending and u189.current == nil then
                                    local v1 = u860
                                    local v2 = if u175 == nil then nil else {productId = u175.id}

                                    if v2 ~= nil then
                                        sendBuildExperienceEvent("MONETIZATION_EDIT_CANCEL_CLICK", v1, v2)
                                    else
                                        sendBuildExperienceEvent("MONETIZATION_EDIT_CANCEL_CLICK", v1)
                                    end

                                    setProductEditError(nil)
                                    u230("detail")
                                end
                            end,
                            v21
                        )
                        useCallback_11 = React.useCallback
                        v22 = {
                            u1253,
                            editDescription,
                            editName,
                            editPrice,
                            isProductEditPending,
                            u1607.descriptionLengthError,
                            u1607.moderationError,
                            u1607.nameLengthError,
                            u1607.nameRequiredError,
                            u1607.priceError,
                            u1607.updateError,
                            a1.onUpdateProduct,
                            v14,
                            u175,
                            setIsProductEditPending,
                            setProductEditError,
                            setProductSaleStatusError,
                            u860,
                            u440,
                        }
                        v20 = useCallback_11(
                            function()
                                -- Line: 1607
                                -- upvalues: u175 (val), resolveProductEditSubmit (upval), a1 (val)
                                -- upvalues: FFlagBuildExperienceMonetizationProductEditing (upval), u426 (val)
                                -- upvalues: u440 (val), u189 (val), FFlagBuildExperienceMonetizationManageKinds (upval)
                                -- upvalues: getProductKindCapabilities (upval), u1253 (val), isProductEditPending (val)
                                -- upvalues: u860 (val), sendBuildExperienceEvent (upval), editName (val)
                                -- upvalues: validateProductEdit (upval), editDescription (val), editPrice (val)
                                -- upvalues: u1607 (val), setProductEditError (val), setIsProductEditPending (val)
                                -- upvalues: applyProductEditResult (upval)
                                -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval), u122_2 (ref), u269 (val)
                                -- upvalues: u185 (val), setProductSaleStatusError (val), selectedProductIdRef (val)
                                -- upvalues: u230 (val), FFlagBuildExperienceMonetizationNativeUI (upval)
                                -- upvalues: formatError (upval)
                                local u0 = u175
                                local v1 = if u0 == nil then nil else resolveProductEditSubmit(a1, u0)

                                if FFlagBuildExperienceMonetizationProductEditing
                                    and u426.current == u440
                                    and u189.current == nil
                                    and u0 ~= nil then
                                    local v2 = false

                                    if u0 ~= nil then
                                        if u0.productKind == nil then
                                            v2 = u0.canManage ~= false
                                        else
                                            v2 = false

                                            if u0.productKind == "DeveloperProduct" then
                                                v2 = u0.canManage ~= false
                                            end
                                        end
                                    end

                                    if not v2 then
                                        v2 = FFlagBuildExperienceMonetizationProductEditing

                                        if v2 then
                                            v2 = (if FFlagBuildExperienceMonetizationManageKinds then
                                                getProductKindCapabilities(if u0 == nil then nil else u0.productKind)
                                            else
                                                nil)
                                                ~= nil
                                        end
                                    end

                                    if v2 and u1253 and v1 ~= nil and not isProductEditPending then
                                        local u44 = {productId = u0.id}
                                        local v3 = FFlagBuildExperienceMonetizationProductEditing

                                        if v3 then
                                            v3 = (if FFlagBuildExperienceMonetizationManageKinds then
                                                getProductKindCapabilities(if u0 == nil then nil else u0.productKind)
                                            else
                                                nil)
                                                ~= nil
                                        end

                                        if v3 and u0.productKind ~= nil then
                                            u44.productKind = u0.productKind
                                        end

                                        v3 = u860

                                        if u44 ~= nil then
                                            sendBuildExperienceEvent("MONETIZATION_EDIT_SAVE_CLICK", v3, u44)
                                        else
                                            sendBuildExperienceEvent("MONETIZATION_EDIT_SAVE_CLICK", v3)
                                        end

                                        local v4 = if FFlagBuildExperienceMonetizationManageKinds then
                                            getProductKindCapabilities(if u0 == nil then nil else u0.productKind)
                                        else
                                            nil
                                        local editableName = true

                                        if v4 ~= nil then
                                            editableName = v4.editableName
                                        end

                                        local u104 = if not editableName then
                                            nil
                                        else
                                            string.match(editName, "^%s*(.-)%s*$") or ""
                                        local v5, u117 = validateProductEdit(u0, u104, editDescription, editPrice, u1607)

                                        if v5 ~= nil then
                                            setProductEditError(v5)
                                            return
                                        end

                                        local u121 = {}
                                        u189.current = u121

                                        setProductEditError(nil)
                                        setIsProductEditPending(true)

                                        ;(((v1({
                                            name = u104,
                                            description = editDescription,
                                            priceInRobux = u117,
                                        })):andThen(function(a1)
                                            -- Line: 1642
                                            -- upvalues: u426 (upval), u440 (upval), u189 (upval), u121 (val), u44 (val)
                                            -- upvalues: u860 (upval), sendBuildExperienceEvent (upval)
                                            -- upvalues: applyProductEditResult (upval), u0 (val), u104 (val)
                                            -- upvalues: editDescription (upval), u117 (val)
                                            -- upvalues: FFlagBuildExperienceMonetizationMultiKind (upval)
                                            -- upvalues: u122_2 (upval), u269 (upval), u185 (upval)
                                            -- upvalues: setProductSaleStatusError (upval), setProductEditError (upval)
                                            -- upvalues: u1607 (upval), selectedProductIdRef (upval), u230 (upval)
                                            -- types: a1: table
                                            if u426.current == u440 and u189.current == u121 then
                                                local v1 = table.clone(u44)
                                                v1.action = "product_details"
                                                local v2 = u860

                                                if v1 ~= nil then
                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v2, v1)
                                                else
                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", v2)
                                                end

                                                local u28, v3 = applyProductEditResult(u0, a1, u104, editDescription, u117)

                                                if not FFlagBuildExperienceMonetizationMultiKind then
                                                    u269(u28)
                                                else
                                                    local v4 = u122_2
                                                    local u32 = "details"

                                                    v4(function(a1) -- Line: 373; upvalues: u28 (val), u32 (val)
                                                        local identity = u28.identity or u28.id
                                                        local v1 = table.clone(
                                                            a1[identity] or {}
                                                        )
                                                        v1[u32] = u28
                                                        local v2 = table.clone(a1)
                                                        v2[identity] = v1

                                                        return v2
                                                    end)
                                                end

                                                u185(false)
                                                setProductSaleStatusError(false)

                                                if v3 then
                                                    setProductEditError(u1607.moderationError)
                                                    return
                                                end

                                                if not FFlagBuildExperienceMonetizationMultiKind then
                                                    u230("detail")
                                                else
                                                    local current = selectedProductIdRef.current
                                                    local identity = u0.identity or u0.id

                                                    if current == identity then
                                                        u230("detail")
                                                    end
                                                end
                                            end
                                        end)):catch(function(a1)
                                            -- Line: 1674
                                            -- upvalues: u426 (upval), u440 (upval), u189 (upval), u121 (val), u0 (val)
                                            -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval)
                                            -- upvalues: formatError (upval), u44 (val), u860 (upval)
                                            -- upvalues: sendBuildExperienceEvent (upval), setProductEditError (upval)
                                            -- upvalues: u1607 (upval)
                                            if u426.current == u440 and u189.current == u121 then
                                                local v1

                                                if FFlagBuildExperienceMonetizationNativeUI then
                                                    v1 = string.gsub(formatError(a1), "[\r\n]+", " ")
                                                    local v2 = u0.productKind or "DeveloperProduct"

                                                    warn((("[%*] action=product_details productId=%* failed=%*"):format(v2, u0.id, (string.sub(v1, 1, 200)))))
                                                end

                                                local v3 = table.clone(u44)
                                                v3.action = "product_details"
                                                v1 = u860

                                                if v3 ~= nil then
                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1, v3)
                                                else
                                                    sendBuildExperienceEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", v1)
                                                end

                                                setProductEditError(u1607.updateError)
                                            end
                                        end)):finally(function()
                                            -- Line: 1691
                                            -- upvalues: u426 (upval), u440 (upval), u189 (upval), u121 (val)
                                            -- upvalues: setIsProductEditPending (upval)
                                            if u426.current == u440 and u189.current == u121 then
                                                u189.current = nil
                                                setIsProductEditPending(false)
                                            end
                                        end)
                                    end
                                end
                            end,
                            v22
                        )
                        onComposerActivated = a1.onComposerActivated
                        dispatch = if onComposerActivated then 60 else 59
                    elseif dispatch < 60 then
                        onComposerActivated = a1.onClose
                        dispatch = 60
                    else
                        dispatch = if a1.canEditOnBuild ~= false then 62 else 61
                    end
                elseif dispatch < 66 then
                    if dispatch < 63 then
                        v22 = not (dispatch < 62)
                        dispatch = 63
                    elseif dispatch < 64 then
                        u663 = u1253
                        dispatch = if not FFlagBuildCheckGamePermissions then 70 else 64
                    elseif dispatch < 65 then
                        dispatch = if a1.permissionLoadStatus == nil then 70 else 65
                    else
                        v23 = false
                        dispatch = if a1.permissionLoadStatus ~= "Ready" then 69 else 66
                    end
                elseif dispatch < 69 then
                    if dispatch < 67 then
                        dispatch = if a1.permissionCanMonetize == true then 68 else 67
                    else
                        v23 = not (dispatch < 68)
                        dispatch = 69
                    end
                elseif dispatch < 70 then
                    u663 = v23
                    dispatch = 70
                elseif dispatch < 71 then
                    v23 = nil
                    v24 = nil
                    dispatch = if not FFlagBuildExperienceDeveloperProductContext then 105 else 71
                else
                    u670, u671 = React.useBinding("")
                    u675 = React.useRef(nil)
                    v24 = useOnScreenKeyboardHeight()
                    useEffect_4 = React.useEffect
                    v31 = {}
                    v32 = a1.universeId or 0
                    v33 = a1.sessionId or ""
                    dispatch = if u175 == nil then 73 else 72
                end
            elseif dispatch < 83 then
                if dispatch < 77 then
                    if dispatch < 74 then
                        id = if dispatch < 73 then u175.id else ""
                        dispatch = 74
                    elseif dispatch < 75 then
                        v31[1] = v32
                        v31[2] = v33
                        v31[3] = id
                        v31[4] = u671

                        useEffect_4(
                            function() -- Line: 1737; upvalues: u671 (val)
                                u671("")
                            end,
                            v31
                        )

                        useCallback_12 = React.useCallback
                        v31 = {
                            u670,
                            onComposerActivated,
                            u993,
                            a1.sessionId,
                            a1.universeId,
                            u175,
                            u671,
                        }
                        v29 = useCallback_12(
                            function()
                                -- Line: 1748
                                -- upvalues: u670 (val), u993 (val), u175 (val), a1 (val)
                                -- upvalues: GetBuildPromptDraftStore (upval), productResourceUrl (upval), u671 (val)
                                -- upvalues: u675 (val), onComposerActivated (val)
                                local v1 = string.match(u670:getValue(), "^%s*(.-)%s*$") or ""

                                if v1 ~= ""
                                    and u993 == "detail"
                                    and u175 ~= nil
                                    and a1.universeId ~= nil then
                                    (GetBuildPromptDraftStore()).queueDraft({
                                        autoSend = true,
                                        universeId = a1.universeId,
                                        sessionId = a1.sessionId,
                                        text = v1,
                                        resourceAttachments = {
                                            {
                                                type = "resource_link",
                                                mimeType = "application/json",
                                                name = u175.name,
                                                uri = productResourceUrl(a1.universeId, u175),
                                            },
                                        },
                                    })

                                    u671("")

                                    if u675.current ~= nil then
                                        u675.current.releaseFocus()
                                    end

                                    onComposerActivated()

                                    return true
                                end

                                return false
                            end,
                            v31
                        )
                        dispatch = if not FFlagBuildExperienceComposerDictation then 76 else 75
                    else
                        v30 = if dispatch < 76 then
                            useDictationTelemetryGranularity(a1.universeId, a1.placeId, a1.sessionId)
                        else
                            nil
                        dispatch = 77
                    end
                elseif dispatch < 80 then
                    if dispatch < 78 then
                        dispatch = if u993 ~= "detail" then 104 else 78
                    elseif dispatch < 79 then
                        dispatch = if u175 == nil then 104 else 79
                    else
                        v31 = false
                        dispatch = if u175 == nil then 85 else 80
                    end
                elseif dispatch < 81 then
                    dispatch = if u175.productKind == nil then 82 else 81
                elseif dispatch < 82 then
                    v31 = false
                    dispatch = if u175.productKind ~= "DeveloperProduct" then 85 else 82
                else
                    dispatch = if u175.canManage ~= false then 84 else 83
                end
            elseif dispatch < 89 then
                if dispatch < 86 then
                    if dispatch < 84 then
                        v31 = false
                        dispatch = 85
                    elseif dispatch < 85 then
                        v31 = true
                        dispatch = 85
                    else
                        dispatch = if v31 then 92 else 86
                    end
                elseif dispatch < 87 then
                    v31 = u107
                    dispatch = if not v31 then 92 else 87
                elseif dispatch < 88 then
                    v31 = false
                    dispatch = if u175 == nil then 92 else 88
                else
                    v31 = true
                    dispatch = if u175.productKind == "GamePass" then 92 else 89
                end
            elseif dispatch < 92 then
                if dispatch < 90 then
                    dispatch = if u175.productKind == "Subscription" then 91 else 90
                else
                    v31 = not (dispatch < 91)
                    dispatch = 92
                end
            elseif dispatch < 93 then
                dispatch = if not v31 then 104 else 93
            elseif dispatch < 94 then
                dispatch = if a1.universeId == nil then 104 else 94
            else
                v31 = {
                    isAssistantResponding = false,
                    canSendWhileResponding = false,
                    allowImageAttachments = false,
                    tracksExternalText = true,
                    composerText = u670,
                }
                dispatch = if not FFlagBuildChatLimitAndroidComposerText then 96 else 95
            end
        elseif dispatch < 140 then
            if dispatch < 117 then
                if dispatch < 106 then
                    if dispatch < 100 then
                        if dispatch < 97 then
                            v32 = if dispatch < 96 then
                                function(a1)
                                    -- Line: 1795
                                    -- upvalues: u671 (val), limitComposerText (upval)
                                    -- types: a1: string
                                    u671(limitComposerText(a1))
                                end
                            else
                                u671
                            dispatch = 97
                        elseif dispatch < 98 then
                            v31.onComposerChanged = v32
                            v31.placeholder = u1607.composerPlaceholder
                            v31.textBoxRef = u675
                            dispatch = if not FFlagBuildExperienceSingleLineComposer then 99 else 98
                        else
                            v32 = if dispatch < 99 then true else nil
                            dispatch = 100
                        end
                    elseif dispatch < 103 then
                        if dispatch < 101 then
                            v31.isSingleLine = v32
                            v31.onSend = v29

                            function v31.onStop() -- Line: 1807
                            end

                            v31.isReadOnly = not v22
                            dispatch = if not FFlagBuildExperienceComposerDictation then 102 else 101
                        else
                            v32 = if dispatch < 102 then "monetization_detail" else nil
                            dispatch = 103
                        end
                    elseif dispatch < 104 then
                        v31.dictationSurface = v32
                        v31.getDictationTelemetryGranularity = v30
                        v31.isDictationSurfaceVisible = a1.isDictationSurfaceVisible
                        v23 = v31
                        dispatch = 105
                    elseif dispatch < 105 then
                        v23 = nil
                        dispatch = 105
                    else
                        useCallback_13 = React.useCallback
                        v28 = {
                            onComposerActivated,
                            u1607.createProductPrompt,
                            u663,
                            a1.onCreateProduct,
                            a1.sessionId,
                            a1.universeId,
                            u860,
                        }
                        v25 = useCallback_13(
                            function()
                                -- Line: 1816
                                -- upvalues: u663 (ref), u860 (val), sendBuildExperienceEvent (upval), a1 (val)
                                -- upvalues: GetBuildPromptDraftStore (upval), u1607 (val), onComposerActivated (val)
                                if not u663 then
                                    return
                                end

                                sendBuildExperienceEvent("MONETIZATION_CREATE_CLICK", u860)

                                if a1.onCreateProduct ~= nil then
                                    a1.onCreateProduct()
                                    return
                                end

                                ;(GetBuildPromptDraftStore()).queueDraft({
                                    universeId = a1.universeId,
                                    sessionId = a1.sessionId,
                                    text = u1607.createProductPrompt,
                                })

                                onComposerActivated()
                            end,
                            v28
                        )
                        useCallback_14 = React.useCallback
                        v29 = {a1.onRetryCatalog, u860}
                        v27 = useCallback_14(
                            function() -- Line: 1842; upvalues: u860 (val), sendBuildExperienceEvent (upval), a1 (val)
                                sendBuildExperienceEvent("MONETIZATION_RETRY_CLICK", u860)

                                if a1.onRetryCatalog ~= nil then
                                    a1.onRetryCatalog()
                                end
                            end,
                            v29
                        )
                        v28 = nil
                        dispatch = if not FFlagBuildExperienceMonetizationMultiKind then 107 else 106
                    end
                elseif dispatch < 111 then
                    if dispatch < 108 then
                        if dispatch < 107 then
                            useCallback_15 = React.useCallback
                            v31 = {a1.onRetryCatalogSource, u860}
                            v28 = useCallback_15(
                                function(a1_2)
                                    -- Line: 1851
                                    -- upvalues: u860 (val), sendBuildExperienceEvent (upval), a1 (val)
                                    local v1 = {catalogKind = tostring(a1_2)}

                                    if v1 ~= nil then
                                        sendBuildExperienceEvent("MONETIZATION_RETRY_CLICK", u860, v1)
                                    else
                                        sendBuildExperienceEvent("MONETIZATION_RETRY_CLICK", u860)
                                    end

                                    if a1.onRetryCatalogSource ~= nil then
                                        a1.onRetryCatalogSource(a1_2)
                                    end
                                end,
                                v31
                            )
                            dispatch = 107
                        else
                            dispatch = if FFlagBuildExperienceMonetizationManageKinds then 109 else 108
                        end
                    elseif dispatch < 109 then
                        v29 = nil
                        dispatch = 113
                    elseif dispatch < 110 then
                        v29 = getProductKindCapabilities
                        dispatch = if u175 == nil then 111 else 110
                    else
                        productKind = u175.productKind
                        dispatch = 112
                    end
                elseif dispatch < 114 then
                    if dispatch < 112 then
                        productKind = nil
                        dispatch = 112
                    elseif dispatch < 113 then
                        v29 = v29(productKind)
                        dispatch = 113
                    else
                        dispatch = if u175 == nil then 115 else 114
                    end
                elseif dispatch < 115 then
                    priceInRobux = u175.priceInRobux
                    dispatch = 116
                elseif dispatch < 116 then
                    priceInRobux = nil
                    dispatch = 116
                else
                    v31 = getRegionalPricingViewState(a1, u175, u1253, v7, u1607)
                    v32 = getKindEditState(u175, u1253, a1)
                    v33 = {mode = u993}
                    dispatch = if not FFlagBuildExperienceDeveloperProductContext then 120 else 117
                end
            elseif dispatch < 128 then
                if dispatch < 122 then
                    if dispatch < 119 then
                        if dispatch < 118 then
                            dispatch = if u993 ~= "detail" then 119 else 118
                        else
                            v34 = v24
                            dispatch = 121
                        end
                    elseif dispatch < 120 then
                        v34 = 0
                        dispatch = 121
                    elseif dispatch < 121 then
                        v34 = nil
                        dispatch = 121
                    else
                        v33.keyboardHeight = v34
                        v33.chatActions = v23
                        v33.products = products
                        v33.catalogSources = a1.catalogSources
                        v34 = FFlagBuildExperienceMonetizationNativeUI
                        dispatch = if not v34 then 125 else 122
                    end
                elseif dispatch < 125 then
                    if dispatch < 123 then
                        dispatch = if a1.showOptions == true then 124 else 123
                    else
                        v34 = not (dispatch < 124)
                        dispatch = 125
                    end
                elseif dispatch < 126 then
                    v33.showOptions = v34
                    v33.optionsLoadStatus = v37.loadStatus
                    v33.canMonetize = v37.canMonetize
                    v33.canCreateProduct = u663
                    v33.canChangeManagedPricing = v37.canChangeManagedPricing
                    v33.managedPricingState = v37.managedPricingState
                    v33.managedPricingSupportingText = v37.managedPricingSupportingText
                    v33.shopButtonEnabled = v37.shopButtonEnabled
                    v33.isOptionsManagedPricingPending = v37.isManagedPricingPending
                    v33.isShopButtonPending = v37.isShopButtonPending
                    v33.managedPricingError = v37.managedPricingError
                    v33.shopButtonError = v37.shopButtonError
                    v33.showManagedPricingAcknowledgement = v37.showAcknowledgement
                    v33.disableDialogPortal = a1.disableDialogPortal
                    v33.selectedProduct = u175
                    v34 = true
                    dispatch = if a1.isProductDisabled == true then 146 else 126
                elseif dispatch < 127 then
                    v35 = false
                    dispatch = if u175 == nil then 132 else 127
                else
                    dispatch = if u175.productKind == nil then 129 else 128
                end
            elseif dispatch < 134 then
                if dispatch < 131 then
                    if dispatch < 129 then
                        v35 = false
                        dispatch = if u175.productKind ~= "DeveloperProduct" then 132 else 129
                    elseif dispatch < 130 then
                        dispatch = if u175.canManage ~= false then 131 else 130
                    else
                        v35 = false
                        dispatch = 132
                    end
                elseif dispatch < 132 then
                    v35 = true
                    dispatch = 132
                elseif dispatch < 133 then
                    dispatch = if v35 then 140 else 133
                else
                    v34 = false
                    dispatch = if FFlagBuildExperienceMonetizationManageKinds then 135 else 134
                end
            elseif dispatch < 137 then
                if dispatch < 135 then
                    v35 = nil
                    dispatch = 139
                elseif dispatch < 136 then
                    v35 = getProductKindCapabilities
                    dispatch = if u175 == nil then 137 else 136
                else
                    productKind_2 = u175.productKind
                    dispatch = 138
                end
            elseif dispatch < 138 then
                productKind_2 = nil
                dispatch = 138
            elseif dispatch < 139 then
                v35 = v35(productKind_2)
                dispatch = 139
            else
                dispatch = if v35 == nil then 146 else 140
            end
        elseif dispatch < 162 then
            if dispatch < 151 then
                if dispatch < 145 then
                    if dispatch < 142 then
                        if dispatch < 141 then
                            v34 = false
                            dispatch = if u175 == nil then 146 else 141
                        else
                            v34 = true
                            dispatch = if u175.isArchived == true then 146 else 142
                        end
                    elseif dispatch < 143 then
                        v34 = true
                        dispatch = if u175.isImmutable == true then 146 else 143
                    elseif dispatch < 144 then
                        dispatch = if u175.isInActivePriceOptimizationExperiment == true then 145 else 144
                    else
                        v34 = false
                        dispatch = 146
                    end
                elseif dispatch < 148 then
                    if dispatch < 146 then
                        v34 = true
                        dispatch = 146
                    elseif dispatch < 147 then
                        v33.isProductDisabled = v34
                        v33.isProductManagedPricingPending = u179
                        v33.isProductSaleStatusPending = isProductSaleStatusPending
                        v33.isProductEditPending = isProductEditPending
                        v33.canUpdateProductManagedPricing = v31.canUpdate
                        v34 = FFlagBuildExperienceMonetizationProductEditing
                        dispatch = if not v34 then 159 else 147
                    else
                        v34 = false
                        dispatch = if u175 == nil then 153 else 148
                    end
                elseif dispatch < 149 then
                    dispatch = if u175.productKind == nil then 150 else 149
                elseif dispatch < 150 then
                    v34 = false
                    dispatch = if u175.productKind ~= "DeveloperProduct" then 153 else 150
                else
                    dispatch = if u175.canManage ~= false then 152 else 151
                end
            elseif dispatch < 156 then
                if dispatch < 153 then
                    v34 = not (dispatch < 152)
                    dispatch = 153
                elseif dispatch < 154 then
                    dispatch = if not v34 then 159 else 154
                elseif dispatch < 155 then
                    v34 = u1253
                    dispatch = if not v34 then 159 else 155
                else
                    v34 = false
                    dispatch = if a1.onUpdateProductSaleStatus == nil then 159 else 156
                end
            elseif dispatch < 159 then
                if dispatch < 157 then
                    dispatch = if a1.onUpdateProduct ~= nil then 158 else 157
                else
                    v34 = not (dispatch < 158)
                    dispatch = 159
                end
            elseif dispatch < 160 then
                v33.canManageProduct = v34
                v33.canChangeKindManagedPricing = v31.canChangeKind
                v33.canEditKindProduct = v32.canEdit
                v33.canEditName = v32.canEditName
                v33.canEditPrice = v32.canEditPrice
                dispatch = if not FFlagBuildExperienceMonetizationManageKinds then 172 else 160
            elseif dispatch < 161 then
                v34 = u1253
                dispatch = if not v34 then 173 else 161
            else
                v34 = false
                dispatch = if FFlagBuildExperienceMonetizationManageKinds then 163 else 162
            end
        elseif dispatch < 173 then
            if dispatch < 167 then
                if dispatch < 164 then
                    if dispatch < 163 then
                        v35 = nil
                        dispatch = 167
                    else
                        v35 = getProductKindCapabilities
                        dispatch = if u175 == nil then 165 else 164
                    end
                elseif dispatch < 165 then
                    productKind_3 = u175.productKind
                    dispatch = 166
                elseif dispatch < 166 then
                    productKind_3 = nil
                    dispatch = 166
                else
                    v35 = v35(productKind_3)
                    dispatch = 167
                end
            elseif dispatch < 170 then
                if dispatch < 168 then
                    dispatch = if v35 == nil then 173 else 168
                elseif dispatch < 169 then
                    dispatch = if a1.onUpdateProductKindSaleStatus ~= nil then 170 else 169
                else
                    v34 = false
                    dispatch = 171
                end
            elseif dispatch < 171 then
                v34 = true
                dispatch = 171
            else
                if not (dispatch < 172) then
                    v34 = nil
                end

                dispatch = 173
            end
        elseif dispatch < 179 then
            if dispatch < 176 then
                if dispatch < 174 then
                    v33.canChangeSaleStatus = v34
                    v33.productManagedPricingError = v7
                    v33.productManagedPricingErrorLabel = v31.errorLabel
                    dispatch = if productSaleStatusError ~= false then 175 else 174
                else
                    v34 = not (dispatch < 175)
                    dispatch = 176
                end
            elseif dispatch < 177 then
                v33.productSaleStatusError = v34
                dispatch = if not FFlagBuildExperienceMonetizationManageKinds then 183 else 177
            else
                dispatch = if dispatch < 178 then
                    if not productSaleStatusError then 183 else 178
                else
                    if v29 == nil then 183 else 179
            end
        elseif dispatch < 182 then
            if dispatch < 180 then
                dispatch = if not v29.priceRequiredForSale then 182 else 180
            elseif dispatch < 181 then
                dispatch = if priceInRobux ~= nil then 182 else 181
            else
                kindPriceRequiredForSale = u1607.kindPriceRequiredForSale
                dispatch = 184
            end
        else
            if dispatch < 183 then
                kindPriceRequiredForSale = u1607.updateError
            else
                if not (dispatch < 184) then
                    v33.productSaleStatusErrorLabel = kindPriceRequiredForSale
                    v33.productEditError = productEditError
                    v33.editName = editName
                    v33.editDescription = editDescription
                    v33.editPrice = editPrice
                    v33.catalogStatus = a1.catalogStatus or "Ready"
                    v33.emptyTitle = u1607.emptyTitle
                    v33.emptyDescription = u1607.emptyDescription
                    v33.onClose = v9
                    v33.onOpenCreate = v25
                    v33.onOpenOptions = v11
                    v33.onManagedPricingChanged = v37.onManagedPricingChanged
                    v33.onShopButtonChanged = v37.onShopButtonChanged
                    v33.onConfirmManagedPricing = v37.onConfirmManagedPricing
                    v33.onCancelManagedPricing = v37.onCancelManagedPricing
                    v33.onRetryOptions = v37.onRetry
                    v33.onProductActivated = v10
                    v33.onProductManagedPricingChanged = v12
                    v33.onProductSaleStatusChanged = v13
                    v33.onOpenProductEdit = v15
                    v33.onEditNameChanged = v16
                    v33.onEditDescriptionChanged = v17
                    v33.onEditPriceChanged = v18
                    v33.onCancelProductEdit = v19
                    v33.onSaveProductEdit = v20
                    v33.onRetryCatalog = v27
                    v33.onRetryCatalogSource = v28
                    v33.labels = {
                        title = u1607.title,
                        options = v37.labels.options,
                        pricingOptions = v37.labels.pricingOptions,
                        pricingOptionsDescription = v37.labels.pricingOptionsDescription,
                        managedPricing = v37.labels.managedPricing,
                        managedPricingDescription = v37.labels.managedPricingDescription,
                        shopUI = v37.labels.shopUI,
                        shopButton = v37.labels.shopButton,
                        shopButtonDescription = v37.labels.shopButtonDescription,
                        optionsLoadError = v37.labels.optionsLoadError,
                        permissionDenied = v37.labels.permissionDenied,
                        mixed = v37.labels.mixed,
                        unavailable = v37.labels.unavailable,
                        noEligibleProducts = v37.labels.noEligibleProducts,
                        optionsUpdateError = v37.labels.optionsUpdateError,
                        partialUpdateError = v37.labels.partialUpdateError,
                        acknowledgementTitle = v37.labels.acknowledgementTitle,
                        acknowledgementDescription = v37.labels.acknowledgementDescription,
                        agree = v37.labels.agree,
                        emptyCreateProduct = u1607.emptyCreateProduct,
                        pricing = u1607.pricing,
                        regionalPricing = u1607.regionalPricing,
                        loading = u1607.loading,
                        loadErrorTitle = u1607.loadErrorTitle,
                        loadErrorDescription = u1607.loadErrorDescription,
                        retry = u1607.retry,
                        updateError = u1607.updateError,
                        availableForPurchase = u1607.availableForPurchase,
                        edit = u1607.edit,
                        editProduct = u1607.editProduct,
                        name = u1607.name,
                        description = u1607.description,
                        price = u1607.price,
                        priceError = u1607.priceError,
                        priceRequiredForSale = u1607.priceRequiredForSale,
                        cancel = u1607.cancel,
                        save = u1607.save,
                    }

                    return v33
                end

                kindPriceRequiredForSale = nil
            end

            dispatch = 184
        end
    end
end
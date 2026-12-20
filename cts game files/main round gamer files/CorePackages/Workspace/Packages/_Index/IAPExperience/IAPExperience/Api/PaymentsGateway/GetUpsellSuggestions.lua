-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Api.PaymentsGateway.GetUpsellSuggestions
-- Decompile time: 3.50 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Url = (require(Parent.Http)).Url
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local logger = require(Parent_2.Utility.logger)
local GetUpsellSuggestionsTypes = require(Parent_2.Api.PaymentsGateway.GetUpsellSuggestionsTypes)
local FStringIXPLayerMobileUpsell = require(Parent_2.Flags.FStringIXPLayerMobileUpsell)
local FFlagEnableRobuxUpsellPlusButtonExperiment = require(Parent_2.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment)
local u42 = Url.APIS_URL .. "payments-gateway/v1/products/get-upsell-suggestions"
local u48 = game:DefineFastFlag("EnableUpsellVirtualItemBadge", false)

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 23
    -- upvalues: u48 (val), logger (val), IXPServiceWrapper (val), FStringIXPLayerMobileUpsell (val)
    -- upvalues: FFlagEnableRobuxUpsellPlusButtonExperiment (val), u42 (val), HttpRbxApiService (val), HttpService (val)
    -- upvalues: GetUpsellSuggestionsTypes (val)
    -- types: a2: number, a3: number, a4: number, a5: number?, a6: string?, a7: number?, a8: string?, a9: boolean?
    local products, v1
    local badgingV2Variant = nil

    if u48 then
        logger.debug({message = "Virtual item flag is on"})

        local LayerData = IXPServiceWrapper:GetLayerData(FStringIXPLayerMobileUpsell)
        logger.debug({message = "Layer data", layerData = LayerData})

        if LayerData and LayerData.badgingV2Variant then
            badgingV2Variant = LayerData.badgingV2Variant
            IXPServiceWrapper:LogUserLayerExposure(FStringIXPLayerMobileUpsell)
        end
    end

    local u31 = {
        upsell_platform = a1,
        user_robux_balance = a2,
        attempt_robux_amount = a3,
        max_packages = a4,
        virtual_item_badge_variant = badgingV2Variant,
    }

    if FFlagEnableRobuxUpsellPlusButtonExperiment then
        u31.is_eligible_for_experiment = a9 == true
    end

    if a5 ~= nil then
        u31.item_product_id = a5
    end

    if a6 ~= nil then
        u31.item_name = a6
    end

    if a7 ~= nil then
        u31.universe_id = a7
    end

    if a8 ~= nil then
        u31.analytic_id = a8
    end

    logger.debug({message = "Making GetUpsellSuggestions API Call", url = u42, data = u31})

    local success, err = pcall(function()
        -- Line: 82
        -- upvalues: HttpRbxApiService (upval), u42 (upval), HttpService (upval), u31 (val)
        return HttpRbxApiService:PostAsyncFullUrl(u42, (HttpService:JSONEncode(u31)))
    end)
    logger.debug({message = "GetUpsellSuggestions API Response", response = err, success = success})

    if not success then
        return false, nil
    end

    local v2 = HttpService:JSONDecode(err)
    local v3 = {
        products = {},
        virtualItemBadgeType = v2.virtual_item_badge_type,
        experimentVariant = if not FFlagEnableRobuxUpsellPlusButtonExperiment then
            nil
        else
            GetUpsellSuggestionsTypes.normalizeExperimentVariant(v2.experiment_variant),
    }

    for i, v in ipairs(v2.products) do
        products = v3.products
        v1 = {
            productId = v.roblox_product_id,
            providerId = v.provider_product_id,
            productName = v.roblox_product_name,
            robuxAmount = v.robux_amount,
            robuxAmountBeforeBonus = v.robux_amount_before_bonus,
            price = v.price,
            badgeType = v.badge_type,
        }
        products[i] = v1
    end

    return true, v3
end
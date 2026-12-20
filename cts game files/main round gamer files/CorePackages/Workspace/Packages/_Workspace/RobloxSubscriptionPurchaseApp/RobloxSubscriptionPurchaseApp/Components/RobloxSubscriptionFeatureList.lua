-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionFeatureList
-- Decompile time: 31.93 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local LuauPolyfill = require(Parent.LuauPolyfill)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getPeriodTypeDisplayLabel = require(RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel)
local getFreeTrialOffer = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)
local getTrialUnlockDays = require(RobloxSubscriptionPurchaseApp.Utils.getTrialUnlockDays)
local isSupportedTrialPeriodType = require(RobloxSubscriptionPurchaseApp.Utils.isSupportedTrialPeriodType)
local SignalsReact = require(Parent.SignalsReact)
local u52 = game:DefineFastFlag("RobloxPlusUpdateDiscountIcons", false)
local FFlagRobloxPlusEnableNewFeatureList = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusEnableNewFeatureList)
local FFlagRobloxPlusTrialDiscountTiming = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusTrialDiscountTiming)
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FFlagRobloxPlusAppIconBenefit = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusAppIconBenefit)
local FFlagRobloxPlusSheetLayoutOptions = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local FFlagAppIconSelectionPage = require(Parent.SharedFlags).FFlagAppIconSelectionPage
local UniversalAppPolicy = if not FFlagRobloxPlusAppIconBenefit then
    nil
else
    require(Parent.UniversalAppPolicy)
local Array = LuauPolyfill.Array
local FeatureRow = require(script.Parent.FeatureRow)

require(RobloxSubscriptionPurchaseApp.types)

local View = Foundation.View
local IconName = Foundation.Enums.IconName

local function getVirtualTransactionDiscounts(a1) -- Line: 49
    if a1 and a1.VirtualTransactionDiscounts then
        local v1 = nil
        local v2 = nil

        for i, v in ipairs(a1.VirtualTransactionDiscounts) do
            if typeof(v) == "table" and typeof(v.PeriodIndex) == "number" then
                if v.PeriodIndex == 0 then
                    v1 = v1 or v
                elseif 0 < v.PeriodIndex then
                    if v2 == nil or v.PeriodIndex < v2.PeriodIndex then
                        v2 = v
                    end
                end
            end
        end

        return v1, v2
    end

    return nil, nil
end

local function getPrivateServerDiscount(a1) -- Line: 77; upvalues: Array (val)
    if a1 and a1.PrivateServerDiscounts then
        return Array.find(
            a1.PrivateServerDiscounts,
            function(a1) -- Line: 82
                local v1 = false

                if typeof(a1) == "table" then
                    v1 = false

                    if typeof(a1.PeriodIndex) == "number" then
                        v1 = a1.PeriodIndex == 0
                    end
                end

                return v1
            end
        )
    end

    return nil
end

return function(a1)
    -- Line: 87
    -- upvalues: RobloxSubscriptionStore (val), SignalsReact (val), getPeriodTypeDisplayLabel (val)
    -- upvalues: FFlagRobloxPlusTrialDiscountTiming (val), getFreeTrialOffer (val), isSupportedTrialPeriodType (val)
    -- upvalues: useLocalization (val), getVirtualTransactionDiscounts (val), Array (val), getTrialUnlockDays (val)
    -- upvalues: FFlagRobloxPlusAppIconBenefit (val), FFlagAppIconSelectionPage (val), UniversalAppPolicy (val)
    -- upvalues: FeatureRow (val), FFlagRobloxPlusSheetLayoutOptions (val), FFlagRobloxPlusEnableNewFeatureList (val)
    -- upvalues: IconName (val), u52 (val), React (val), View (val), FFlagEnablePlusReferralLandingSheet (val)
    -- types: a1: table
    local v1
    local v2 = SignalsReact.useSignalState((RobloxSubscriptionStore.get()).getRobloxSubscriptionProduct)
    local v3 = v2 and v2.PeriodType and tostring(v2.PeriodType) or ""
    local v4 = getPeriodTypeDisplayLabel(v3, true)
    local v5 = if not FFlagRobloxPlusTrialDiscountTiming then nil else getFreeTrialOffer(v2)
    local v6 = FFlagRobloxPlusTrialDiscountTiming

    if v6 then
        v6 = false

        if v5 ~= nil then
            v6 = isSupportedTrialPeriodType(v5.PeriodType)
        end
    end

    local v7 = useLocalization({periodType = v4})
    local ProductTypeDetails = v2
        and v2.ProductTypeDetails
            and v2.ProductTypeDetails.RobloxSubscriptionProductDetails
                and v2.ProductTypeDetails.RobloxSubscriptionProductDetails.FeatureConfig
    local v8, v9 = getVirtualTransactionDiscounts(ProductTypeDetails)
    local v10 = if not ProductTypeDetails then
        nil
    else
        if ProductTypeDetails.PrivateServerDiscounts then
            Array.find(
                ProductTypeDetails.PrivateServerDiscounts,
                function(a1) -- Line: 82
                    local v1 = false

                    if typeof(a1) == "table" then
                        v1 = false

                        if typeof(a1.PeriodIndex) == "number" then
                            v1 = a1.PeriodIndex == 0
                        end
                    end

                    return v1
                end
            )
        else
            nil
    local v11 = if not v6 then nil else getTrialUnlockDays(v5, v9 and v9.PeriodIndex, v3)
    local v12 = FFlagRobloxPlusAppIconBenefit
        and FFlagAppIconSelectionPage
            and UniversalAppPolicy.getAppFeaturePolicies().getShowAppIconSetting()
    local v13 = {
        robuxTransfersText = "Feature.RobloxSubscription.Label.BlackbirdTr",
        privateServerDiscountText = "Feature.RobloxSubscription.Label.BlackbirdPSDiscount",
        discountFeatureText = "Feature.RobloxSubscription.Description.Benefit.DiscountV2",
        baseVirtualTransactionDiscountText = {
            "Feature.RobloxSubscription.Label.BlackbirdVTDiscountFirst",
            discountPercent = v8 and v8.DiscountPercent or 0,
        },
    }
    local v14 = {
        "Feature.RobloxSubscription.Label.BlackbirdVTDiscountSecond",
        discountPercent = v9 and v9.DiscountPercent or 0,
    }
    v14.periodIndex = v9 and v9.PeriodIndex or 0
    v14.periodType = v7.periodType
    v13.nextVirtualTransactionDiscountText = v14
    v13.discountFeatureTextV3 = if not v6 then
        nil
    else
        {"Feature.RobloxSubscription.Description.Benefit.DiscountV3", trialUnlockDays = v11}
    v13.customizeFeatureText = if not v12 then
        "Feature.RobloxSubscription.Description.Benefit.Customize"
    else
        "Feature.RobloxSubscription.Description.Benefit.CustomizeWithAppIcon"
    local v15 = useLocalization(v13)
    local u586 = {}

    local function addRow(a1_2, a2)
        -- Line: 154
        -- upvalues: u586 (val), FeatureRow (upval), FFlagRobloxPlusSheetLayoutOptions (upval), a1 (val)
        table.insert(
            u586,
            (FeatureRow({
                layoutOrder = #u586 + 1,
                iconName = a1_2,
                text = a2,
                compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
            }))
        )
    end

    if FFlagRobloxPlusSheetLayoutOptions then
        local iconName, text
        local v16 = a1.leadingBenefits or {}
        v1 = nil
        local v17 = nil

        for i, j in v16, v1, v17 do
            iconName = j.iconName
            text = j.text

            table.insert(
                u586,
                (FeatureRow({
                    layoutOrder = #u586 + 1,
                    iconName = iconName,
                    text = text,
                    compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                }))
            )
        end
    end

    if not FFlagRobloxPlusEnableNewFeatureList then
        if v8 and typeof(v8.DiscountPercent) == "number" then
            local Tag_4 = if not u52 then IconName.TagSparkle else IconName.Tag
            local baseVirtualTransactionDiscountText_3 = v15.baseVirtualTransactionDiscountText

            table.insert(
                u586,
                (FeatureRow({
                    layoutOrder = #u586 + 1,
                    iconName = Tag_4,
                    text = baseVirtualTransactionDiscountText_3,
                    compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                }))
            )
        end

        if v9 and typeof(v9.DiscountPercent) == "number" and not a1.noPurchaseMethodRequired then
            local TagArrowUp = if not u52 then IconName.TagSparkleArrowUp else IconName.TagArrowUp
            local nextVirtualTransactionDiscountText = v15.nextVirtualTransactionDiscountText

            table.insert(
                u586,
                (FeatureRow({
                    layoutOrder = #u586 + 1,
                    iconName = TagArrowUp,
                    text = nextVirtualTransactionDiscountText,
                    compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                }))
            )
        end
    elseif not a1.noPurchaseMethodRequired then
        local Tag_3, baseVirtualTransactionDiscountText_2

        if not v8 then
            if v8 and not v9 then
                Tag_3 = IconName.Tag
                baseVirtualTransactionDiscountText_2 = v15.baseVirtualTransactionDiscountText

                table.insert(
                    u586,
                    (FeatureRow({
                        layoutOrder = #u586 + 1,
                        iconName = Tag_3,
                        text = baseVirtualTransactionDiscountText_2,
                        compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                    }))
                )
            end
        elseif v9 then
            local Tag_2 = IconName.Tag
            local discountFeatureTextV3 = if not v6 then
                v15.discountFeatureText
            else
                v15.discountFeatureTextV3

            table.insert(
                u586,
                (FeatureRow({
                    layoutOrder = #u586 + 1,
                    iconName = Tag_2,
                    text = discountFeatureTextV3,
                    compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                }))
            )
        elseif v8 and not v9 then
            Tag_3 = IconName.Tag
            baseVirtualTransactionDiscountText_2 = v15.baseVirtualTransactionDiscountText

            table.insert(
                u586,
                (FeatureRow({
                    layoutOrder = #u586 + 1,
                    iconName = Tag_3,
                    text = baseVirtualTransactionDiscountText_2,
                    compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                }))
            )
        end

        local PaintBrush = IconName.PaintBrush
        local customizeFeatureText = v15.customizeFeatureText

        table.insert(
            u586,
            (FeatureRow({
                layoutOrder = #u586 + 1,
                iconName = PaintBrush,
                text = customizeFeatureText,
                compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
            }))
        )
    elseif v8 then
        local Tag = IconName.Tag
        local baseVirtualTransactionDiscountText = v15.baseVirtualTransactionDiscountText

        table.insert(
            u586,
            (FeatureRow({
                layoutOrder = #u586 + 1,
                iconName = Tag,
                text = baseVirtualTransactionDiscountText,
                compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
            }))
        )
    end

    if v10 and typeof(v10.DiscountPercent) == "number" then
        local Controller = IconName.Controller
        local privateServerDiscountText = v15.privateServerDiscountText

        table.insert(
            u586,
            (FeatureRow({
                layoutOrder = #u586 + 1,
                iconName = Controller,
                text = privateServerDiscountText,
                compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
            }))
        )
    end

    if ProductTypeDetails and ProductTypeDetails.IsRobuxTransferEnabled then
        if not FFlagRobloxPlusSheetLayoutOptions or a1.showRobuxTransfer ~= false then
            local Robux = IconName.Robux
            local robuxTransfersText = v15.robuxTransfersText

            table.insert(
                u586,
                (FeatureRow({
                    layoutOrder = #u586 + 1,
                    iconName = Robux,
                    text = robuxTransfersText,
                    compact = if not FFlagRobloxPlusSheetLayoutOptions then nil else a1.dense,
                }))
            )
        end
    end

    local createElement = React.createElement
    v1 = {}
    v1.tag = if not FFlagEnablePlusReferralLandingSheet then
        if not FFlagRobloxPlusSheetLayoutOptions then
            "col auto-y size-full-0 align-x-left gap-medium padding-top-large"
        else
            if not a1.dense then
                "col auto-y size-full-0 align-x-left gap-medium padding-top-large"
            else
                "col auto-y size-full-0 align-x-left gap-small padding-top-small"
    else
        if a1.compact then
            "col auto-y size-full-0 align-x-left gap-small padding-top-small"
        else
            if not FFlagRobloxPlusSheetLayoutOptions then
                "col auto-y size-full-0 align-x-left gap-medium padding-top-large"
            else
                if not a1.dense then
                    "col auto-y size-full-0 align-x-left gap-medium padding-top-large"
                else
                    "col auto-y size-full-0 align-x-left gap-small padding-top-small"
    v1.LayoutOrder = a1.layoutOrder

    return createElement(View, v1, u586)
end
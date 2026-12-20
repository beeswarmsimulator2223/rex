-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AgentCard.AgentDevProductCard
-- Decompile time: 16.80 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDevProductRecovery = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)
local FoundationCloudAssets = if not FFlagBuildExperienceMonetizationNativeUI then
    nil
else
    require(Parent.FoundationCloudAssets)
local LocalizationRoactContext = Localization.LocalizationRoactContext
local useLocalization = Localization.Hooks.useLocalization
local AgentCard = require(script.Parent.AgentCard)
local devProductSummary = require(script.Parent.devProductSummary)
local summaryKeys = devProductSummary.summaryKeys
local createCardTitle = devProductSummary.createCardTitle
local summaryText = devProductSummary.summaryText
local AgentCardActions = require(script.Parent.AgentCardActions)
local ChatCardPriority = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(BuildExperience.Components.Chat.ChatCardEmphasis.useChatCardEmphasis)
local FFlagBuildExperienceMonetizationFailureCauses = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationFailureCauses)
local FFlagBuildExperienceMonetizationCardFixes = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationCardFixes)
local Button = Foundation.Button
local Image = Foundation.Image
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local assetId = nil

if FFlagBuildExperienceMonetizationNativeUI then
    FoundationCloudAssets.preloadAsset("pictograms/robux")

    assetId = FoundationCloudAssets.Assets["pictograms/robux"].assetId
end

return function(a1)
    -- Line: 71
    -- upvalues: React (val), LocalizationRoactContext (val), useLocalization (val), summaryKeys (val)
    -- upvalues: LocalizationStrings (val), FFlagBuildExperienceMonetizationNativeUI (val)
    -- upvalues: FFlagBuildExperienceDevProductRecovery (val), FFlagBuildExperienceMonetizationFailureCauses (val)
    -- upvalues: useChatCardEmphasis (val), ChatCardPriority (val), Sheet (val), Text (val), View (val), Image (val)
    -- upvalues: assetId (ref), summaryText (val), Button (val), InputSize (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val), AgentCardActions (val), devProductSummary (val), AgentCard (val)
    -- upvalues: createCardTitle (val), FFlagBuildExperienceMonetizationCardFixes (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = React.useContext(LocalizationRoactContext)
    local v9 = {
        title = summaryKeys(a1).title,
        approve = LocalizationStrings.AGENT_DEV_PRODUCT_APPROVE,
    }
    local MONETIZATION_CANCEL = if not FFlagBuildExperienceMonetizationNativeUI then
        LocalizationStrings.AGENT_DEV_PRODUCT_REJECT
    else
        LocalizationStrings.MONETIZATION_CANCEL
    v9.reject = MONETIZATION_CANCEL
    v9.defaultName = LocalizationStrings.AGENT_DEV_PRODUCT_DEFAULT_NAME
    v9.unavailablePrice = LocalizationStrings.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE
    v9.preview = if not FFlagBuildExperienceMonetizationNativeUI then
        nil
    else
        LocalizationStrings.GAME_CONFIGURATION_PREVIEW
    v9.create = if not FFlagBuildExperienceMonetizationNativeUI then
        nil
    else
        LocalizationStrings.MONETIZATION_EMPTY_CREATE_PRODUCT
    v9.error = if not FFlagBuildExperienceDevProductRecovery then
        nil
    else
        LocalizationStrings.BUILD_ELIGIBILITY_ERROR_TITLE
    v9.retry = if not FFlagBuildExperienceDevProductRecovery then
        nil
    else
        LocalizationStrings.MONETIZATION_RETRY
    v9.imageInReview = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_IMAGE_IN_REVIEW
    v9.imagePreparing = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_IMAGE_PREPARING
    v9.imageTooLarge = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_IMAGE_TOO_LARGE
    v9.imageTimedOut = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_IMAGE_TIMED_OUT
    v9.imageFailed = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_IMAGE_FAILED
    v9.moderated = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_MODERATION_ERROR
    v9.noUniverse = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_NO_UNIVERSE
    v9.rateLimited = if not FFlagBuildExperienceMonetizationFailureCauses then
        nil
    else
        LocalizationStrings.MONETIZATION_CAUSE_RATE_LIMITED
    local v10 = useLocalization(v9)
    v9 = a1.testId or "agent-dev-product-card"
    local v11 = FFlagBuildExperienceDevProductRecovery and a1.isPending == true
    local v12 = FFlagBuildExperienceDevProductRecovery and a1.canRetry == true
    local v13 = a1.isReadOnly == true
    local v14 = true

    if a1.isActionDisabled ~= true then
        v14 = v11
    end

    local u148 = v14 or v13
    local u154 = if not FFlagBuildExperienceDevProductRecovery then nil else React.useRef(false)
    local v15 = FFlagBuildExperienceMonetizationNativeUI and a1.action == "create"
    local v16 = useChatCardEmphasis(if not u148 then ChatCardPriority.AgentProposal else nil)
    local u179 = false
    local u180 = nil
    local v17 = nil

    if FFlagBuildExperienceMonetizationNativeUI then
        v1, v2 = React.useState(false)
        u179 = v1
        u180 = v2
        v3 = {u180}
        v17 = React.useCallback(
            function() -- Line: 130; upvalues: u154 (val), u180 (ref)
                if u154 ~= nil then
                    u154.current = false
                end

                u180(true)
            end,
            v3
        )
    end

    if not v15 then
        v1 = nil
    else
        local createElement = React.createElement
        local Root = Sheet.Root
        v3 = {
            isOpen = u179,
            onClose = function()
                -- Line: 140
                -- upvalues: FFlagBuildExperienceDevProductRecovery (upval), u179 (ref), u148 (val), a1 (val)
                -- upvalues: u180 (ref)
                if not FFlagBuildExperienceDevProductRecovery and not u179 and not u148 then
                    a1.onApprove()
                end

                u180(false)
            end,
        }
        v3.snapPoints = {0.5, 1}
        v3.testId = ("%*-preview"):format(v9)
        v4 = {}
        local createElement_2 = React.createElement
        local Header = Sheet.Header
        v6 = {}
        local createElement_3 = React.createElement
        v7 = {tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis"}
        local name = a1.name or v10.defaultName
        v7.Text = name
        v6.Title = createElement_3(Text, v7)
        v4.Header = createElement_2(Header, nil, v6)
        local createElement_4 = React.createElement
        local Content = Sheet.Content
        v6 = {}
        local createElement_5 = React.createElement
        local v18 = {}
        local v19 = if a1.imageAssetId == nil then
            React.createElement(
                Image,
                {
                    LayoutOrder = 1,
                    tag = "size-3000-3000 content-emphasis",
                    Image = assetId,
                    ScaleType = Enum.ScaleType.Fit,
                    testId = ("%*-preview-image"):format(v9),
                }
            )
        else
            React.createElement(
                Image,
                {
                    LayoutOrder = 1,
                    tag = "size-3000-3000 radius-medium",
                    Image = ("rbxassetid://%*"):format(a1.imageAssetId),
                    ScaleType = Enum.ScaleType.Fit,
                    testId = ("%*-preview-image"):format(v9),
                }
            )
        v18.Image = v19
        v18.Price = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-emphasis",
                Text = summaryText(a1, v8, v10.defaultName, v10.unavailablePrice),
                testId = ("%*-preview-summary"):format(v9),
            }
        )
        v18.Description = React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                Text = a1.description or "",
                testId = ("%*-preview-description"):format(v9),
            }
        )
        v6.Details = createElement_5(
            View,
            {tag = "col align-x-center gap-large size-full-0 auto-y"},
            v18
        )
        v4.Content = createElement_4(Content, nil, v6)

        if u148 then
            v5 = nil
        else
            local createElement_10 = React.createElement
            local Actions = Sheet.Actions
            v6 = {}
            local createElement_11 = React.createElement
            v7 = {}
            local retry = if not v12 then v10.create else v10.retry
            v7.text = retry
            v7.size = InputSize.Large
            v7.variant = ButtonVariant.Emphasis
            v7.fillBehavior = FillBehavior.Fill
            v7.isDisabled = not u179

            function v7.onActivated() -- Line: 201; upvalues: u148 (val), u179 (ref), u154 (val), a1 (val), u180 (ref)
                if not u148 and u179 then
                    if u154 ~= nil then
                        if u154.current then
                            return
                        end

                        u154.current = true
                        a1.onApprove()
                    end

                    u180(false)
                end
            end

            v7.testId = ("%*-create-button"):format(v9)
            v6.Create = createElement_11(Button, v7)
            v5 = createElement_10(Actions, nil, v6)
        end

        v4.Actions = v5
        v1 = createElement(Root, v3, v4)
    end

    local useCallback_2 = React.useCallback
    v4 = {u148, a1.onApprove}
    v2 = useCallback_2(
        function() -- Line: 221; upvalues: u148 (val), a1 (val)
            if u148 then
                return
            end

            a1.onApprove()
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    v5 = {u148, a1.onReject}
    v3 = useCallback_3(
        function() -- Line: 228; upvalues: u148 (val), a1 (val)
            if u148 then
                return
            end

            a1.onReject()
        end,
        v5
    )
    local createElement_12 = React.createElement
    local v20 = {
        layoutOrder = if not FFlagBuildExperienceDevProductRecovery then
            if v15 then 3 else if a1.imageAssetId == nil then 3 else 4
        else
            5,
    }
    local v21 = {}
    local createElement_13 = React.createElement
    local v22 = {LayoutOrder = 1}
    local retry_2 = if not v12 then
        if not v15 then v10.approve else v10.preview
    else
        v10.retry
    v22.text = retry_2
    v22.size = InputSize.Small
    local SoftEmphasis = if v16 ~= false then ButtonVariant.Emphasis else ButtonVariant.SoftEmphasis
    v22.variant = SoftEmphasis
    v22.fillBehavior = FillBehavior.Fill
    v22.isDisabled = if not v15 then u148 else v11 or v13
    v22.onActivated = if not v15 then v2 else if v12 then v2 else v17
    v7 = if not v15 then ("%*-approve-button"):format(v9) else ("%*-preview-button"):format(v9)
    v22.testId = v7
    v21.Approve = createElement_13(Button, v22)
    v21.Reject = if not v15 then
        React.createElement(
            Button,
            {
                LayoutOrder = 2,
                text = v10.reject,
                size = InputSize.Small,
                variant = ButtonVariant.Standard,
                fillBehavior = FillBehavior.Fill,
                isDisabled = u148,
                onActivated = v3,
                testId = ("%*-reject-button"):format(v9),
            }
        )
    else
        if v14 then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    text = v10.reject,
                    size = InputSize.Small,
                    variant = ButtonVariant.Standard,
                    fillBehavior = FillBehavior.Fill,
                    isDisabled = u148,
                    onActivated = v3,
                    testId = ("%*-reject-button"):format(v9),
                }
            )
    v4 = createElement_12(AgentCardActions, v20, v21)
    v5 = devProductSummary.usesCreateCardLayout(a1)
    local createElement_15 = React.createElement
    v6 = {}
    local name_2 = if not v5 then
        if not v15 then v10.title else a1.name or v10.defaultName
    else
        createCardTitle(a1, v8, v10.defaultName, v10.unavailablePrice)
    v6.title = name_2
    v6.fitToContent = if v15 then
        true
    else
        if not FFlagBuildExperienceMonetizationCardFixes then nil else true
    v6.textContent = if not v5 then
        summaryText(a1, v8, v10.defaultName, v10.unavailablePrice)
    else
        a1.description or ""
    v6.layoutOrder = a1.layoutOrder
    v6.testId = v9
    v6.footer = if not FFlagBuildExperienceDevProductRecovery then nil else v4
    local v23 = {Preview = v1}
    v23.ImagePreview = if v15 or a1.imageAssetId == nil then
        nil
    else
        React.createElement(
            Image,
            {
                LayoutOrder = 3,
                tag = "size-3000-3000 radius-medium",
                Image = ("rbxassetid://%*"):format(a1.imageAssetId),
                ScaleType = Enum.ScaleType.Fit,
                testId = ("%*-image-preview"):format(v9),
            }
        )
    v23.Error = if not FFlagBuildExperienceDevProductRecovery or not a1.hasError or v11 then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-alert",
                Text = (if a1.errorCause == nil then nil else v10[a1.errorCause]) or v10.error,
                testId = ("%*-error"):format(v9),
            }
        )
    v23.Actions = if not FFlagBuildExperienceDevProductRecovery then v4 else nil

    return (createElement_15(AgentCard, v6, v23))
end
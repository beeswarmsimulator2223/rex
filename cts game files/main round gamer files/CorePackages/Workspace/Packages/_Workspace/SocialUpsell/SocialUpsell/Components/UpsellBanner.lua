-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Components.UpsellBanner
-- Decompile time: 12.14 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local useEffect = React.useEffect
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local useCallback = React.useCallback
local Cryo = require(Parent.Cryo)

require(SocialUpsell.Types)

local Constants = require(SocialUpsell.Constants)
require(SocialUpsell.Enum.SocialUpsellType)

local isCompactUpsellBanner = require(SocialUpsell.Utils.isCompactUpsellBanner)
local getUpsellSignalStore = require(SocialUpsell.SignalStores.getUpsellSignalStore)
local SocialUpsellAnalytics = require(SocialUpsell.Analytics.SocialUpsellAnalytics)
local UpsellComponent = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local EventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.EventTypes
local FFlagAgeBasedUXHomepageVerificationBannerGreyButton = require(Parent.SharedFlags).FFlagAgeBasedUXHomepageVerificationBannerGreyButton
local UPSELL_BUTTON_ACTION = Constants.UPSELL_BUTTON_ACTION
local ButtonVariant = Foundation.Enums.ButtonVariant
local Banner = AppBlox.Banner
local u66 = {isContained = true}

local function getButtonVariant(a1, a2)
    -- Line: 65
    -- upvalues: FFlagAgeBasedUXHomepageVerificationBannerGreyButton (val), isCompactUpsellBanner (val)
    -- upvalues: UPSELL_BUTTON_ACTION (val), ButtonVariant (val)
    if FFlagAgeBasedUXHomepageVerificationBannerGreyButton and a1.variantOverride then
        return a1.variantOverride
    end

    local v1 = isCompactUpsellBanner(a2)

    if a1.action then
        if a1.action == UPSELL_BUTTON_ACTION.Primary then
            if v1 then
                return ButtonVariant.SoftEmphasis
            end

            return ButtonVariant.Emphasis
        end

        if a1.action == UPSELL_BUTTON_ACTION.Secondary then
            return ButtonVariant.Utility
        end
    end

    return nil
end

local function getBannerPropsFromConfig(a1, a2)
    -- Line: 82
    -- upvalues: FFlagAgeBasedUXHomepageVerificationBannerGreyButton (val), isCompactUpsellBanner (val)
    -- upvalues: UPSELL_BUTTON_ACTION (val), ButtonVariant (val), Constants (val), Foundation (val)
    -- types: a2: table
    local v1 = {}
    local v2 = {}

    if a1.buttons then
        local v3, v4, variantOverride
        local v5 = nil
        local v6 = nil

        for i, j in a1.buttons, v5, v6 do
            v3 = {text = j.text}

            if not FFlagAgeBasedUXHomepageVerificationBannerGreyButton or not j.variantOverride then
                v4 = isCompactUpsellBanner(a1)
                variantOverride = if not j.action then
                    nil
                else
                    if j.action ~= UPSELL_BUTTON_ACTION.Primary then
                        if j.action ~= UPSELL_BUTTON_ACTION.Secondary then
                            nil
                        else
                            ButtonVariant.Utility
                    else
                        if not v4 then ButtonVariant.Emphasis else ButtonVariant.SoftEmphasis
            else
                variantOverride = j.variantOverride
            end

            v3.variant = variantOverride
            v3.onActivated = a2[j.action]

            table.insert(v2, v3)
        end
    end

    if a1.labelItems then
        for k, n in a1.labelItems do
            if n.type == Constants.UPSELL_LABEL_ITEM_TYPE_COUNTDOWN then
                table.insert(
                    v1,
                    {
                        text = n.text,
                        icon = {
                            variant = Foundation.Enums.IconVariant.Filled,
                            position = Foundation.Enums.IconPosition.Left,
                            name = Foundation.Enums.IconName.Clock,
                        },
                        variant = Foundation.Enums.BadgeVariant.Neutral,
                    }
                )
            end
        end
    end

    return {
        title = a1.title,
        body = a1.body,
        badges = v1,
        buttons = v2,
        onDismiss = if not a1.isDismissable then nil else a2[UPSELL_BUTTON_ACTION.Dismiss],
        image = a1.image,
        icon = if not a1.image then a1.icon else nil,
    }
end

return function(a1)
    -- Line: 123
    -- upvalues: Cryo (val), u66 (val), React (val), HttpService (val), getUpsellSignalStore (val)
    -- upvalues: SocialUpsellAnalytics (val), UpsellComponent (val), useEffect (val), EventTypes (val)
    -- upvalues: useCallback (val), UPSELL_BUTTON_ACTION (val), getBannerPropsFromConfig (val), Banner (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u66, a1)
    local useMemo = React.useMemo
    local v1 = {u6.impressionId, u6.config.type}
    local u14 = useMemo(
        function() -- Line: 126; upvalues: u6 (val), HttpService (upval)
            return u6.impressionId or HttpService:GenerateGUID(false)
        end,
        v1
    )
    local u18 = React.useRef(nil)
    local u20 = getUpsellSignalStore()
    local useMemo_2 = React.useMemo
    local v2 = {u6.upsellEntrySurface, u6.upsellEntryComponent}
    local u27 = useMemo_2(
        function() -- Line: 133; upvalues: SocialUpsellAnalytics (upval), u6 (val), UpsellComponent (upval)
            return SocialUpsellAnalytics.evaluateUpsellStage(u6.upsellEntrySurface, UpsellComponent.Banner, u6.upsellEntryComponent)
        end,
        v2
    )
    local v3 = {
        u6.config.type,
        u6.upsellEntrySurface,
        u27,
        u14,
        u6.upsellEntryComponent,
    }

    useEffect(
        function()
            -- Line: 142
            -- upvalues: u14 (val), u18 (val), SocialUpsellAnalytics (upval), EventTypes (upval), u6 (val), u27 (val)
            -- upvalues: UpsellComponent (upval)
            if u14 and u18.current ~= u14 then
                SocialUpsellAnalytics.logUpsellEvent(
                    EventTypes.SocialUpsellShown,
                    {
                        upsellPurpose = u6.config.type,
                        upsellEntrySurface = u6.upsellEntrySurface,
                        upsellStage = u27,
                        upsellImpressionId = u14,
                        upsellComponent = UpsellComponent.Banner,
                        conversationId = u6.conversationId,
                        upsellEntryComponent = u6.upsellEntryComponent,
                    }
                )

                u18.current = u14
            end
        end,
        v3
    )

    v3 = {u6.upsellEntrySurface, u6.config, u20}
    useEffect(
        function() -- Line: 166; upvalues: u6 (val), u20 (val)
            local type = u6.config.type
            local upsellEntrySurface = u6.upsellEntrySurface

            u20.setUpsellBannerData(type, upsellEntrySurface, u6.config)

            return function() -- Line: 171; upvalues: u20 (upval), type (val), upsellEntrySurface (val)
                u20.setUpsellBannerData(type, upsellEntrySurface, nil)
            end
        end,
        v3
    )

    v3 = {
        u6.upsellEntrySurface,
        u6.config.type,
        u27,
        u14,
        u6.upsellEntryComponent,
    }
    local v4 = useCallback(
        function(a1, a2)
            -- Line: 178
            -- upvalues: SocialUpsellAnalytics (upval), EventTypes (upval), u6 (val), u27 (val), u14 (val)
            -- upvalues: UpsellComponent (upval)
            -- types: a1: function
            return function()
                -- Line: 179
                -- upvalues: SocialUpsellAnalytics (upval), EventTypes (upval), u6 (upval), u27 (upval), u14 (upval)
                -- upvalues: UpsellComponent (upval), a2 (val), a1 (val)
                SocialUpsellAnalytics.logUpsellEvent(
                    EventTypes.SocialUpsellButtonClick,
                    {
                        upsellPurpose = u6.config.type,
                        upsellEntrySurface = u6.upsellEntrySurface,
                        upsellStage = u27,
                        upsellImpressionId = u14,
                        upsellComponent = UpsellComponent.Banner,
                        btn = a2,
                        conversationId = u6.conversationId,
                        upsellEntryComponent = u6.upsellEntryComponent,
                    }
                )

                a1(u14)
            end
        end,
        v3
    )
    local u64 = useCallback(
        v4(u6.onPrimaryAction, UPSELL_BUTTON_ACTION.Primary),
        {v4, u6.onPrimaryAction}
    )
    local u74 = useCallback(
        v4(u6.onSecondaryAction, UPSELL_BUTTON_ACTION.Secondary),
        {v4, u6.onSecondaryAction}
    )
    local u83 = useCallback(
        v4(u6.onDismiss, "Dismiss"),
        {v4, u6.onDismiss}
    )

    return React.createElement(
        Banner,
        Cryo.Dictionary.join(
            React.useMemo(
                function()
                    -- Line: 219
                    -- upvalues: getBannerPropsFromConfig (upval), u6 (val), UPSELL_BUTTON_ACTION (upval), u64 (val)
                    -- upvalues: u74 (val), u83 (val)
                    return (getBannerPropsFromConfig(
                        u6.config,
                        {
                            [UPSELL_BUTTON_ACTION.Primary] = u64,
                            [UPSELL_BUTTON_ACTION.Secondary] = u74,
                            [UPSELL_BUTTON_ACTION.Dismiss] = u83,
                        }
                    ))
                end,
                {u6.config, u64, u74, u83}
            ),
            {isContained = u6.isContained}
        )
    )
end
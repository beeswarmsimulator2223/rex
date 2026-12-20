-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.LegalDisclosure
-- Decompile time: 20.19 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local InlineRichText = require(Parent.InlineRichText)
local Renderer = InlineRichText.Renderer
local LinkBehavior = InlineRichText.Enums.LinkBehavior
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getPeriodTypeDisplayLabel = require(RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel)
local isSupportedTrialPeriodType = require(RobloxSubscriptionPurchaseApp.Utils.isSupportedTrialPeriodType)
local FFlagSupportFreeTrial = require(RobloxSubscriptionPurchaseApp.Flags.FFlagSupportFreeTrial)
local FFlagRobloxPlusDynamicFreeTrialLength = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusDynamicFreeTrialLength)
local FFlagEnablePlusReferralLegalDisclosure = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralLegalDisclosure)
local FFlagLegalDisclosureKeepPunctuationWithLink = require(RobloxSubscriptionPurchaseApp.Flags.FFlagLegalDisclosureKeepPunctuationWithLink)
local FFlagSubscriptionSheetCampaignLocalizations = require(Parent.SharedFlags).FFlagSubscriptionSheetCampaignLocalizations
local u56 = game:DefineFastString("RobloxSubscriptionTermsOfUseLink", "https://en.help.roblox.com/hc/articles/46804865425300")
local u62 = game:DefineFastString("PlusReferralProgramTermsURL2", "https://en.help.roblox.com/hc/en-us/articles/52737229124628")

local function decodeLuauUnicodeEscapes(a1) -- Line: 26; types: a1: string
    return (a1:gsub(
        "\\u{(%x+)}",
        function(a1) -- Line: 28; types: a1: string
            local v1 = tonumber(a1, 16)

            if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                return utf8.char(v1)
            end

            return ""
        end
    ))
end

local function decodeInlineRichTextEntities(a1) -- Line: 40; types: a1: string
    return ((((((((a1:gsub("&amp;lt;", "<")):gsub("&amp;gt;", ">")):gsub("&amp;quot;", "\"")):gsub("&amp;apos;", "'")):gsub("&amp;amp;", "&"):gsub("&lt;", "<")):gsub("&gt;", ">")):gsub("&quot;", "\"")):gsub("&apos;", "'")):gsub("&amp;", "&")
end

local function replaceQuotesOutsideTags(a1) -- Line: 56; types: a1: string
    local v1
    local v2 = {}
    local v3 = false
    local v4 = true
    local v5 = #a1

    for i = 1, v5 do
        v1 = a1:sub(i, i)

        if v1 == "<" then
            v3 = true
            table.insert(v2, v1)
        elseif v1 == ">" then
            v3 = false
            table.insert(v2, v1)
        elseif v1 ~= "\"" or v3 then
            table.insert(v2, v1)
        else
            table.insert(v2, if not v4 then utf8.char(8221) else utf8.char(8220))

            v4 = not v4
        end
    end

    return table.concat(v2)
end

local function attachPunctuationToLink(a1) -- Line: 80; types: a1: string
    return (a1:gsub("</a>([%.,;:!%?%)]+)", "%1</a>"))
end

local function prepareTermsAgreementRichText(a1)
    -- Line: 84
    -- upvalues: decodeInlineRichTextEntities (val), FFlagLegalDisclosureKeepPunctuationWithLink (val)
    -- upvalues: FFlagSupportFreeTrial (val), replaceQuotesOutsideTags (val)
    -- types: a1: string
    local v1 = decodeInlineRichTextEntities(
        (a1:gsub(
            "\\u{(%x+)}",
            function(a1) -- Line: 28; types: a1: string
                local v1 = tonumber(a1, 16)

                if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                    return utf8.char(v1)
                end

                return ""
            end
        ))
    )

    if FFlagLegalDisclosureKeepPunctuationWithLink then
        v1 = v1:gsub("</a>([%.,;:!%?%)]+)", "%1</a>")
    end

    if FFlagSupportFreeTrial then
        return replaceQuotesOutsideTags(v1)
    end

    return v1
end

local function fillDisclosureTemplate(a1, a2) -- Line: 98; upvalues: u56 (val); types: a1: string, a2: string
    local u2 = {linkEnd = "</a>"}
    u2.linkStart = "<a href=\"" .. u56 .. "\">"
    u2.ctaText = a2

    return (a1:gsub(
        "{(%w+)}",
        function(a1) -- Line: 105; upvalues: u2 (val); types: a1: string
            return u2[a1] or "{" .. a1 .. "}"
        end
    ))
end

return function(a1)
    -- Line: 126
    -- upvalues: Foundation (val), FFlagSupportFreeTrial (val), FFlagRobloxPlusDynamicFreeTrialLength (val)
    -- upvalues: isSupportedTrialPeriodType (val), getPeriodTypeDisplayLabel (val), useLocalization (val), u56 (val)
    -- upvalues: FFlagEnablePlusReferralLegalDisclosure (val), u62 (val), React (val), LinkBehavior (val)
    -- upvalues: FFlagSubscriptionSheetCampaignLocalizations (val), fillDisclosureTemplate (val), Renderer (val)
    -- upvalues: decodeInlineRichTextEntities (val), FFlagLegalDisclosureKeepPunctuationWithLink (val)
    -- upvalues: replaceQuotesOutsideTags (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = a1.trialDuration or 1
    local v3 = FFlagSupportFreeTrial

    if v3 then
        v3 = FFlagRobloxPlusDynamicFreeTrialLength

        if v3 then
            v3 = false

            if a1.isFreeTrial == true then
                v3 = false

                if a1.trialDuration ~= nil then
                    v3 = isSupportedTrialPeriodType(a1.trialPeriodType)
                end
            end
        end
    end

    local v4 = {subscribe = "Feature.RobloxSubscription.Action.Subscribe"}

    if v3 then
        v4.trialPeriodLabel = getPeriodTypeDisplayLabel(a1.trialPeriodType or "", v2 > 1)
        v4.billingPeriodLabel = getPeriodTypeDisplayLabel(a1.billingPeriodType or "", false)
    end

    local v5 = useLocalization(v4)
    local v6 = {}
    local v7 = {"Feature.RobloxSubscription.Disclosure.BlackbirdTermsAgreement", termsUrl = u56}
    local ctaText = if not a1.ctaText then
        v5.subscribe
    else
        if a1.ctaText == "" then v5.subscribe else a1.ctaText
    v7.ctaText = ctaText
    v6.termsAgreement = v7
    v6.freeTrialTermsAgreement = if not FFlagSupportFreeTrial then
        nil
    else
        {
            "Feature.RobloxSubscription.Label.FreeTrialDisclosureV2",
            linkStart = "<a href=\"" .. u56 .. "\">",
            linkEnd = "</a>",
        }
    v6.freeTrialTermsAgreementV3 = if not v3 then
        nil
    else
        {
            "Feature.RobloxSubscription.Label.FreeTrialDisclosureV3",
            linkStart = "<a href=\"" .. u56 .. "\">",
            linkEnd = "</a>",
            trialDuration = v2,
            trialPeriodLabel = v5.trialPeriodLabel,
            billingPeriodLabel = v5.billingPeriodLabel,
        }
    v7 = {
        "Feature.RobloxSubscription.Label.FreeTrialDisclosureShort",
        linkStart = "<a href=\"" .. u56 .. "\">",
        linkEnd = "</a>",
    }
    v6.shortFreeTrialTermsAgreement = v7

    if not FFlagEnablePlusReferralLegalDisclosure then
        v7 = nil
    else
        v7 = {
            "Feature.RobloxSubscription.Description.ReferralRecipientLegalDisclosurePurchase",
            referralTermsUrl = u62,
            termsUrl = u56,
        }
        local ctaText_2 = if not a1.ctaText then
            v5.subscribe
        else
            if a1.ctaText == "" then v5.subscribe else a1.ctaText
        v7.ctaText = ctaText_2
    end

    v6.referralTermsAgreement = v7
    local v8 = useLocalization(v6)
    v6 = React.useMemo(
        function() -- Line: 185; upvalues: LinkBehavior (upval)
            return {
                evaluateLinkBehavior = function(a1, a2) -- Line: 187; upvalues: LinkBehavior (upval); types: a1: string
                    return LinkBehavior.Webview
                end,
            }
        end,
        {}
    )
    local referralTermsAgreement = if not FFlagSubscriptionSheetCampaignLocalizations
        or not a1.textTemplate then
        if not FFlagEnablePlusReferralLegalDisclosure then
            if not a1.shortenFreeTrialTerms then
                if not v3 then
                    if not FFlagSupportFreeTrial then
                        v8.termsAgreement
                    else
                        if not a1.isFreeTrial then
                            v8.termsAgreement
                        else
                            v8.freeTrialTermsAgreement
                else
                    v8.freeTrialTermsAgreementV3
            else
                v8.shortFreeTrialTermsAgreement
        else
            if not a1.isReferral then
                if not a1.shortenFreeTrialTerms then
                    if not v3 then
                        if not FFlagSupportFreeTrial then
                            v8.termsAgreement
                        else
                            if not a1.isFreeTrial then
                                v8.termsAgreement
                            else
                                v8.freeTrialTermsAgreement
                    else
                        v8.freeTrialTermsAgreementV3
                else
                    v8.shortFreeTrialTermsAgreement
            else
                v8.referralTermsAgreement
    else
        fillDisclosureTemplate(a1.textTemplate, if not a1.ctaText then v5.subscribe else if a1.ctaText == "" then v5.subscribe else a1.ctaText)
    local createElement = React.createElement
    local v9 = {}
    local v10 = decodeInlineRichTextEntities(
        (referralTermsAgreement:gsub(
            "\\u{(%x+)}",
            function(a1) -- Line: 28; types: a1: string
                local v1 = tonumber(a1, 16)

                if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                    return utf8.char(v1)
                end

                return ""
            end
        ))
    )

    if FFlagLegalDisclosureKeepPunctuationWithLink then
        v10 = v10:gsub("</a>([%.,;:!%?%)]+)", "%1</a>")
    end

    v9.text = if not FFlagSupportFreeTrial then v10 else replaceQuotesOutsideTags(v10)
    v9.textStyle = v1.Color.Content.Default
    v9.fontStyle = v1.Typography.BodySmall
    v9.linkerOptions = v6
    v9.wrapperProps = {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder}
    v9.nodeProps = {LINK = {showUnderline = true}}

    return createElement(Renderer, v9)
end
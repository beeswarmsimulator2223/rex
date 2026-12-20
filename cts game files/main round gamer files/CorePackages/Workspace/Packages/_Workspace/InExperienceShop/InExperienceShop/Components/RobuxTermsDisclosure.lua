-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.RobuxTermsDisclosure
-- Decompile time: 6.89 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local InlineLayout_2 = require(Parent.InlineLayout)
local InlineLayout = InlineLayout_2.Components.InlineLayout
local LinkElement = InlineLayout_2.Components.InlineLayoutElements.LinkElement
local TextElement = InlineLayout_2.Components.InlineLayoutElements.TextElement
local RecycledInlineLayout = require(Parent.RecycledInlineLayout)
local isSupported = require(Parent.SharedFlags).FFlagRecycledInlineLayoutLinkedText

if isSupported then
    isSupported = RecycledInlineLayout.isSupported
end

local u48 = {
    disclosure = {
        "Feature.InExperienceShop.Description.RobuxPurchaseLegalDisclosure",
        termsLinkStart = "<a>",
        termsLinkEnd = "</a>",
    },
}

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: useTokens (val), useOpenWebView (val), useLocalization (val), u48 (val), React (val), UrlBuilder (val)
    -- upvalues: isSupported (val), RecycledInlineLayout (val), TextElement (val), LinkElement (val), View (val)
    -- upvalues: InlineLayout (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local u4 = useOpenWebView()
    local disclosure = useLocalization(u48).disclosure
    local v3 = {u4}
    local u14 = React.useCallback(
        function() -- Line: 50; upvalues: u4 (val), UrlBuilder (upval)
            u4(UrlBuilder.static.about.terms(), "")
        end,
        v3
    )
    local CaptionSmall = if not (a1.isMobile == true) then
        v2.Typography.BodySmall
    else
        v2.Typography.CaptionSmall
    local CaptionSmall_2 = if not v1 then
        v2.Typography.CaptionMedium
    else
        v2.Typography.CaptionSmall
    local Neutral = if not v1 then
        v2.Color.Content.Default
    else
        v2.Color.System.Neutral
    local Emphasis = if not v1 then Neutral else v2.Color.Content.Emphasis
    local v4 = {disclosure, CaptionSmall, CaptionSmall_2, Neutral, Emphasis, u14}
    local v5 = React.useMemo(
        function()
            -- Line: 61
            -- upvalues: isSupported (upval), disclosure (val), RecycledInlineLayout (upval), CaptionSmall (val)
            -- upvalues: Neutral (val), u14 (val), CaptionSmall_2 (val), Emphasis (val)
            if not isSupported then
                return nil
            end

            local v1, v2, v3 = string.match(disclosure, "^(.*)<a>(.*)</a>(.*)$")

            if v2 == nil then
                return {
                    RecycledInlineLayout.Text({Text = disclosure, fontStyle = CaptionSmall, textStyle = Neutral}),
                }
            end

            return {
                RecycledInlineLayout.Text({
                    key = "leading",
                    testId = "RobuxTermsDisclosure-LeadingText",
                    Text = v1,
                    fontStyle = CaptionSmall,
                    textStyle = Neutral,
                }),
                RecycledInlineLayout.Link(
                    {
                        key = "RobuxTermsDisclosure-TermsLink",
                        testId = "RobuxTermsDisclosure-TermsLink",
                        onActivated = u14,
                    },
                    {
                        RecycledInlineLayout.Text({
                            testId = "RobuxTermsDisclosure-TermsLinkText",
                            Text = v2,
                            fontStyle = CaptionSmall_2,
                            textStyle = Emphasis,
                        }),
                    }
                ),
                (RecycledInlineLayout.Text({key = "trailing", Text = v3, fontStyle = CaptionSmall, textStyle = Neutral})),
            }
        end,
        v4
    )
    local v6 = {disclosure, CaptionSmall, CaptionSmall_2, Neutral, Emphasis, u14}
    local v7 = React.useMemo(
        function()
            -- Line: 104
            -- upvalues: disclosure (val), TextElement (upval), CaptionSmall (val), Neutral (val), LinkElement (upval)
            -- upvalues: CaptionSmall_2 (val), Emphasis (val), u14 (val)
            local v1, v2, v3 = string.match(disclosure, "^(.*)<a>(.*)</a>(.*)$")

            if v2 == nil then
                return {
                    TextElement.new({Text = disclosure, fontStyle = CaptionSmall, textStyle = Neutral}),
                }
            end

            return {
                TextElement.new({
                    testId = "RobuxTermsDisclosure-LeadingText",
                    Text = v1,
                    fontStyle = CaptionSmall,
                    textStyle = Neutral,
                }),
                LinkElement.new(
                    {
                        TextElement.new({
                            testId = "RobuxTermsDisclosure-TermsLinkText",
                            Text = v2,
                            fontStyle = CaptionSmall_2,
                            textStyle = Emphasis,
                        }),
                    },
                    {key = "RobuxTermsDisclosure-TermsLink", onActivated = u14}
                ),
                (TextElement.new({Text = v3, fontStyle = CaptionSmall, textStyle = Neutral})),
            }
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {tag = "size-full-0 auto-y", testId = "RobuxTermsDisclosure", LayoutOrder = a1.LayoutOrder}
    local v9 = {}
    local v10 = if not v5 then
        React.createElement(
            InlineLayout,
            {Elements = v7}
        )
    else
        React.createElement(
            RecycledInlineLayout.InlineLayout,
            {elements = v5}
        )
    v9.Layout = v10

    return createElement(View, v8, v9)
end)
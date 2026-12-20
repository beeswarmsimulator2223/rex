-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.InlineAppealLink
-- Decompile time: 4.33 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local React = require(Parent.React)
local Constants = require(InterventionShared.Utils.Constants)

require(InterventionShared.Utils.Types)

local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local InlineLayout_2 = require(Parent.InlineLayout)
local InlineLayout = InlineLayout_2.Components.InlineLayout
local LinkElement = InlineLayout_2.Components.InlineLayoutElements.LinkElement
local TextElement = InlineLayout_2.Components.InlineLayoutElements.TextElement
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagUFRSupportDisclaimerVariant = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)
local u43 = {name = "u", attributes = {}}
local u45 = {
    SendFeedback = "Feature.UniversalFeatureRestrictions.Generic.Disclaimer.SendFeedback",
    SendAppeal = "Feature.UniversalFeatureRestrictions.Generic.Disclaimer.SendAppeal",
}

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), FFlagUFRSupportDisclaimerVariant (val), u45 (val), Constants (val)
    -- upvalues: useLocalization (val), TextElement (val), LinkElement (val), u43 (val), React (val), View (val)
    -- upvalues: InlineLayout (val)
    -- types: a1: table
    local v1 = useTokens()
    local disclaimer = (useLocalization({
        disclaimer = {
            (if not FFlagUFRSupportDisclaimerVariant then
                nil
            else
                if not a1.disclaimerVariant then nil else u45[a1.disclaimerVariant])
                or Constants.localizationKeys.DisclaimerText,
            startLink = "<a>",
            endLink = "</a>",
        },
    })).disclaimer
    local BodyMedium = v1.Typography.BodyMedium
    local Default = v1.Color.Content.Default
    local v2, v3, v4 = disclaimer:match("^(.*)<a>(.*)</a>(.*)$")
    local v5 = {
        TextElement.new({Text = v2, fontStyle = BodyMedium, textStyle = Default}),
        LinkElement.new(
            {
                TextElement.new({
                    testId = "inline-appeal-link-action-text",
                    Text = v3,
                    EngineTags = {u43},
                    fontStyle = BodyMedium,
                    textStyle = Default,
                }),
            },
            {key = "inline-appeal-link-action", onActivated = a1.onActivated}
        ),
        (TextElement.new({Text = v4, fontStyle = BodyMedium, textStyle = Default})),
    }
    local v6, u65 = React.useBinding(0)

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            testId = "inline-appeal-link",
            LayoutOrder = a1.LayoutOrder,
            sizeConstraint = {
                MinSize = v6:map(function(a1) -- Line: 91; types: a1: number
                    return Vector2.new(0, a1)
                end),
            },
        },
        {
            MeasuredLayout = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y",
                    onAbsoluteSizeChanged = function(a1) -- Line: 98; upvalues: u65 (val); types: a1: userdata
                        u65(a1.AbsoluteSize.Y)
                    end,
                },
                {
                    Layout = React.createElement(
                        InlineLayout,
                        {Elements = v5}
                    ),
                }
            ),
        }
    )
end)
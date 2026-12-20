-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.UserAgreementNode
-- Decompile time: 13.66 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local ScrollView = Foundation.ScrollView
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local InlineRichText = require(Parent.InlineRichText)
local Renderer = InlineRichText.Renderer
local LinkBehavior = InlineRichText.Enums.LinkBehavior

require(AmpV2Wizard.Types)

local FullPageChrome = require(AmpV2Wizard.FullPageChrome)
local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local prepareRichTextCopy = InlineRichText.prepareRichTextCopy

local function canonicalLegalUrl(a1) -- Line: 60; types: a1: string
    return string.lower((string.gsub(string.gsub(a1, "[?#].*$", ""), "^https?://[^/]+", "")))
end

local function renderGlyph(a1)
    -- Line: 65
    -- upvalues: IconName (val), React (val), Icon (val), IconSize (val), Image (val)
    -- types: a1: string
    local v1 = IconName[a1]

    if v1 ~= nil then
        return React.createElement(
            Icon,
            {tag = "content-emphasis", name = v1, size = IconSize.Large}
        )
    end

    return React.createElement(
        Image,
        {
            tag = "content-emphasis",
            Image = a1,
            Size = UDim2.fromOffset(24, 24),
            ScaleType = Enum.ScaleType.Fit,
        }
    )
end

local function renderBulletLeading(a1)
    -- Line: 82
    -- upvalues: React (val), View (val), renderGlyph (val)
    -- types: a1: table
    local icon = a1.icon

    if icon ~= nil and icon ~= "" then
        return React.createElement(
            View,
            {
                tag = "col align-x-center align-y-center",
                LayoutOrder = 1,
                testId = "amp-v2-wizard-bullet-glyph",
                Size = UDim2.fromOffset(40, 40),
            },
            {Glyph = renderGlyph(icon)}
        )
    end

    return nil
end

local function renderBullet(a1, a2)
    -- Line: 98
    -- upvalues: React (val), View (val), renderBulletLeading (val), Text (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- types: a1: table, a2: number
    local createElement = React.createElement
    local v1 = {Leading = renderBulletLeading(a1)}
    local createElement_2 = React.createElement
    local v2 = {
        Title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                testId = if not FFlagLuaAppAddTestIdsForArrow then
                    nil
                else
                    ("amp-v2-wizard-user-agreement-bullet-%*-title"):format(a2),
                Text = a1.title,
            }
        ),
    }
    v2.Description = if a1.description == nil or a1.description == "" then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                LayoutOrder = 2,
                testId = if not FFlagLuaAppAddTestIdsForArrow then
                    nil
                else
                    ("amp-v2-wizard-user-agreement-bullet-%*-description"):format(a2),
                Text = a1.description,
            }
        )
    v1.Copy = createElement_2(
        View,
        {tag = "col fill gap-xsmall auto-y", LayoutOrder = 2},
        v2
    )

    return createElement(
        View,
        {tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small", LayoutOrder = a2},
        v1
    )
end

return function(a1)
    -- Line: 130
    -- upvalues: useTokens (val), OdpAnalytics (val), React (val), LinkBehavior (val), renderBullet (val)
    -- upvalues: prepareRichTextCopy (val), View (val), ScrollView (val), Text (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), Button (val), ButtonVariant (val), InputSize (val), Renderer (val)
    -- upvalues: FullPageChrome (val)
    local v1
    local props = a1.props
    local report = a1.report
    local v2 = useTokens()
    local copyVariant = props.copyVariant
    local u7 = props.termsUrl or "https://www.roblox.com/info/terms"
    local u9 = props.privacyUrl or "https://www.roblox.com/info/privacy"
    local u13 = OdpAnalytics.useOdpAnalytics(a1.ctx)

    React.useEffect(
        function() -- Line: 140; upvalues: u13 (val), copyVariant (val)
            u13.agreementShown(copyVariant)
        end,
        {}
    )

    local v3 = {report, copyVariant, u13}
    local v4 = React.useCallback(
        function() -- Line: 144; upvalues: u13 (val), copyVariant (val), report (val)
            u13.agreementContinue(copyVariant)
            report("Continue")
        end,
        v3
    )
    local v5 = {report, copyVariant, u13}
    local v6 = React.useCallback(
        function() -- Line: 149; upvalues: u13 (val), copyVariant (val), report (val)
            u13.agreementBack(copyVariant)
            report("Back")
        end,
        v5
    )
    local v7 = {u7, u9, copyVariant, u13}
    local u43 = React.useCallback(
        function(a1) -- Line: 154; upvalues: u7 (val), u13 (val), copyVariant (val), u9 (val)
            local v1 = string.lower((string.gsub(string.gsub(a1.url, "[?#].*$", ""), "^https?://[^/]+", "")))

            if v1
                == string.lower((string.gsub(string.gsub(u7, "[?#].*$", ""), "^https?://[^/]+", ""))) then
                u13.agreementTerms(copyVariant)
                return
            end

            if v1
                == string.lower((string.gsub(string.gsub(u9, "[?#].*$", ""), "^https?://[^/]+", ""))) then
                u13.agreementPrivacy(copyVariant)
            end
        end,
        v7
    )
    local v8 = {u43}
    v5 = React.useMemo(
        function() -- Line: 163; upvalues: LinkBehavior (upval), u43 (val)
            return {
                evaluateLinkBehavior = function() -- Line: 165; upvalues: LinkBehavior (upval)
                    return LinkBehavior.Webview
                end,
                onActivatedSubscriber = u43,
            }
        end,
        v8
    )
    local bullets = props.bullets or {}
    v8 = {}

    for i, j in bullets do
        v1 = ("Bullet_%*"):format(i)
        v8[v1] = (renderBullet(j, i))
    end

    local legalText = props.legalText
    local u68 = false

    if legalText ~= nil then
        u68 = legalText ~= ""
    end

    local v9 = {legalText, u68}
    local v10 = React.useMemo(
        function() -- Line: 181; upvalues: u68 (val), prepareRichTextCopy (upval), legalText (val)
            if u68 then
                return (prepareRichTextCopy(legalText))
            end

            return nil
        end,
        v9
    )
    local createElement = React.createElement
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {
        LayoutOrder = 1,
        flexItem = {FlexMode = Enum.UIFlexMode.Fill},
        Size = UDim2.fromScale(1, 0),
    }
    v12.scroll = {
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromScale(0, 1),
    }
    local v13 = {}
    local createElement_3 = React.createElement
    local v14 = {}
    local createElement_4 = React.createElement
    local v15 = {}
    local createElement_5 = React.createElement
    local v16 = {
        Title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "amp-v2-wizard-user-agreement-title",
                Text = props.title,
            }
        ),
    }
    v16.Description = if props.description == nil or props.description == "" then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
                LayoutOrder = 2,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "amp-v2-wizard-user-agreement-description",
                Text = props.description,
            }
        )
    v15.Intro = createElement_5(
        View,
        {tag = "col gap-none size-full-0 auto-y", LayoutOrder = 1},
        v16
    )
    v15.Bullets = if next(v8) == nil then
        nil
    else
        React.createElement(
            View,
            {tag = "col gap-xxlarge size-full-0 auto-y", LayoutOrder = 2},
            v8
        )
    v14.Copy = createElement_4(
        View,
        {tag = "col gap-xlarge size-full-0 auto-y padding-x-xlarge padding-y-xlarge", LayoutOrder = 1},
        v15
    )
    v13.Content = createElement_3(
        View,
        {tag = "col gap-none size-full-0 auto-y"},
        v14
    )
    v11.Body = createElement_2(ScrollView, v12, v13)
    v11.Footer = React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y padding-x-xlarge padding-bottom-large",
            LayoutOrder = 2,
        },
        {
            Continue = React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    text = props.continueLabel or "",
                    onActivated = v4,
                    variant = ButtonVariant.Emphasis,
                    size = InputSize.Medium,
                    width = UDim.new(1, 0),
                }
            ),
            Legal = if not u68 then
                nil
            else
                React.createElement(
                    Renderer,
                    {
                        text = v10,
                        textStyle = v2.Color.Content.Default,
                        fontStyle = v2.Typography.CaptionLarge,
                        linkerOptions = v5,
                        wrapperProps = {tag = "size-full-0 auto-y", LayoutOrder = 2},
                        nodeProps = {LINK = {showUnderline = true}},
                    }
                ),
        }
    )

    return React.createElement(
        FullPageChrome,
        {title = props.headerTitle, onBack = v6},
        {
            Content = createElement(
                View,
                {tag = "col size-full"},
                v11
            ),
        }
    )
end
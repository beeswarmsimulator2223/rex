-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.TextScreenNode
-- Decompile time: 21.70 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local useTokens = Foundation.Hooks.useTokens
local InlineRichText = require(Parent.InlineRichText)
local Renderer = InlineRichText.Renderer
local LinkBehavior = InlineRichText.Enums.LinkBehavior
local prepareRichTextCopy = InlineRichText.prepareRichTextCopy

require(AmpV2Wizard.Types)

local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local OdpAnalyticsConstants = require(AmpV2Wizard.OdpAnalyticsConstants)
local VpcEntryAnalytics = require(AmpV2Wizard.VpcEntryAnalytics)
local FFlagLuaAppOdpPrologueAnalytics = (require(Parent.SharedFlags)).FFlagLuaAppOdpPrologueAnalytics

return function(a1)
    -- Line: 52
    -- upvalues: OdpAnalyticsConstants (val), FFlagLuaAppOdpPrologueAnalytics (val), OdpAnalytics (val)
    -- upvalues: VpcEntryAnalytics (val), React (val), ButtonVariant (val), useTokens (val), LinkBehavior (val)
    -- upvalues: prepareRichTextCopy (val), Dialog (val), DialogSize (val), Orientation (val), Renderer (val)
    local props = a1.props
    local report = a1.report
    local node = a1.ctx.analytics.node
    local u9 = node == OdpAnalyticsConstants.NEED_TO_REVERIFY_NODE
    local u15 = FFlagLuaAppOdpPrologueAnalytics

    if u15 then
        u15 = node == OdpAnalyticsConstants.PROLOGUE_NODE
    end

    local u20 = node == OdpAnalyticsConstants.PROLOGUE_NODE
    local odpEventContext = a1.ctx.odpEventContext
    local analyticsSessionId = a1.ctx.analyticsSessionId
    local launchProps = a1.ctx.launchProps
    local u33 = OdpAnalytics.useOdpAnalytics(a1.ctx)
    local u37 = VpcEntryAnalytics.useVpcEntryAnalytics(a1.ctx)
    local buttons = props.buttons or {}
    local u55 = VpcEntryAnalytics.getPrologueType(#buttons, if not (#buttons > 0) then nil else buttons[1].outcome)
    local u59 = React.useRef(nil)
    local v1 = {
        node,
        u9,
        u15,
        odpEventContext,
        analyticsSessionId,
        launchProps,
        u33,
        u20,
        u37,
        u55,
    }

    React.useEffect(
        function()
            -- Line: 75
            -- upvalues: u59 (val), node (val), u9 (val), u33 (val), u15 (val), odpEventContext (val)
            -- upvalues: analyticsSessionId (val), launchProps (val), u20 (val), u37 (val), u55 (val)
            if u59.current == node then
                return
            end

            u59.current = node

            if u9 then
                u33.reverifyShown()
            elseif u15 and odpEventContext ~= nil then
                u33.prologueShown(odpEventContext, analyticsSessionId, launchProps)
            end

            if u20 then
                u37.prologueShown(u55)
            end
        end,
        v1
    )

    v1 = {
        props,
        report,
        u9,
        u15,
        odpEventContext,
        analyticsSessionId,
        launchProps,
        u33,
        u20,
        u37,
        u55,
    }
    local v2 = React.useMemo(
        function()
            -- Line: 103
            -- upvalues: props (val), ButtonVariant (upval), u9 (val), u33 (val), u15 (val), odpEventContext (val)
            -- upvalues: analyticsSessionId (val), launchProps (val), u20 (val), u37 (val), u55 (val), report (val)
            local Emphasis, v1
            local v2 = {}
            local v3 = props.buttons or {}
            local v4 = nil
            local v5 = nil

            for i, j in v3, v4, v5 do
                v1 = {text = j.label}
                Emphasis = if i ~= 1 then ButtonVariant.Standard else ButtonVariant.Emphasis
                v1.variant = Emphasis

                function v1.onActivated()
                    -- Line: 111
                    -- upvalues: u9 (upval), u33 (upval), j (val), u15 (upval), odpEventContext (upval)
                    -- upvalues: analyticsSessionId (upval), launchProps (upval), u20 (upval), u37 (upval), u55 (upval)
                    -- upvalues: report (upval)
                    if u9 then
                        u33.reverifyButtonClick(j.outcome)
                    elseif u15 and odpEventContext ~= nil then
                        u33.prologueButtonClick(odpEventContext, analyticsSessionId, launchProps, j.outcome)
                    end

                    if u20 then
                        u37.prologueButtonClick(j.outcome, u55)
                    end

                    report(j.outcome)
                end

                table.insert(v2, v1)
            end

            return v2
        end,
        v1
    )
    local v3 = {
        report,
        u9,
        u15,
        odpEventContext,
        analyticsSessionId,
        launchProps,
        u33,
        u20,
        u37,
        u55,
    }
    local v4 = React.useCallback(
        function()
            -- Line: 140
            -- upvalues: u9 (val), u33 (val), u15 (val), odpEventContext (val), analyticsSessionId (val)
            -- upvalues: launchProps (val), u20 (val), u37 (val), u55 (val), report (val)
            if u9 then
                u33.reverifyClose()
            elseif u15 and odpEventContext ~= nil then
                u33.prologueButtonClick(odpEventContext, analyticsSessionId, launchProps, "Cancel")
            end

            if u20 then
                u37.prologueButtonClick("Cancel", u55)
            end

            report("Cancel")
        end,
        v3
    )
    v1 = false

    if props.imageUrl ~= nil then
        v1 = props.imageUrl ~= ""
    end

    v3 = useTokens()
    local v5 = React.useMemo(
        function() -- Line: 169; upvalues: LinkBehavior (upval)
            return {
                evaluateLinkBehavior = function() -- Line: 171; upvalues: LinkBehavior (upval)
                    return LinkBehavior.Webview
                end,
            }
        end,
        {}
    )
    local footerText = props.footerText
    local u154 = false

    if footerText ~= nil then
        u154 = footerText ~= ""
    end

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Small, onClose = v4},
        {
            Illustration = if not v1 then
                nil
            else
                React.createElement(
                    Dialog.HeroMedia,
                    {media = props.imageUrl}
                ),
            Title = React.createElement(
                Dialog.Title,
                {text = props.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Description = React.createElement(
                        Dialog.Text,
                        {Text = props.description}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {LayoutOrder = 3, orientation = Orientation.Vertical, actions = v2}
            ),
            Footer = if not u154 then
                nil
            else
                React.createElement(
                    Renderer,
                    {
                        text = React.useMemo(
                            function()
                                -- Line: 180
                                -- upvalues: u154 (val), prepareRichTextCopy (upval), footerText (val)
                                if u154 then
                                    return (prepareRichTextCopy(footerText))
                                end

                                return nil
                            end,
                            {footerText, u154}
                        ),
                        textStyle = v3.Color.Content.Default,
                        fontStyle = v3.Typography.BodySmall,
                        linkerOptions = v5,
                        wrapperProps = {tag = "size-full-0 auto-y", LayoutOrder = 4},
                        nodeProps = {LINK = {showUnderline = true}},
                    }
                ),
        }
    )
end
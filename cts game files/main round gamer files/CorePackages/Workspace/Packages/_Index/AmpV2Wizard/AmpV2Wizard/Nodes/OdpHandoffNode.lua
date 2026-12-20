-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.OdpHandoffNode
-- Decompile time: 8.70 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ScrollView = Foundation.ScrollView
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

require(AmpV2Wizard.Types)

local FullPageChrome = require(AmpV2Wizard.FullPageChrome)
local ODPTiltedCardsArt = require(AmpV2Wizard.ODPTiltedCardsArt)
local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return function(a1)
    -- Line: 35
    -- upvalues: OdpAnalytics (val), React (val), View (val), ScrollView (val), ODPTiltedCardsArt (val), Text (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), Button (val), ButtonVariant (val), InputSize (val)
    -- upvalues: FullPageChrome (val)
    local props = a1.props
    local report = a1.report
    local transitions = a1.transitions
    local u7 = OdpAnalytics.useOdpAnalytics(a1.ctx)
    local u11 = React.useRef(false)
    local v1 = {u7}

    React.useEffect(
        function() -- Line: 41; upvalues: u11 (val), u7 (val)
            if not u11.current then
                u11.current = true
                u7.handoffShown()
            end
        end,
        v1
    )

    v1 = {report, u7}
    local v2 = React.useCallback(
        function() -- Line: 48; upvalues: u7 (val), report (val)
            u7.handoffContinue()
            report("Continue")
        end,
        v1
    )
    local v3 = {report, u7}
    local v4 = React.useCallback(
        function() -- Line: 53; upvalues: u7 (val), report (val)
            u7.handoffBack()
            report("Back")
        end,
        v3
    )
    v1 = false

    if transitions ~= nil then
        v1 = transitions.Back ~= nil
    end

    local v5 = {report}
    v3 = React.useCallback(
        function() -- Line: 62; upvalues: report (val)
            report("Cancel")
        end,
        v5
    )
    local v6 = false

    if transitions ~= nil then
        v6 = transitions.Cancel ~= nil
    end

    local createElement = React.createElement
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        flexItem = {FlexMode = Enum.UIFlexMode.Fill},
        Size = UDim2.fromScale(1, 0),
    }
    v8.scroll = {
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromScale(0, 1),
    }
    local v9 = {}
    local createElement_3 = React.createElement
    local v10 = {
        Hero = React.createElement(
            ODPTiltedCardsArt,
            {LayoutOrder = 1}
        ),
    }
    local createElement_4 = React.createElement
    local v11 = {}
    local createElement_5 = React.createElement
    local v12 = {
        Title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "amp-v2-wizard-odp-handoff-title",
                Text = props.title,
            }
        ),
    }
    v12.Description = if props.description == nil or props.description == "" then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
                LayoutOrder = 2,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "amp-v2-wizard-odp-handoff-description",
                Text = props.description,
            }
        )
    v11.Intro = createElement_5(
        View,
        {tag = "col gap-none size-full-0 auto-y", LayoutOrder = 1},
        v12
    )
    v10.Copy = createElement_4(
        View,
        {tag = "col gap-xlarge size-full-0 auto-y padding-x-xlarge padding-y-xlarge", LayoutOrder = 2},
        v11
    )
    v9.Content = createElement_3(
        View,
        {tag = "col gap-none size-full-0 auto-y"},
        v10
    )
    v7.Body = createElement_2(ScrollView, v8, v9)
    v7.Footer = React.createElement(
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
                    onActivated = v2,
                    variant = ButtonVariant.Emphasis,
                    size = InputSize.Medium,
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
    v5 = createElement(
        View,
        {tag = "col size-full"},
        v7
    )
    local createElement_10 = React.createElement
    v7 = {title = props.headerTitle}
    v7.onBack = if not v1 then nil else v4
    v7.onClose = if v1 then nil else if not v6 then nil else v3

    return createElement_10(
        FullPageChrome,
        v7,
        {Content = v5}
    )
end
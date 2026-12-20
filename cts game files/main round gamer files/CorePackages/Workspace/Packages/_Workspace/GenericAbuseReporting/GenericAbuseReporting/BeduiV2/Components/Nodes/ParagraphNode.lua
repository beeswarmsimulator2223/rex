-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.ParagraphNode
-- Decompile time: 5.41 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local Eyebrow = require(GenericAbuseReporting.BeduiV2.Components.Eyebrow)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = (require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)).useArTranslation
local useLayoutSlots = LayoutSlots.useLayoutSlots
local FFlagSupportSubmissionOnAllReportNodes = SharedFlags.FFlagSupportSubmissionOnAllReportNodes

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: useArTranslation (val), useLayoutSlots (val), React (val), Eyebrow (val), TextWithTranslation (val)
    -- upvalues: Footer (val), Button (val), ButtonVariant (val), Foundation (val)
    -- upvalues: FFlagSupportSubmissionOnAllReportNodes (val)
    -- types: a1: table
    local translateIntoString = useArTranslation().translateIntoString
    local v1 = useLayoutSlots()
    local Title = v1.Title
    local Layout = v1.Layout
    local v2 = {
        Eyebrow = React.createElement(
            Eyebrow,
            {layoutOrder = 0, eyebrow = a1.eyebrow}
        ),
    }
    v2.Title = React.createElement(
        Title,
        {layoutOrder = 1, input = a1.title, subtitle = a1.subtitle}
    )
    v2.Paragraph = React.createElement(
        TextWithTranslation,
        {tag = "size-full-0 auto-y text-body-small", layoutOrder = 2, input = a1.paragraph}
    )
    v2.Footer = if not a1.footerItems then
        nil
    else
        React.createElement(
            Footer,
            {additionalTag = "padding-top-medium", layoutOrder = 3, footerItems = a1.footerItems}
        )

    return React.createElement(
        Layout,
        {
            body = React.createElement(React.Fragment, nil, v2),
            actions = if not a1.onNext then
                nil
            else
                React.createElement(
                    Button,
                    {
                        text = translateIntoString(a1.nextButtonText),
                        variant = ButtonVariant.Emphasis,
                        fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        isLoading = if not FFlagSupportSubmissionOnAllReportNodes then false else a1.isSubmitting,
                        isDisabled = if not FFlagSupportSubmissionOnAllReportNodes then false else a1.isSubmitting,
                        onActivated = a1.onNext,
                    }
                ),
        }
    )
end)
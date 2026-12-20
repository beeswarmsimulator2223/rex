-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.ReviewNode
-- Decompile time: 5.38 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local View = Foundation.View

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local Eyebrow = require(GenericAbuseReporting.BeduiV2.Components.Eyebrow)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local PreviewBox = require(GenericAbuseReporting.BeduiV2.Components.PreviewBox)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = (require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)).useArTranslation
local useLayoutSlots = LayoutSlots.useLayoutSlots

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: useArTranslation (val), useLayoutSlots (val), React (val), View (val), Eyebrow (val), PreviewBox (val)
    -- upvalues: Dash (val), TextWithTranslation (val), Footer (val), Button (val), ButtonVariant (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local translateIntoString = useArTranslation().translateIntoString
    local v1 = useLayoutSlots()
    local Layout = v1.Layout
    local Title = v1.Title
    local createElement = React.createElement
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {}
    local eyebrow = a1.eyebrow
        and React.createElement(
            Eyebrow,
            {layoutOrder = 1, eyebrow = a1.eyebrow}
        )
    v3.Eyebrow = eyebrow
    v3.Title = React.createElement(
        Title,
        {layoutOrder = 2, input = a1.title, subtitle = a1.subtitle}
    )
    v2.TitleContainer = createElement_2(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 1},
        v3
    )
    local preview = a1.preview
        and React.createElement(
            PreviewBox,
            {layoutOrder = 2, preview = a1.preview}
        )
    v2.Preview = preview
    v2.DetailsContainer = React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 3},
        Dash.map(
            a1.details,
            function(a1) -- Line: 78; upvalues: React (upval), View (upval), TextWithTranslation (upval)
                return React.createElement(
                    View,
                    {tag = "col gap-xsmall size-full-0 auto-y"},
                    {
                        Heading = React.createElement(
                            TextWithTranslation,
                            {
                                tag = "size-full-0 auto-y text-body-medium",
                                layoutOrder = 1,
                                input = a1.heading,
                                fontStyle = {Font = Enum.Font.BuilderSansBold},
                            }
                        ),
                        Text = React.createElement(
                            TextWithTranslation,
                            {
                                tag = "size-full-0 auto-y text-body-medium",
                                layoutOrder = 2,
                                input = a1.text,
                            }
                        ),
                    }
                )
            end
        )
    )
    v2.Footer = if not a1.footerItems then
        nil
    else
        React.createElement(
            Footer,
            {additionalTag = "padding-top-medium", layoutOrder = 4, footerItems = a1.footerItems}
        )

    return React.createElement(
        Layout,
        {
            body = createElement(
                View,
                {tag = "col gap-large size-full-0 auto-y"},
                v2
            ),
            actions = if not a1.onNext then
                nil
            else
                React.createElement(
                    Button,
                    {
                        text = translateIntoString(a1.nextButtonText),
                        variant = ButtonVariant.Emphasis,
                        fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        isLoading = a1.isSubmitting,
                        isDisabled = a1.isSubmitting,
                        onActivated = a1.onNext,
                    }
                ),
        }
    )
end)
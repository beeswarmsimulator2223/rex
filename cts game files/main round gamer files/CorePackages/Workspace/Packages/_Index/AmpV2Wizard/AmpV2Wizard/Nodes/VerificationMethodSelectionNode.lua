-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.VerificationMethodSelectionNode
-- Decompile time: 7.03 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local InputLabel = Foundation.InputLabel
local ScrollView = Foundation.ScrollView
local OptionSelectorGroup = Foundation.OptionSelectorGroup
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

require(AmpV2Wizard.Types)

local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local FullPageChrome = require(AmpV2Wizard.FullPageChrome)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow
local u35 = {FAE = "square-person", IDV = "rectangle-person-with-three-horizontal-lines", CCV = "credit-card"}

return function(a1)
    -- Line: 51
    -- upvalues: OdpAnalytics (val), React (val), OptionSelectorGroup (val), u35 (val), View (val), Text (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), InputLabel (val), ScrollView (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val), FullPageChrome (val)
    local props = a1.props
    local report = a1.report
    local methods = props.methods or {}
    local u9 = OdpAnalytics.useOdpAnalytics(a1.ctx)
    local id = if methods[1] == nil then nil else methods[1].id
    local u19, u20 = React.useState(id)

    React.useEffect(
        function() -- Line: 61; upvalues: u9 (val), id (val)
            u9.verificationMethodSelectorShown(id)
        end,
        {}
    )

    local v1 = {u19, report, u9}
    local v2 = React.useCallback(
        function() -- Line: 65; upvalues: u19 (val), u9 (val), report (val)
            if u19 ~= nil then
                u9.verificationMethodContinue(u19)
                report(u19)
            end
        end,
        v1
    )
    local v3 = {report, u9}
    local v4 = React.useCallback(
        function() -- Line: 72; upvalues: u9 (val), report (val)
            u9.verificationMethodBack()
            report("Back")
        end,
        v3
    )
    local v5 = {u20, u9}
    v1 = React.useCallback(
        function(a1) -- Line: 77; upvalues: u9 (val), u20 (val); types: a1: string?
            if a1 ~= nil then
                u9.verificationMethodSelected(a1)
                u20(a1)
            end
        end,
        v5
    )
    v3 = {}

    for i, j in methods do
        v3[j.id] = (React.createElement(
            OptionSelectorGroup.Item,
            {
                value = j.id,
                label = j.label,
                description = j.description,
                icon = u35[j.id],
                LayoutOrder = i,
            }
        ))
    end

    v5 = React.createElement(
        View,
        {tag = "col gap-xlarge size-full-0 auto-y"},
        {
            TitleAndBody = React.createElement(
                View,
                {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = 1},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-left text-align-y-top content-emphasis",
                            LayoutOrder = 1,
                            testId = if not FFlagLuaAppAddTestIdsForArrow then
                                nil
                            else
                                "amp-v2-wizard-verification-method-title",
                            Text = props.title,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left text-align-y-top content-default",
                            LayoutOrder = 2,
                            testId = if not FFlagLuaAppAddTestIdsForArrow then
                                nil
                            else
                                "amp-v2-wizard-verification-method-description",
                            Text = props.description,
                        }
                    ),
                }
            ),
            Options = React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y padding-x-xsmall", LayoutOrder = 2},
                {
                    OptionsLabel = React.createElement(
                        InputLabel,
                        {LayoutOrder = 1, Text = props.optionsLabel}
                    ),
                    OptionList = React.createElement(
                        OptionSelectorGroup.Root,
                        {LayoutOrder = 2, value = u19, onValueChanged = v1},
                        {
                            Items = React.createElement(
                                View,
                                {tag = "col gap-medium size-full-0 auto-y"},
                                v3
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local v6 = false

    if a1.transitions ~= nil then
        v6 = a1.transitions.Back ~= nil
    end

    return React.createElement(
        FullPageChrome,
        {title = props.headerTitle, onBack = if not v6 then nil else v4},
        {
            Content = React.createElement(
                View,
                {tag = "col size-full"},
                {
                    Body = React.createElement(
                        ScrollView,
                        {
                            LayoutOrder = 1,
                            flexItem = {FlexMode = Enum.UIFlexMode.Fill},
                            Size = UDim2.fromScale(1, 0),
                            scroll = {
                                ScrollingDirection = Enum.ScrollingDirection.Y,
                                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                CanvasSize = UDim2.fromScale(0, 1),
                            },
                        },
                        {
                            Content = React.createElement(
                                View,
                                {
                                    tag = "col gap-none size-full-0 auto-y padding-x-xlarge padding-y-xlarge",
                                },
                                {Body = v5}
                            ),
                        }
                    ),
                    Footer = if u19 == nil then
                        nil
                    else
                        React.createElement(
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
                                        text = props.continueLabel,
                                        onActivated = v2,
                                        variant = ButtonVariant.Emphasis,
                                        size = InputSize.Medium,
                                        width = UDim.new(1, 0),
                                    }
                                ),
                            }
                        ),
                }
            ),
        }
    )
end
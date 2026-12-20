-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.InterventionDialogFooter
-- Decompile time: 2.52 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local React = require(Parent.React)
local InlineAppealLink = require(InterventionShared.Components.genericComponents.InlineAppealLink)

require(InterventionShared.Utils.Types)

local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Text = Foundation.Text
local View = Foundation.View
local FFlagUFRSupportDisclaimerVariant = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: React (val), View (val), InlineAppealLink (val), FFlagUFRSupportDisclaimerVariant (val), Button (val)
    -- upvalues: ButtonVariant (val), ButtonSize (val), Text (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local isAppealable = a1.isAppealable
        and React.createElement(
            InlineAppealLink,
            {
                LayoutOrder = 1,
                disclaimerVariant = if not FFlagUFRSupportDisclaimerVariant then nil else a1.disclaimerVariant,
                onActivated = a1.onAppealActivated,
            }
        )
    v1.AppealLink = isAppealable
    v1.Cta = React.createElement(
        Button,
        {
            testId = "intervention-dialog-footer-cta",
            LayoutOrder = 2,
            variant = ButtonVariant.Emphasis,
            size = ButtonSize.Medium,
            text = a1.ctaText,
            onActivated = a1.onCtaActivated,
            width = UDim.new(1, 0),
        }
    )
    local dsaMessage = a1.dsaMessage

    if dsaMessage then
        dsaMessage = false

        if a1.dsaMessage ~= "" then
            dsaMessage = React.createElement(
                Text,
                {
                    tag = "auto-xy text-caption-small text-wrap text-align-x-left content-default",
                    testId = "intervention-dialog-footer-dsa-message",
                    LayoutOrder = 3,
                    Text = a1.dsaMessage,
                }
            )
        end
    end

    v1.DsaMessage = dsaMessage

    return createElement(
        View,
        {
            tag = "col no-flex gap-medium size-full-0 auto-y",
            testId = "intervention-dialog-footer",
            LayoutOrder = 3,
        },
        v1
    )
end)
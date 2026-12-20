-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.AbuseReportTooltip
-- Decompile time: 2.62 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Coachmark = Foundation.Coachmark
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 32
        -- upvalues: useArTranslation (val), React (val), Coachmark (val), PopoverAlign (val), PopoverSide (val)
        -- upvalues: ButtonVariant (val)
        -- types: a1: table
        local translateIntoString = useArTranslation().translateIntoString
        return React.createElement(
            Coachmark,
            {
                title = translateIntoString(a1.tooltipTitle),
                text = translateIntoString(a1.tooltipText),
                isOpen = a1.isOpen,
                align = PopoverAlign.End,
                side = PopoverSide.Bottom,
                onClose = a1.onClose,
                actions = if not a1.buttonLabel then
                    nil
                else
                    {
                        {
                            text = translateIntoString(a1.buttonLabel),
                            onActivated = React.useCallback(
                                function() -- Line: 35; upvalues: a1 (val)
                                    a1.onClose()
                                end,
                                {a1.onClose}
                            ),
                            variant = ButtonVariant.Emphasis,
                        },
                    },
                LayoutOrder = a1.layoutOrder,
                ref = a2,
            },
            a1.children
        )
    end)
)
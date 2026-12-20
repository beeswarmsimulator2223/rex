-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Subtitle
-- Decompile time: 2.11 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local useArTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: useArTranslation (val), React (val), IconName (val), getIconRichText (val), Text (val)
    -- types: a1: table
    local translateIntoString = (useArTranslation()).translateIntoString
    local useMemo = React.useMemo
    local v1 = {a1.subtitle}
    local v2 = useMemo(
        function() -- Line: 28; upvalues: a1 (val), IconName (upval), getIconRichText (upval)
            if a1.subtitle and a1.subtitle.leading then
                local v1 = IconName[a1.subtitle.leading]

                if v1 then
                    return getIconRichText(v1)
                end
            end

            return ""
        end,
        v1
    )

    if not a1.subtitle then
        return nil
    end

    return React.createElement(
        Text,
        {
            RichText = true,
            tag = "auto-xy text-body-medium content-default",
            Text = ("%* %*"):format(v2, (translateIntoString(a1.subtitle.text))),
            LayoutOrder = a1.layoutOrder,
        }
    )
end)
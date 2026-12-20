-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Eyebrow
-- Decompile time: 0.94 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

return React.memo(function(a1) -- Line: 20; upvalues: React (val), TextWithTranslation (val); types: a1: table
    if not a1.eyebrow then
        return nil
    end

    return React.createElement(
        TextWithTranslation,
        {
            tag = "size-full-0 auto-y text-label-large",
            input = a1.eyebrow,
            LayoutOrder = a1.layoutOrder,
        }
    )
end)
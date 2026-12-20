-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Shared.RecentlyLeftBadge
-- Decompile time: 1.41 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = (require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)).useArTranslation
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: useArTranslation (val), React (val), Badge (val), BadgeVariant (val)
    -- types: a1: table
    return React.createElement(
        Badge,
        {
            text = (useArTranslation()).translateIntoString(a1.text),
            variant = BadgeVariant.Neutral,
            LayoutOrder = a1.layoutOrder,
        }
    )
end)
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Footer
-- Decompile time: 2.79 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useDefaultTags = Foundation.Hooks.useDefaultTags
local View = Foundation.View

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local LinkOpenedSource = analyticsService.LinkOpenedSource

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useDefaultTags (val), React (val), TextWithTranslation (val), LinkOpenedSource (val), View (val)
    -- types: a1: table
    local v1 = useDefaultTags(a1.additionalTag, "col gap-small size-full-0 auto-y")

    if a1.footerItems and #a1.footerItems ~= 0 then
        local v2 = {}

        for i, v in ipairs(a1.footerItems) do
            table.insert(
                v2,
                (React.createElement(
                    TextWithTranslation,
                    {
                        tag = "auto-xy text-body-small",
                        input = v.label,
                        linkId = v.id,
                        linkSource = LinkOpenedSource.Footer,
                        layoutOrder = i,
                    }
                ))
            )
        end

        return React.createElement(
            View,
            {padding = a1.padding, tag = v1, LayoutOrder = a1.layoutOrder},
            v2
        )
    end

    return nil
end)
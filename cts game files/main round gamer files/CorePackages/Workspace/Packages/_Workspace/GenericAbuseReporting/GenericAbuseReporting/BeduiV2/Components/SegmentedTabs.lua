-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.SegmentedTabs
-- Decompile time: 2.85 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local useArTranslation = (require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)).useArTranslation

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), useArTranslation (val), React (val), View (val), StateLayerAffordance (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local id, v1
    local v2 = useTokens()
    local translateIntoString = useArTranslation().translateIntoString
    local onActivated = a1.onActivated
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1.tabs, v4, v5 do
        v1 = j.id == a1.activeTabId
        id = j.id
        v3[id] = (React.createElement(
            View,
            {
                tag = "row align-x-center align-y-center fill size-0-full padding-small radius-small",
                testId = ("--trust-and-safety-generic-abuse-reporting-list-tab-%*"):format(j.id),
                LayoutOrder = i,
                backgroundStyle = if not v1 then nil else v2.Color.Shift.Shift_400,
                stateLayer = if not v1 then nil else {affordance = StateLayerAffordance.None},
                onActivated = function() -- Line: 41; upvalues: onActivated (val), j (val)
                    onActivated(j.id)
                end,
            },
            {
                Label = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-truncate-end content-emphasis",
                        Text = translateIntoString(j.label),
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-xsmall size-full-1000 padding-xsmall radius-medium bg-surface-300",
        },
        v3
    )
end)
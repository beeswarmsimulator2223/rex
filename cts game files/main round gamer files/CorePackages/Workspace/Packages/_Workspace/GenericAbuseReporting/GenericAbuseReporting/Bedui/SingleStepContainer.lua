-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.SingleStepContainer
-- Decompile time: 2.70 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local SingleStepInnerContentRenderer = require(GenericAbuseReporting.Bedui.SingleStepInnerContentRenderer)

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: useTokens (val), React (val), View (val), Text (val), SingleStepInnerContentRenderer (val)
    -- types: a1: table
    local v1 = useTokens()
    local contentConfig = a1.contentConfig or a1.node.innerContentConfig
    local createElement = React.createElement
    local v2 = {
        Title = React.createElement(
            Text,
            {
                TextWrapped = true,
                tag = "auto-xy padding-bottom-medium",
                LayoutOrder = 0,
                Text = a1.node.title,
                fontStyle = v1.Typography.HeadingLarge,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        ),
    }
    v2.Subtitle = if not a1.node.subtitle or not (#a1.node.subtitle > 0) then
        nil
    else
        React.createElement(
            Text,
            {
                TextWrapped = true,
                tag = "auto-xy padding-bottom-medium",
                LayoutOrder = 1,
                Text = a1.node.subtitle,
                fontStyle = v1.Typography.LabelLarge,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
    v2.InnerContent = React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = 2},
        {
            InnerContentRenderer = React.createElement(
                SingleStepInnerContentRenderer,
                {
                    contentConfig = contentConfig,
                    formDataKeysWithError = a1.formDataKeysWithError,
                }
            ),
        }
    )

    return createElement(
        View,
        {tag = "size-full-0 auto-y col gap-medium"},
        v2
    )
end)
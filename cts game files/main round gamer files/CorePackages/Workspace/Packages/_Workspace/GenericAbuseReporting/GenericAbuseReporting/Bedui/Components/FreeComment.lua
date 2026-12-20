-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Components.FreeComment
-- Decompile time: 4.47 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local ComponentSubtext = require(GenericAbuseReporting.Bedui.Components.ComponentSubtext)
local CommentTextField = require(GenericAbuseReporting.Common.CommentTextField)
local useFormData = require(GenericAbuseReporting.Bedui.Provider.useFormData)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), useFormData (val), View (val), Text (val), CommentTextField (val)
    -- upvalues: ComponentSubtext (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState("")
    local updateForm = useFormData().updateForm

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col gap-small", LayoutOrder = a1.layoutOrder},
        {
            Prompt = React.createElement(
                Text,
                {
                    tag = "auto-xy",
                    LayoutOrder = 0,
                    Text = a1.component.freeComment.prompt,
                }
            ),
            FreeCommentContainer = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y col align-x-left stroke-thick stroke-default radius-medium",
                    LayoutOrder = 1,
                },
                {
                    FreeComment = React.createElement(
                        CommentTextField,
                        {
                            layoutOrder = 1,
                            text = v2,
                            placeholderText = a1.component.freeComment.placeholder,
                            backgroundColor3 = v1.Color.Shift.Shift_100.Color3,
                            backgroundTransparency = v1.Color.Shift.Shift_100.Transparency,
                            onUpdate = React.useCallback(
                                function(a1_2)
                                    -- Line: 29
                                    -- upvalues: u7 (val), updateForm (val), a1 (val)
                                    -- types: a1_2: string
                                    u7(a1_2)
                                    updateForm(a1.component.formDataKey, a1_2)
                                end,
                                {updateForm, a1.component.formDataKey}
                            ),
                        }
                    ),
                }
            ),
            ComponentSubtext = React.createElement(
                ComponentSubtext,
                {
                    layoutOrder = 2,
                    isErrorState = a1.isErrorState,
                    isOptional = a1.component.isOptional,
                    requirementMessage = a1.component.requirementMessage,
                }
            ),
        }
    )
end)
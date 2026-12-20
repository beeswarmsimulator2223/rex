-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Components.Dropdown
-- Decompile time: 4.87 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local ComponentSubtext = require(GenericAbuseReporting.Bedui.Components.ComponentSubtext)
local DropdownWithPopover = require(GenericAbuseReporting.Common.DropdownWithPopover)
local useFormData = require(GenericAbuseReporting.Bedui.Provider.useFormData)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useFormData (val), React (val), Cryo (val), View (val), Text (val), DropdownWithPopover (val)
    -- upvalues: ComponentSubtext (val)
    -- types: a1: table
    local updateForm = useFormData().updateForm
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col gap-small", LayoutOrder = a1.layoutOrder},
        {
            Prompt = React.createElement(
                Text,
                {tag = "auto-xy", LayoutOrder = 0, Text = a1.component.dropdown.prompt}
            ),
            DropdownMenuContainer = React.createElement(
                View,
                {tag = "size-full-0 auto-y col gap-small", LayoutOrder = 1, ZIndex = 3},
                {
                    DropdownWithPopover = React.createElement(
                        DropdownWithPopover,
                        {
                            layoutOrder = 1,
                            placeholder = a1.component.dropdown.placeholder,
                            onChange = React.useCallback(
                                function(a1_2)
                                    -- Line: 36
                                    -- upvalues: updateForm (val), a1 (val)
                                    -- types: a1_2: string
                                    updateForm(a1.component.formDataKey, a1_2)
                                end,
                                {a1.component.formDataKey}
                            ),
                            cellDatas = React.useMemo(
                                function() -- Line: 27; upvalues: Cryo (upval), a1 (val)
                                    return Cryo.List.map(
                                        a1.component.dropdown.items,
                                        function(a1) -- Line: 28
                                            return {
                                                text = a1.label or "",
                                                value = a1.formDataValue,
                                            }
                                        end
                                    )
                                end,
                                {a1.component.dropdown.items}
                            ),
                            errorState = a1.isErrorState,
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
            ),
        }
    )
end)
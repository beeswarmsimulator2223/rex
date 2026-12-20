-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiCheckbox
-- Decompile time: 4.15 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Checkbox = Foundation.Checkbox

return React.memo(function(a1) -- Line: 28; upvalues: React (val), Checkbox (val); types: a1: table
    local v1, u9 = React.useState(a1.isChecked == true)
    local onActivated = a1.onActivated

    return React.createElement(
        Checkbox,
        {
            label = a1.label or "",
            hint = a1.hint,
            isChecked = v1,
            isIndeterminate = a1.isIndeterminate,
            isDisabled = a1.isDisabled,
            onActivated = React.useCallback(
                function(a1) -- Line: 32; upvalues: u9 (val), onActivated (val); types: a1: boolean
                    u9(a1)

                    if onActivated then
                        onActivated(
                            nil,
                            nil,
                            {isChecked = a1}
                        )
                    end
                end,
                {onActivated}
            ),
            size = a1.size,
            placement = a1.placement,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            LayoutOrder = a1.layoutOrder,
            ZIndex = a1.zIndex,
            Selectable = a1.selectable,
            testId = a1.testId or "--sdui-checkbox",
        }
    )
end)
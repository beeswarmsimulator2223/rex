-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.SearchRow.SearchRow
-- Decompile time: 4.79 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SearchField = require(script.Parent.SearchField)

return function(a1) -- Line: 44; upvalues: React (val), Foundation (val), SearchField (val); types: a1: table
    local onExit = a1.onExit
    local v1 = a1.exitVariant or "Cancel"
    local v2 = a1.exitTestId or "SearchRow"
    local height = a1.height
    local paddingHorizontal = a1.paddingHorizontal
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {tag = {["row align-y-center gap-small"] = true, ["size-full"] = height == nil}}
    v3.Size = if not height then nil else UDim2.new(1, 0, 0, height)
    v3.LayoutOrder = a1.LayoutOrder
    v3.padding = if not paddingHorizontal then
        nil
    else
        {
            left = UDim.new(0, paddingHorizontal),
            right = UDim.new(0, paddingHorizontal),
        }
    local v4 = {
        back = if not onExit or v1 ~= "Chevron" then
            nil
        else
            React.createElement(
                Foundation.IconButton,
                {
                    LayoutOrder = 1,
                    icon = Foundation.Enums.IconName.ChevronLargeLeft,
                    size = Foundation.Enums.InputSize.Medium,
                    testId = ("%*Back"):format(v2),
                    onActivated = onExit,
                }
            ),
        field = React.createElement(
            Foundation.View,
            {tag = "grow auto-y", LayoutOrder = 2},
            {
                input = React.createElement(
                    SearchField,
                    {
                        text = a1.text,
                        placeholder = a1.placeholder,
                        shouldAutoFocus = a1.shouldAutoFocus,
                        onChanged = a1.onChanged,
                        onExit = onExit,
                        onFocusGained = a1.onFocusGained,
                        testId = a1.testId,
                    }
                ),
            }
        ),
    }
    v4.cancel = if not onExit or v1 ~= "Cancel" then
        nil
    else
        React.createElement(
            Foundation.Button,
            {
                LayoutOrder = 3,
                text = a1.cancelText or "",
                variant = Foundation.Enums.ButtonVariant.Utility,
                size = Foundation.Enums.InputSize.Medium,
                testId = ("%*Cancel"):format(v2),
                onActivated = onExit,
            }
        )

    return createElement(View, v3, v4)
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSendRow
-- Decompile time: 18.63 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local TextInput = Foundation.TextInput
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 21
    -- upvalues: React (val), View (val), TextInput (val), InputSize (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local u4, v1 = React.useState("")
    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", testId = "share-send-row"},
        {
            MessageInput = React.createElement(
                TextInput,
                {
                    label = "",
                    LayoutOrder = 1,
                    testId = "share-message-input",
                    isDisabled = a1.isLoading,
                    onChanged = v1,
                    onFocusGained = a1.onFocusGained,
                    placeholder = a1.messagePlaceholder,
                    size = InputSize.Medium,
                    text = u4,
                    width = UDim.new(1, 0),
                }
            ),
            SendButton = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    testId = "share-send-button",
                    text = a1.label,
                    variant = ButtonVariant.Emphasis,
                    isLoading = a1.isLoading,
                    size = InputSize.Medium,
                    onActivated = React.useCallback(
                        function() -- Line: 23; upvalues: a1 (val), u4 (val)
                            a1.onActivated(u4)
                        end,
                        {u4, a1.onActivated}
                    ),
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
end
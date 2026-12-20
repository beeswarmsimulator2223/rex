-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.SearchRow.SearchFieldView
-- Decompile time: 2.21 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SearchInput = Foundation.SearchInput

return function(a1) -- Line: 23; upvalues: React (val), Foundation (val), SearchInput (val); types: a1: table
    local v1 = a1.testId or "SearchField"
    return React.createElement(
        Foundation.View,
        {
            tag = "size-full-0 auto-y",
            testId = ("%*View"):format(v1),
            LayoutOrder = a1.LayoutOrder,
            ref = a1.containerRef,
        },
        {
            Input = React.createElement(
                SearchInput,
                {
                    text = a1.text,
                    placeholder = a1.placeholder,
                    onChanged = a1.onChanged,
                    onFocusGained = a1.onFocusGained,
                    onFocusLost = a1.onFocusLost,
                    ref = a1.inputRef,
                    width = UDim.new(1, 0),
                    testId = ("%*Input"):format(v1),
                }
            ),
        }
    )
end
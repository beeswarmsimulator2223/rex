-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchBar.SearchBarView
-- Decompile time: 1.24 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SearchInput = Foundation.SearchInput
local View = Foundation.View

return function(a1) -- Line: 22; upvalues: React (val), View (val), SearchInput (val); types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", testId = "SearchBar", LayoutOrder = a1.LayoutOrder},
        {
            Input = React.createElement(
                SearchInput,
                {
                    testId = "SearchBar.Input",
                    onChanged = a1.onChanged,
                    onFocusGained = a1.onFocusGained,
                    onFocusLost = a1.onFocusLost,
                    placeholder = a1.placeholder,
                    text = a1.query,
                    ref = a1.textInputRef,
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
end
-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInput.InputHint
-- Decompile time: 1.15 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local InputLabelSize = require(Foundation.Enums.InputLabelSize)
local Medium = InputLabelSize.Medium

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: Medium (val), React (val), InputLabelSize (val), Text (val)
    -- types: a1: table
    local size = a1.size

    if not size then
        size = Medium
    end

    return React.createElement(
        Text,
        {
            Text = a1.text,
            tag = React.useMemo(
                function() -- Line: 26; upvalues: a1 (val), size (val), InputLabelSize (upval)
                    local v1 = {
                        ["size-0 auto-xy text-wrap text-align-x-left text-align-y-top"] = true,
                        ["content-muted"] = a1.isDisabled,
                        ["content-default"] = not a1.isDisabled,
                    }
                    local v2 = true

                    if size ~= InputLabelSize.Small then
                        v2 = size == InputLabelSize.XSmall
                    end

                    v1["text-caption-small"] = v2
                    v2 = true

                    if size ~= InputLabelSize.Medium then
                        v2 = size == InputLabelSize.Large
                    end

                    v1["text-caption-medium"] = v2

                    return v1
                end,
                {a1.isDisabled, size}
            ),
            testId = a1.testId,
            LayoutOrder = a1.LayoutOrder,
            padding = a1.padding,
        }
    )
end)
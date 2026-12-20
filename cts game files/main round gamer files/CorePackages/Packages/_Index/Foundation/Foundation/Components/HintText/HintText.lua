-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HintText.HintText
-- Decompile time: 1.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)

return React.memo(
    React.forwardRef(function(a1, a2) -- Line: 20; upvalues: React (val), Text (val), withCommonProps (val)
        local createElement = React.createElement
        local v1 = {Text = a1.text}
        local v2 = {
            ["size-full-0 auto-y text-caption-small text-align-x-left text-align-y-top text-wrap"] = true,
            ["content-action-alert"] = a1.hasError,
        }
        local isDisabled = a1.isDisabled and not a1.hasError
        v2["content-muted"] = isDisabled
        v2["content-default"] = not a1.isDisabled and not a1.hasError
        v1.tag = v2
        v1.ref = a2

        return createElement(Text, withCommonProps(a1, v1))
    end)
)
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.PriceLineItem
-- Decompile time: 1.50 ms

local Parent = script:FindFirstAncestor("IAPExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local combineReactTags = (require(Parent.RoactUtils)).combineReactTags

return function(a1)
    -- Line: 24
    -- upvalues: React (val), combineReactTags (val), View (val), Text (val)
    -- types: a1: table
    local u2 = a1.textStyle or "text-body-small content-emphasis"
    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            tag = a1.tag or "row size-full-0 auto-y align-y-top padding-x-xsmall",
        },
        {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    RichText = true,
                    Text = a1.label,
                    Size = UDim2.new(0.8, 0, 0, 0),
                    tag = React.useMemo(
                        function() -- Line: 26; upvalues: combineReactTags (upval), u2 (val)
                            return combineReactTags("auto-y", u2, "content-emphasis", "text-align-x-left", "text-wrap")
                        end,
                        {u2}
                    ),
                }
            ),
            Amount = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    RichText = true,
                    Text = a1.amount,
                    Size = UDim2.new(0.2, 0, 0, 0),
                    tag = React.useMemo(
                        function() -- Line: 29; upvalues: combineReactTags (upval), u2 (val)
                            return combineReactTags("auto-y", u2, "content-emphasis", "text-align-x-right")
                        end,
                        {u2}
                    ),
                }
            ),
        }
    )
end
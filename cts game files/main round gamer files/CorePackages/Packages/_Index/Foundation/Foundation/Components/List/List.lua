-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.List.List
-- Decompile time: 3.03 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.InputSize)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local ListContext = require(script.Parent.ListContext)
local u34 = {
    testId = "--foundation-list",
    hasDivider = {hasDivider = true, isInset = true},
    isContained = {isContained = false, hasMargin = true},
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 33
        -- upvalues: withDefaults (val), u34 (val), React (val), View (val), withCommonProps (val), ListContext (val)
        local u5 = withDefaults(a1, u34)
        local hasDivider_3 = if type(u5.hasDivider) ~= "boolean" then
            u5.hasDivider.hasDivider
        else
            u5.hasDivider
        local u12 = 0

        if hasDivider_3 then
            React.Children.forEach(
                u5.children,
                function(a1) -- Line: 39; upvalues: u12 (ref)
                    if a1 and a1.props and a1.props.LayoutOrder then
                        u12 = math.max(u12, a1.props.LayoutOrder)
                    end
                end
            )
        end

        local isContained = if type(u5.isContained) ~= "boolean" then
            u5.isContained.isContained
        else
            u5.isContained
        local hasMargin = if not isContained then
            if type(u5.isContained) ~= "table" then true else u5.isContained.hasMargin
        else
            true
        local hasDivider = if type(u5.hasDivider) ~= "boolean" then
            u5.hasDivider.isInset
        else
            u5.hasDivider

        return (React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    tag = {
                        ["col size-full-0 auto-y"] = true,
                        ["stroke-default radius-large"] = isContained,
                    },
                    ref = a2,
                }
            ),
            {
                ListContext = React.createElement(
                    ListContext.Provider,
                    {
                        value = React.useMemo(
                            function()
                                -- Line: 56
                                -- upvalues: u5 (val), isContained (val), hasDivider (val), hasMargin (val), u12 (ref)
                                return {
                                    hasDivider = u5.hasDivider,
                                    isContained = isContained,
                                    isInset = hasDivider,
                                    hasMargin = hasMargin,
                                    lastLayoutOrder = u12,
                                    size = u5.size,
                                    testId = u5.testId,
                                }
                            end,
                            {
                                hasDivider_3,
                                isContained,
                                hasDivider,
                                hasMargin,
                                u12,
                                u5.size,
                                u5.testId,
                            }
                        ),
                    },
                    u5.children
                ),
            }
        ))
    end)
)
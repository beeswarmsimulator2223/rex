-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Accordion.Item.AccordionItem
-- Decompile time: 12.14 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Icon = BuilderIcons.Icon
local Divider = require(Foundation.Components.Divider)
local Icon_2 = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useAccordion = require(script.Parent.Parent.useAccordion)
local useTokens = require(Foundation.Providers.Style.useTokens)
local InputPlacement = require(Foundation.Enums.InputPlacement)

require(Foundation.Enums.InputSize)
require(Foundation.Providers.Style.Tokens)

local useAccordionItemVariants = require(script.Parent.Parent.useAccordionItemVariants)
local u82 = {hasDivider = true, isExpanded = false}

local function getCommonEaseConfig(a1) -- Line: 72
    return {easingStyle = a1.Ease.StandardOut, duration = a1.Time.Time_300}
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 79
        -- upvalues: withDefaults (val), u82 (val), useTokens (val), usePreferences (val), React (val), ReactOtter (val)
        -- upvalues: useAccordion (val), useAccordionItemVariants (val), InputPlacement (val), Text (val), View (val)
        -- upvalues: withCommonProps (val), Icon_2 (val), Icon (val), Divider (val)
        local v1
        local u5 = withDefaults(a1, u82)
        local u7 = useTokens()
        local reducedMotion = usePreferences().reducedMotion
        local v2 = {u7}
        local u16 = React.useMemo(
            function() -- Line: 84; upvalues: u7 (val)
                return {easingStyle = u7.Ease.StandardOut, duration = u7.Time.Time_300}
            end,
            v2
        )
        local u20, u21 = React.useState(u5.isExpanded)
        local u25 = React.useRef(false)
        local v3, u30 = ReactOtter.useAnimatedBinding(0)
        local v4, u36 = ReactOtter.useAnimatedBinding(
            0,
            function() -- Line: 92; upvalues: u25 (val), u21 (val)
                if u25.current then
                    u21(false)

                    u25.current = false
                end
            end
        )
        local u40 = React.useRef(nil)
        local v5 = {reducedMotion, u16}
        local u47 = React.useCallback(
            function()
                -- Line: 99
                -- upvalues: reducedMotion (val), u36 (val), ReactOtter (upval), u30 (val), u21 (val), u25 (val)
                -- upvalues: u16 (val)
                if not reducedMotion then
                    u25.current = true
                    u36(ReactOtter.ease(0, u16))
                    u30(ReactOtter.ease(0, u16))

                    return
                end

                u36((ReactOtter.instant(0)))
                u30((ReactOtter.instant(0)))
                u21(false)

                u25.current = false
            end,
            v5
        )
        local v6 = {u40, u20, reducedMotion, u16}
        local v7 = React.useCallback(
            function()
                -- Line: 113
                -- upvalues: u40 (val), u20 (val), reducedMotion (val), u36 (val), ReactOtter (upval), u16 (val)
                if u40 and u40.current and u20 then
                    if reducedMotion then
                        u36((ReactOtter.instant(u40.current.AbsoluteSize.Y)))
                        return
                    end

                    u36(ReactOtter.ease(u40.current.AbsoluteSize.Y, u16))
                end
            end,
            v6
        )
        local useEffect = React.useEffect
        local v8 = {u5.isExpanded}

        useEffect(
            function() -- Line: 124; upvalues: u20 (val), u5 (val), u47 (val), u21 (val)
                if u20 and not u5.isExpanded then
                    u47()
                    return
                end

                u21(u5.isExpanded)
            end,
            v8
        )

        v8 = {u20, reducedMotion, u16}
        React.useEffect(
            function()
                -- Line: 132
                -- upvalues: u20 (val), reducedMotion (val), u30 (val), ReactOtter (upval), u16 (val)
                if u20 then
                    if reducedMotion then
                        u30((ReactOtter.instant(-180)))
                        return
                    end

                    u30(ReactOtter.ease(-180, u16))
                end
            end,
            v8
        )

        v5 = useAccordion()
        local onAccordionItemActivated = v5.onAccordionItemActivated
        local itemSize = v5.itemSize
        local isContained = v5.isContained
        local chevronPosition = v5.chevronPosition
        local v9 = useAccordionItemVariants(u7, itemSize, isContained)
        local v10 = if not (chevronPosition == InputPlacement.Start) then 1 else 3
        local v11 = {u20}
        local v12 = React.useCallback(
            function() -- Line: 153; upvalues: u20 (val), u47 (val), u21 (val)
                if u20 then
                    u47()
                    return
                end

                u21(true)
            end,
            v11
        )
        local onActivated = if not u5.onActivated then
            if not onAccordionItemActivated then v12 else onAccordionItemActivated(u5.id, u20)
        else
            u5.onActivated
        u5.testId = ("%*--item-%*"):format(v5.testId, u5.id)
        v11 = u5.description ~= nil
        local v13 = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = u5.text,
                tag = {[v9.text.tag] = true, ["grow"] = not v11, ["size-full-0"] = v11},
                testId = ("%*--title"):format(u5.testId),
            }
        )
        local icon = if not u5.icon then u5.leadingIcon else u5.icon
        local createElement_2 = React.createElement
        local v14 = withCommonProps(
            u5,
            {
                tag = v9.container.tag,
                AutomaticSize = Enum.AutomaticSize.Y,
                stateLayer = v9.container.stateLayer,
                ref = a2,
            }
        )
        local v15 = {}
        local createElement_3 = React.createElement
        local v16 = {LayoutOrder = 1, tag = v9.header.tag}
        v16.AutomaticSize = if not v11 then nil else Enum.AutomaticSize.Y
        v16.onActivated = onActivated
        v16.testId = ("%*--header"):format(u5.testId)
        local v17 = {
            Icon = if not icon then
                nil
            else
                React.createElement(
                    Icon_2,
                    {
                        LayoutOrder = v10,
                        name = if type(icon) ~= "table" then icon else icon.name,
                        variant = if type(icon) ~= "table" then nil else icon.variant,
                        style = v9.icon.style,
                        size = v9.icon.size,
                        testId = ("%*--leading-icon"):format(u5.testId),
                    }
                ),
            Title = if v11 then nil else v13,
        }
        v17.TextContainer = if not v11 then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = v9.textContainer.tag,
                    testId = ("%*--text-container"):format(u5.testId),
                },
                {
                    Title = v13,
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 3,
                            TextWrapped = false,
                            Text = u5.description,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            tag = v9.description.tag,
                            testId = ("%*--description"):format(u5.testId),
                        }
                    ),
                }
            )
        v17.CollapseIcon = React.createElement(
            View,
            {
                tag = "auto-xy",
                LayoutOrder = if not v1 then 3 else 1,
                testId = ("%*--collapse-icon-container"):format(u5.testId),
            },
            {
                Icon = React.createElement(
                    Icon_2,
                    {
                        name = Icon.ChevronLargeDown,
                        Rotation = v3,
                        style = v9.icon.style,
                        size = v9.icon.size,
                        testId = ("%*--collapse-icon"):format(u5.testId),
                    }
                ),
            }
        )
        v15.Header = createElement_3(View, v16, v17)
        v15.Content = if not u20 then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "col",
                    LayoutOrder = 2,
                    ClipsDescendants = true,
                    testId = ("%*--content"):format(u5.testId),
                    Size = if not v4 then
                        nil
                    else
                        v4:map(function(a1) -- Line: 247
                            return UDim2.new(1, 0, 0, a1)
                        end),
                },
                {
                    AnimatedContainer = React.createElement(
                        View,
                        {
                            tag = v9.content.tag,
                            ref = u40,
                            onAbsoluteSizeChanged = v7,
                            flexItem = {FlexMode = Enum.UIFlexMode.None},
                            testId = ("%*--animated-content"):format(u5.testId),
                        },
                        {u5.children}
                    ),
                }
            )
        v15.Divider = if not u5.hasDivider then
            nil
        else
            React.createElement(
                Divider,
                {LayoutOrder = 3, testId = ("%*--divider"):format(u5.testId)}
            )

        return createElement_2(View, v14, v15)
    end)
)
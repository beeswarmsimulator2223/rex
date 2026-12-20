-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Breadcrumb.Breadcrumb
-- Decompile time: 14.19 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Icon = BuilderIcons.Icon
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local InputSize = require(Foundation.Enums.InputSize)
local LinkVariant = require(Foundation.Enums.LinkVariant)
local Icon_2 = require(Foundation.Components.Icon)
local IconButton = require(Foundation.Components.IconButton)
local Link = require(Foundation.Components.Link)
local Menu = require(Foundation.Components.Menu)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local BreadcrumbAccessory = require(script.Parent.BreadcrumbAccessory)
local useBreadcrumbVariants = require(script.Parent.useBreadcrumbVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u76 = {testId = "--foundation-breadcrumb", size = InputSize.Medium}

local function BreadcrumbItem(a1)
    -- Line: 90
    -- upvalues: React (val), Text (val), Link (val), LinkVariant (val), View (val), BreadcrumbAccessory (val)
    -- upvalues: Icon_2 (val), Icon (val)
    -- types: a1: table
    local createElement_2, tag, v1, v2
    local item = a1.item
    local variantProps = a1.variantProps
    local testId = a1.testId

    if a1.isCurrent then
        createElement_2 = React.createElement
        v2 = {LayoutOrder = 1, Text = item.text}
        tag = if not a1.isCurrent then
            variantProps.label.tag
        else
            variantProps.current.tag
        v2.tag = tag
        v2.testId = ("%*--text"):format(testId)
        v1 = createElement_2(Text, v2)
    elseif item.onActivated ~= nil then
        v1 = React.createElement(
            Link,
            {
                hasUnderline = false,
                LayoutOrder = 1,
                text = item.text,
                onActivated = item.onActivated,
                variant = LinkVariant.Standard,
                size = a1.size,
                testId = ("%*--link"):format(testId),
            }
        )
    else
        createElement_2 = React.createElement
        v2 = {LayoutOrder = 1, Text = item.text}
        tag = if not a1.isCurrent then
            variantProps.label.tag
        else
            variantProps.current.tag
        v2.tag = tag
        v2.testId = ("%*--text"):format(testId)
        v1 = createElement_2(Text, v2)
    end

    return React.createElement(
        View,
        {
            tag = variantProps.item.tag,
            ref = item.ref,
            onActivated = if not a1.hasDropdown then nil else a1.onDropdownActivated,
            LayoutOrder = a1.LayoutOrder,
            testId = testId,
        },
        {
            Leading = if item.leading == nil then
                nil
            else
                React.createElement(
                    BreadcrumbAccessory,
                    {
                        LayoutOrder = 1,
                        config = item.leading,
                        variant = variantProps.accessory,
                        testId = ("%*--leading"):format(testId),
                    }
                ),
            ItemText = React.createElement(
                View,
                {LayoutOrder = 2, tag = variantProps.itemText.tag},
                {
                    Text = v1,
                    Chevron = if not a1.hasDropdown then
                        nil
                    else
                        React.createElement(
                            Icon_2,
                            {
                                LayoutOrder = 2,
                                name = Icon.ChevronLargeDown,
                                size = variantProps.accessory.iconSize,
                                style = variantProps.accessory.style,
                                testId = ("%*--chevron"):format(testId),
                            }
                        ),
                }
            ),
        }
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 148
        -- upvalues: withDefaults (val), u76 (val), useTokens (val), useBreadcrumbVariants (val), React (val)
        -- upvalues: IconButton (val), Icon (val), ButtonVariant (val), BreadcrumbItem (val), View (val), Text (val)
        -- upvalues: Menu (val), withCommonProps (val)
        local createElement_4, index, index_2, item, testId_4, v1, v2, v3, v4
        local u243 = withDefaults(a1, u76)
        local v5 = useBreadcrumbVariants(useTokens(), u243.size)
        local u278 = #u243.items
        local u284 = u278 > 4
        local v6 = React.useRef(nil)
        local v7, u25 = React.useState(false)
        local v8 = {u284}

        React.useEffect(
            function() -- Line: 158; upvalues: u284 (val), u25 (val)
                if not u284 then
                    u25(false)
                end
            end,
            v8
        )

        local v9 = React.useCallback(
            function() -- Line: 164; upvalues: u25 (val)
                u25(function(a1) -- Line: 165
                    return not a1
                end)
            end,
            {}
        )
        local v10 = React.useCallback(
            function() -- Line: 169; upvalues: u25 (val)
                u25(false)
            end,
            {}
        )
        local useCallback_3 = React.useCallback
        local v11 = {u243.items}
        v8 = useCallback_3(
            function(a1) -- Line: 173; upvalues: u25 (val), u243 (val)
                u25(false)

                local v1 = u243.items[a1]

                if v1 and v1.onActivated then
                    v1.onActivated()
                end
            end,
            v11
        )
        local useMemo = React.useMemo
        local v12 = {u243.items, u278, u284}
        local v13 = useMemo(
            function() -- Line: 181; upvalues: u284 (val), u243 (val), u278 (val)
                if not u284 then
                    local v1 = {}

                    for i, j in u243.items do
                        table.insert(
                            v1,
                            {item = j, index = i}
                        )
                    end

                    return v1
                end

                return {
                    {index = 1, item = u243.items[1]},
                    {overflow = true},
                    {item = u243.items[u278], index = u278},
                }
            end,
            v12
        )
        local useMemo_2 = React.useMemo
        local v14 = {u243.items, u278, u284}
        v11 = useMemo_2(
            function() -- Line: 196; upvalues: u284 (val), u278 (val), u243 (val)
                local v1 = {}

                if u284 then
                    local v2
                    local v3 = u278 - 1

                    for i = 2, v3 do
                        v2 = u243.items[i]
                        table.insert(
                            v1,
                            {
                                id = i,
                                text = v2.text,
                                isDisabled = v2.onActivated == nil,
                            }
                        )
                    end
                end

                return v1
            end,
            v14
        )
        v12 = {}
        local v15 = nil
        local v16 = nil

        for i, j in v13, v15, v16 do
            if not j.overflow then
                item = j.item
                index = j.index
                v2 = index == u278
                v3 = ("Item%*"):format(index)
                createElement_4 = React.createElement
                v4 = {
                    item = item,
                    isCurrent = v2,
                    hasDropdown = v2 and u243.onDropdownActivated ~= nil,
                    onDropdownActivated = if not v2 then nil else u243.onDropdownActivated,
                    size = u243.size,
                    variantProps = v5,
                    LayoutOrder = 2 * i - 1,
                }
                testId_4 = item.testId or ("%*--item-%*"):format(u243.testId, index)
                v4.testId = testId_4
                v12[v3] = (createElement_4(BreadcrumbItem, v4))
            else
                v12.Overflow = React.createElement(
                    IconButton,
                    {
                        icon = Icon.ThreeDotsHorizontal,
                        onActivated = v9,
                        ref = v6,
                        size = v5.overflow.size,
                        variant = ButtonVariant.Standard,
                        LayoutOrder = 2 * i - 1,
                        testId = ("%*--overflow"):format(u243.testId),
                    }
                )
            end

            if i ~= #v13 then
                v1 = ("Separator%*"):format(if not j.overflow then j.index else "overflow")
                v12[v1] = (React.createElement(
                    View,
                    {
                        tag = v5.separator.tag,
                        LayoutOrder = 2 * i,
                        testId = ("%*--separator-%*"):format(u243.testId, index_2),
                    },
                    {
                        Slash = React.createElement(
                            Text,
                            {
                                Text = "/",
                                LayoutOrder = 1,
                                tag = v5.separator.textTag,
                                testId = ("%*--separator-%*--text"):format(u243.testId, index_2),
                            }
                        ),
                    }
                ))
            end
        end

        if u284 then
            v12.OverflowMenu = React.createElement(
                Menu,
                {
                    isOpen = v7,
                    items = v11,
                    size = u243.size,
                    anchorRef = v6,
                    onActivated = v8,
                    onPressedOutside = v10,
                    LayoutOrder = #v13 * 2,
                    testId = ("%*--overflow-menu"):format(u243.testId),
                }
            )
        end

        return React.createElement(
            View,
            withCommonProps(
                u243,
                {tag = v5.container.tag, ref = a2}
            ),
            v12
        )
    end)
)
-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.List.Item.ListItem
-- Decompile time: 15.24 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Components = Foundation.Components
local Checkbox = require(Components.Checkbox)
local Divider = require(Components.Divider)
local Icon = require(Components.Icon)
local InputSize = require(Foundation.Enums.InputSize)
local LineClamp = require(Foundation.Enums.LineClamp)
local ListItemInputType = require(Foundation.Enums.ListItemInputType)
local RadioGroup = require(Components.RadioGroup)
local Text = require(Components.Text)
local Toggle = require(Components.Toggle)

require(Foundation.Components.Types)

local View = require(Components.View)
local devAssert = require(Foundation.Utility.devAssert)
local escapeRichText = require(Foundation.Utility.escapeRichText)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local useListItemVariants = require(script.Parent.useListItemVariants)
local ListAccessory = require(script.Parent.ListAccessory)
local useListAccessoryVariants = require(script.Parent.useListAccessoryVariants)
local useList = require(script.Parent.Parent.useList)
local u88 = {
    [InputSize.XSmall] = "gap-xxsmall",
    [InputSize.Small] = "gap-xxsmall",
    [InputSize.Medium] = "gap-xsmall",
    [InputSize.Large] = "gap-xsmall",
}
local u97 = {}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 109
        -- upvalues: withDefaults (val), u97 (val), devAssert (val), useList (val), InputSize (val), useTokens (val)
        -- upvalues: LineClamp (val), useListItemVariants (val), useListAccessoryVariants (val), u88 (val), React (val)
        -- upvalues: ListItemInputType (val), View (val), ListAccessory (val), Text (val), escapeRichText (val)
        -- upvalues: Icon (val), BuilderIcons (val), RadioGroup (val), Checkbox (val), Toggle (val), Divider (val)
        local Small, v1, v2
        local u5 = withDefaults(a1, u97)
        local v3 = u5.onActivated ~= nil
        local v4 = false

        if typeof(u5.input) == "table" then
            v4 = u5.input.onActivated ~= nil
        end

        devAssert(not (v3 and v4), "ListItem: set `onActivated` on the item or on `input`, not both.")

        local v5 = useList()
        local size = v5.size or InputSize.Medium
        local v6 = useTokens()
        local v7 = false

        if u5.lineClamp ~= nil then
            v7 = u5.lineClamp.description == LineClamp.OneLine
        end

        local v8 = useListItemVariants(v6, size, v7)
        local v9 = useListAccessoryVariants(v6, size, "Icon")
        local v10 = u88[size]
        local u67 = false

        if typeof(u5.onActivated) == "table" then
            u67 = u5.onActivated.onActivated ~= nil
        end

        local useMemo = React.useMemo
        local v11 = {u5.onActivated, u67}
        local u76 = useMemo(
            function() -- Line: 130; upvalues: u67 (val), u5 (val)
                if u67 then
                    return u5.onActivated.onActivated
                end

                if u5.onActivated ~= nil then
                    return u5.onActivated
                end

                return nil
            end,
            v11
        )
        local useMemo_2 = React.useMemo
        local v12 = {u5.onActivated, u5.input, u67}
        local u84 = useMemo_2(
            function() -- Line: 144; upvalues: u5 (val), u67 (val), ListItemInputType (upval)
                if u5.input ~= nil then
                    if typeof(u5.input) ~= "table" then
                        return {type = u5.input}
                    end

                    local input_2 = u5.input

                    return {
                        type = input_2.type,
                        isChecked = input_2.isChecked,
                        onActivated = input_2.onActivated,
                    }
                end

                if not u67 then
                    if u5.onActivated ~= nil then
                        return {type = ListItemInputType.Chevron}
                    end

                    return nil
                end

                local onActivated = u5.onActivated
                local v1 = {}
                local inputType = onActivated.inputType or ListItemInputType.Chevron
                v1.type = inputType
                v1.isChecked = onActivated.isChecked

                return v1
            end,
            v12
        )
        local useMemo_3 = React.useMemo
        local v13 = {u5.title}
        local u90 = useMemo_3(
            function() -- Line: 160; upvalues: u5 (val)
                if typeof(u5.title) == "string" then
                    return u5.title
                end

                if typeof(u5.title) == "table" then
                    return u5.title.title
                end

                return nil
            end,
            v13
        )
        local useMemo_4 = React.useMemo
        local v14 = {u5.title}
        v12 = useMemo_4(
            function() -- Line: 169; upvalues: u5 (val)
                if typeof(u5.title) ~= "table" then
                    return nil
                end

                if u5.title.title ~= nil then
                    return u5.title.metadata
                end

                return nil
            end,
            v14
        )
        local v15 = {u90}
        v13 = React.useMemo(
            function() -- Line: 177; upvalues: u90 (val)
                return u90 and string.gsub(u90, "%s+", "-") or ""
            end,
            v15
        )
        local testId = if not u5.testId then
            ("%*--item-%*"):format(v5.testId, v13)
        else
            u5.testId
        u5.testId = testId
        v14 = false

        if u84 ~= nil then
            v14 = u84.type ~= ListItemInputType.None
        end

        local type = if not u84 then nil else u84.type
        local isChecked = if not u84 then nil else u84.isChecked
        local v16 = {u84, u76}
        local u140 = React.useCallback(
            function(a1) -- Line: 188; upvalues: u84 (val), u76 (val); types: a1: boolean
                if u84 and u84.onActivated then
                    u84.onActivated(a1)
                    return
                end

                if u76 then
                    u76()
                end
            end,
            v16
        )
        local v17 = {u140}
        local v18 = React.useCallback(
            function(a1) -- Line: 196; upvalues: u140 (val); types: a1: string
                u140(a1 == "radio")
            end,
            v17
        )
        local createElement = React.createElement
        local v19 = {tag = "col size-full-0 auto-y", LayoutOrder = u5.LayoutOrder, ref = a2}
        local v20 = {}
        local createElement_2 = React.createElement
        local v21 = {tag = "size-full-0 auto-y padding-y-xsmall", LayoutOrder = 1}

        if not v5.isContained then
            Small = {
                left = UDim.new(0, if not v5.hasMargin then -v6.Padding.Small else v6.Padding.Small),
            }
            Small.right = UDim.new(0, if not v5.hasMargin then -v6.Padding.Small else v6.Padding.Small)
        else
            Small = v6.Padding.Small
        end

        v21.padding = Small
        local v22 = {}
        local createElement_3 = React.createElement
        local v23 = {onActivated = u76, onSecondaryActivated = u5.onSecondaryActivated}
        v23.tag = {
            ["size-full-0 auto-y radius-medium"] = true,
            ["margin-x-small"] = v5.hasMargin,
            ["padding-x-small"] = not v5.hasMargin,
        }
        local v24 = {}
        local createElement_4 = React.createElement
        local v25 = {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small radius-medium",
            testId = u5.testId,
        }
        local v26 = {
            LeadingContainer = if not u5.leading then
                nil
            else
                React.createElement(
                    ListAccessory,
                    {
                        LayoutOrder = 0,
                        config = u5.leading,
                        size = size,
                        testId = ("%*--leading-accessory"):format(u5.testId),
                    }
                ),
        }
        local createElement_6 = React.createElement
        local v27 = {}
        local createElement_7 = React.createElement
        local v28 = {}

        if not u90 then
            v2 = nil
        else
            v2 = React.createElement(
                View,
                {LayoutOrder = 0, tag = {["col auto-xy"] = true, ["gap-xsmall"] = false}},
                {
                    Title = if not u90 then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                RichText = true,
                                LayoutOrder = 0,
                                Text = escapeRichText(u90),
                                tag = v8.title.tag,
                            }
                        ),
                    Metadata = if not v12 then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                RichText = true,
                                LayoutOrder = 1,
                                Text = v12,
                                tag = v8.metadata.tag,
                            }
                        ),
                }
            )
        end

        v28.TitleContainer = v2
        local description = u5.description
            and React.createElement(
                Text,
                {
                    RichText = true,
                    LayoutOrder = 1,
                    Text = u5.description,
                    testId = ("%*--description"):format(u5.testId),
                    tag = v8.description.tag,
                }
            )
        v28.Description = description
        v27.TextContainer = createElement_7(
            View,
            {LayoutOrder = 1, tag = {["col fill auto-y padding-y-xsmall"] = true, [v10] = true}},
            v28
        )
        v27.TrailingContainer = if not u5.trailing then
            nil
        else
            React.createElement(
                View,
                {tag = "align-x-center align-y-center auto-xy", LayoutOrder = 2},
                u5.trailing
            )

        if not v14 then
            v1 = nil
        else
            local createElement_12 = React.createElement
            v28 = {}
            v2 = if type == nil or type == ListItemInputType.Chevron then
                React.createElement(
                    Icon,
                    {
                        name = BuilderIcons.Icon.ChevronLargeRight,
                        size = v8.icon.size,
                        testId = ("%*--activated-icon"):format(u5.testId),
                    }
                )
            else
                if type ~= ListItemInputType.Radio then
                    React.createElement(
                        if type ~= ListItemInputType.Checkbox then Toggle else Checkbox,
                        {
                            label = "",
                            Selectable = false,
                            onActivated = u140,
                            isChecked = isChecked,
                            size = size,
                        }
                    )
                else
                    React.createElement(
                        RadioGroup.Root,
                        {
                            Selectable = false,
                            value = if not isChecked then "" else "radio",
                            onValueChanged = v18,
                        },
                        React.createElement(
                            RadioGroup.Item,
                            {value = "radio", label = "", size = size}
                        )
                    )
            v28.ActivatedIcon = v2
            v1 = createElement_12(
                View,
                {tag = "align-x-center align-y-center auto-xy", LayoutOrder = 3},
                v28
            )
        end

        v27.ActivatedIconContainer = v1
        v26.Content = createElement_6(
            View,
            {
                tag = "row flex-between align-x-center align-y-center fill gap-medium auto-y",
                LayoutOrder = 1,
            },
            v27
        )
        v24.ListItem = createElement_4(View, v25, v26)
        v22.ListItemContainer = createElement_3(View, v23, v24)
        v20.HoverWrapper = createElement_2(View, v21, v22)
        v20.Divider = if not v5.hasDivider or u5.LayoutOrder == v5.lastLayoutOrder then
            nil
        else
            if not v5.isInset then
                React.createElement(
                    Divider,
                    {LayoutOrder = 2}
                )
            else
                React.createElement(
                    View,
                    {tag = "row size-full-0 auto-y", LayoutOrder = 2},
                    {
                        LeadingSpacer = React.createElement(
                            View,
                            {
                                LayoutOrder = 0,
                                Size = UDim2.fromOffset((if not v5.hasMargin then 0 else v6.Padding.Small + v6.Margin.Small) + (if not u5.leading then 0 else v9.container.Size.X.Offset + v6.Gap.Medium), 0),
                            }
                        ),
                        DividerLine = React.createElement(
                            View,
                            {tag = "fill auto-y", LayoutOrder = 1},
                            React.createElement(Divider)
                        ),
                    }
                )

        return createElement(View, v19, v20)
    end)
)
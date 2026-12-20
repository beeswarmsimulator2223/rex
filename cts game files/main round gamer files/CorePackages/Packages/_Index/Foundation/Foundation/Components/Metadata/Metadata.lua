-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Metadata.Metadata
-- Decompile time: 6.38 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)
local MetadataSize = require(Foundation.Enums.MetadataSize)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getMultiLineTextHeight = require(Foundation.Utility.getMultiLineTextHeight)
local useTextSizeOffset = require(Foundation.Providers.Style.useTextSizeOffset)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local MetadataAccessory = require(script.Parent.MetadataAccessory)
local MetadataItems = require(script.Parent.MetadataItems)
local useMetadataVariants = require(script.Parent.useMetadataVariants)
local u66 = {
    maxLines = 1,
    hasSeparator = true,
    testId = "--foundation-metadata",
    size = MetadataSize.Medium,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 62
        -- upvalues: withDefaults (val), u66 (val), useTokens (val), useTextSizeOffset (val), useMetadataVariants (val)
        -- upvalues: getMultiLineTextHeight (val), Flags (val), React (val), MetadataItems (val), Text (val)
        -- upvalues: MetadataAccessory (val), View (val), withCommonProps (val)
        local v1
        local v2 = withDefaults(a1, u66)
        local v3 = useTokens()
        local v4 = useTextSizeOffset()
        local v5 = useMetadataVariants(v3, v2.size, not v2.hasSeparator)
        local fontStyle = v5.text.fontStyle
        local v6 = true

        if type(v2.text) ~= "string" then
            v6 = v2.text.text ~= nil
        end

        local text_2 = if not v6 then v2.text else {v2.text}
        local v7 = {}
        local v8 = nil
        local v9 = nil

        for i, j in text_2, v8, v9 do
            table.insert(
                v7,
                if type(j) ~= "string" then j else {text = j}
            )
        end

        local v10 = #v7
        v8 = math.clamp(v2.truncateIndex or v10, 1, (math.max(v10, 1)))
        v9 = if not v6 then 1 else math.max(v2.maxLines, 1)
        local v11 = getMultiLineTextHeight((fontStyle.FontSize or 0) + v4, v9, fontStyle.LineHeight or 1)
        local v12 = {}

        if not Flags.FoundationMetadataTruncateFallback then
            local createElement_6, createElement_7, tag, tag_2, v13, v14, v15, v16, v17, v18
            local v19 = nil
            local v20 = nil

            for k, n in v7, v19, v20 do
                if k > 1 and v2.hasSeparator then
                    v13 = ("Separator%*"):format(k - 1)
                    v12[v13] = (React.createElement(
                        Text,
                        {
                            Text = "·",
                            fontStyle = v5.text.fontStyleOverride,
                            tag = v5.text.tag,
                            LayoutOrder = k * 2 - 1,
                            testId = ("%*--separator-%*"):format(v2.testId, k - 1),
                        }
                    ))
                end

                v13 = if not n.leading then
                    nil
                else
                    React.createElement(
                        MetadataAccessory,
                        {
                            LayoutOrder = 1,
                            config = n.leading,
                            variant = v5.accessory,
                            testId = ("%*--item-%*--leading"):format(v2.testId, k),
                        }
                    )
                v14 = if k ~= v10 or not v2.trailing then
                    nil
                else
                    React.createElement(
                        MetadataAccessory,
                        {
                            LayoutOrder = 4,
                            config = v2.trailing,
                            variant = v5.accessory,
                            testId = ("%*--trailing"):format(v2.testId),
                        }
                    )
                v15 = ("Item%*"):format(k)
                createElement_6 = React.createElement
                v16 = {}
                tag = if k ~= v8 then v5.item.tag else v5.truncatedItem.tag
                v16.tag = tag
                v16.LayoutOrder = k * 2
                v16.testId = ("%*--item-%*"):format(v2.testId, k)
                v17 = {Leading = v13}
                createElement_7 = React.createElement
                v18 = {
                    LayoutOrder = 3,
                    Text = n.text,
                    fontStyle = v5.text.fontStyleOverride,
                    OpenTypeFeatures = v5.text.openTypeFeatures,
                }
                tag_2 = if not (v9 > 1) then
                    if k ~= v8 then v5.text.tag else v5.truncatedText.tag
                else
                    v5.wrappedText.tag
                v18.tag = tag_2
                v18.sizeConstraint = if not (v9 > 1) then nil else {MaxSize = Vector2.new((1 / 0), v11)}
                v18.testId = ("%*--text-%*"):format(v2.testId, k)
                v17.Text = createElement_7(Text, v18)
                v17.Trailing = v14
                v12[v15] = (createElement_6(View, v16, v17))
            end
        else
            v12.Items = React.createElement(
                MetadataItems,
                {
                    items = v7,
                    trailing = v2.trailing,
                    truncateIndex = v8,
                    maxLines = v9,
                    textHeight = v11,
                    hasSeparator = v2.hasSeparator,
                    size = v2.size,
                    variantProps = v5,
                    testId = v2.testId,
                }
            )
        end

        return React.createElement(
            View,
            withCommonProps(
                v2,
                {tag = v5.container.tag, ref = v1}
            ),
            v12
        )
    end)
)
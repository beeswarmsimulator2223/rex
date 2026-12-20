-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Metadata.MetadataItem
-- Decompile time: 3.40 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local AccessoryType = require(Foundation.Enums.AccessoryType)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local MetadataAccessory = require(script.Parent.MetadataAccessory)

require(script.Parent.useMetadataVariants)

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: React (val), AccessoryType (val), View (val), MetadataAccessory (val), Text (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.variantProps.accessory, a1.variantProps.item.gap}
    local v2 = useCallback(
        function(a1_2) -- Line: 34; upvalues: AccessoryType (upval), a1 (val)
            if a1_2 == nil then
                return 0
            end

            local avatarWidth = if type(a1_2) == "string" then
                a1.variantProps.accessory.width
            else
                if a1_2.type ~= AccessoryType.Avatar then
                    a1.variantProps.accessory.width
                else
                    a1.variantProps.accessory.avatarWidth

            return avatarWidth + a1.variantProps.item.gap
        end,
        v1
    )
    local v3 = if not a1.minTextWidth then
        nil
    else
        a1.minTextWidth + v2(a1.leading) + v2(a1.trailing)
    local createElement = React.createElement
    local v4 = {
        tag = a1.variantProps.item.tag,
        flexItem = if not a1.shrinkRatio then
            nil
        else
            {
                GrowRatio = 0,
                FlexMode = Enum.UIFlexMode.Custom,
                ShrinkRatio = a1.shrinkRatio,
            },
        sizeConstraint = if not v3 then nil else {MinSize = Vector2.new(v3, 0)},
        LayoutOrder = a1.LayoutOrder,
        testId = ("%*--item-%*"):format(a1.testId, a1.index),
    }
    local v5 = {
        Leading = if not a1.leading then
            nil
        else
            React.createElement(
                MetadataAccessory,
                {
                    LayoutOrder = 1,
                    config = a1.leading,
                    variant = a1.variantProps.accessory,
                    testId = ("%*--item-%*--leading"):format(a1.testId, a1.index),
                }
            ),
    }
    local createElement_3 = React.createElement
    local v6 = {
        LayoutOrder = 3,
        Text = a1.text,
        fontStyle = a1.variantProps.text.fontStyleOverride,
        OpenTypeFeatures = a1.variantProps.text.openTypeFeatures,
    }
    local tag = if not a1.isWrapped then
        if not a1.shrinkRatio then
            a1.variantProps.text.tag
        else
            a1.variantProps.truncatedText.tag
    else
        a1.variantProps.wrappedText.tag
    v6.tag = tag
    v6.sizeConstraint = if not a1.isWrapped then
        nil
    else
        {MaxSize = Vector2.new((1 / 0), a1.textHeight)}
    v6.onAbsoluteSizeChanged = a1.onTextSizeChanged
    v6.testId = ("%*--text-%*"):format(a1.testId, a1.index)
    v5.Text = createElement_3(Text, v6)
    v5.Trailing = if not a1.trailing then
        nil
    else
        React.createElement(
            MetadataAccessory,
            {
                LayoutOrder = 4,
                config = a1.trailing,
                variant = a1.variantProps.accessory,
                testId = ("%*--trailing"):format(a1.testId),
            }
        )

    return createElement(View, v4, v5)
end)
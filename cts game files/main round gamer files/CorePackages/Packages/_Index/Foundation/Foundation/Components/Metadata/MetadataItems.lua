-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Metadata.MetadataItems
-- Decompile time: 6.51 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.MetadataSize)

local Text = require(Foundation.Components.Text)
require(Foundation.Components.Types)

local useTextSizeOffset = require(Foundation.Providers.Style.useTextSizeOffset)
local MetadataItem = require(script.Parent.MetadataItem)

require(script.Parent.useMetadataVariants)

local useTruncationFallback = require(script.Parent.useTruncationFallback)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), useTextSizeOffset (val), useTruncationFallback (val), Text (val), MetadataItem (val)
    -- types: a1: table
    local createElement_2, v1, v2, v3, v4, v5
    local u213 = #a1.items
    local useMemo = React.useMemo
    local v6 = {u213, a1.truncateIndex}
    local v7 = useMemo(
        function() -- Line: 35; upvalues: a1 (val), u213 (val)
            local v1 = {[a1.truncateIndex] = 0}
            local v2 = 1

            for i = 1, u213 do
                if i ~= a1.truncateIndex then
                    v1[i] = v2
                    v2 = v2 + 1
                end
            end

            return v1
        end,
        v6
    )
    local u11 = useTextSizeOffset()
    local useMemo_2 = React.useMemo
    local v8 = {
        a1.items,
        a1.truncateIndex,
        a1.size,
        a1.hasSeparator,
        a1.trailing,
        u11,
    }
    local u225 = useTruncationFallback(
        useMemo_2(
            function() -- Line: 48; upvalues: a1 (val), u11 (val)
                local leading
                local v1 = {}
                local v2 = nil
                local v3 = nil

                for i, j in a1.items, v2, v3 do
                    leading = j.leading
                    table.insert(v1, (("%*:%*"):format(if leading ~= nil then if type(leading) ~= "string" then leading.type else "icon" else "", j.text)))
                end

                return table.concat(
                    {
                        tostring(a1.truncateIndex),
                        a1.size,
                        tostring(a1.hasSeparator),
                        tostring(a1.trailing ~= nil),
                        tostring(u11),
                        (table.concat(v1, "\000")),
                    },
                    "|"
                )
            end,
            v8
        ),
        u213,
        a1.variantProps.text.fontStyle
    )
    local useMemo_3 = React.useMemo
    local v9 = {u213, u225.onSizeChanged}
    v8 = useMemo_3(
        function() -- Line: 70; upvalues: u213 (val), u225 (val)
            local v1 = {}
            local v2 = u213 - 1

            for i = 0, v2 do
                v1[i] = function(a1) -- Line: 73; upvalues: u225 (upval), i (val); types: a1: userdata
                    u225.onSizeChanged(i, a1)
                end
            end

            return v1
        end,
        v9
    )
    local v10 = {}
    local v11 = nil
    local v12 = nil

    for i, j in a1.items, v11, v12 do
        v1 = v7[i]
        v2 = u225.getShrinkRatio(v1)

        if i > 1 and a1.hasSeparator then
            v3 = ("Separator%*"):format(i - 1)
            v10[v3] = (React.createElement(
                Text,
                {
                    Text = "·",
                    fontStyle = a1.variantProps.text.fontStyleOverride,
                    tag = a1.variantProps.text.tag,
                    LayoutOrder = i * 2 - 1,
                    testId = ("%*--separator-%*"):format(a1.testId, i - 1),
                }
            ))
        end

        v3 = false

        if u213 > 1 then
            v3 = v2 ~= nil
        end

        v4 = ("Item%*"):format(i)
        createElement_2 = React.createElement
        v5 = {index = i, text = j.text, leading = j.leading}
        v5.trailing = if i ~= u213 then nil else a1.trailing
        v5.variantProps = a1.variantProps
        v5.isWrapped = 1 < a1.maxLines
        v5.textHeight = a1.textHeight
        v5.shrinkRatio = v2
        v5.minTextWidth = if not v3 then
            nil
        else
            if not u225.isPinned(v1) then nil else u225.minWidth
        v5.onTextSizeChanged = if not v3 then
            nil
        else
            if not u225.isDeciding(v1) then nil else v8[v1]
        v5.LayoutOrder = i * 2
        v5.testId = a1.testId
        v10[v4] = (createElement_2(MetadataItem, v5))
    end

    return React.createElement(React.Fragment, nil, v10)
end
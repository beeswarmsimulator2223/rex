-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.FullBleed.SheetFullBleed
-- Decompile time: 6.22 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local Flags = require(Foundation.Utility.Flags)
local devAssert = require(Foundation.Utility.devAssert)
local withDefaults = require(Foundation.Utility.withDefaults)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContext = require(Sheet.SheetContext)
local u44 = {sticky = false}
u44.height = UDim.new(1, 0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 44
        -- upvalues: withDefaults (val), u44 (val), React (val), SheetContext (val), Flags (val), devAssert (val)
        -- upvalues: Image (val), View (val), Constants (val)
        -- types: a1: table
        local u5 = withDefaults(a1, u44)
        local v1 = React.useContext(SheetContext)
        local setFullBleedHeight = v1.setFullBleedHeight
        local fullBleedHeight = v1.fullBleedHeight
        local innerScrollY = v1.innerScrollY
        local hasHeader = v1.hasHeader
        local hasRadius = v1.hasRadius
        local testId = v1.testId

        assert(setFullBleedHeight and hasHeader and testId, "SheetFullBleed must be used within a Sheet")

        local useEffect = React.useEffect
        local v2 = {u5.sticky, hasHeader}

        useEffect(
            function() -- Line: 56; upvalues: Flags (upval), devAssert (upval), u5 (val), hasHeader (val)
                if Flags.FoundationDevOnlyPropAsserts then
                    devAssert(not (u5.sticky and hasHeader:getValue()), "Sheet.FullBleed with sticky=true is unsupported when used with Sheet.Header")
                    return
                end

                assert(not (u5.sticky and hasHeader:getValue()), "Sheet.FullBleed with sticky=true is unsupported when used with Sheet.Header")
            end,
            v2
        )

        local v3 = React.useCallback(
            function(a1) -- Line: 71; upvalues: setFullBleedHeight (val); types: a1: userdata
                setFullBleedHeight(a1.AbsoluteSize.Y)
            end,
            {}
        )
        React.useEffect(
            function() -- Line: 76; upvalues: setFullBleedHeight (val)
                return function() -- Line: 77; upvalues: setFullBleedHeight (upval)
                    setFullBleedHeight(0)
                end
            end,
            {}
        )

        local v4 = UDim2.new(1, 0, u5.height.Scale, u5.height.Offset)
        v2 = nil

        if u5.sticky then
            v2 = v4
        elseif innerScrollY and fullBleedHeight then
            v2 = React.joinBindings({scrollY = innerScrollY, height = fullBleedHeight}):map(function(a1)
                -- Line: 93
                -- types: a1: table
                if a1.height == 0 then
                    return UDim2.fromScale(1, 1)
                end

                return UDim2.new(1, 0, 0, (math.max(0, a1.height - a1.scrollY)))
            end)
        end

        local v5 = {
            Image = React.createElement(
                Image,
                {
                    ZIndex = 0,
                    Image = u5.media,
                    imageStyle = u5.mediaStyle,
                    backgroundStyle = u5.backgroundStyle,
                    aspectRatio = u5.aspectRatio,
                    tag = if not hasRadius then nil else "radius-top-large",
                    onAbsoluteSizeChanged = if u5.sticky then nil else v3,
                    Size = v4,
                }
            ),
            Content = if not u5.children then
                nil
            else
                React.createElement(
                    View,
                    {ZIndex = 2, aspectRatio = u5.aspectRatio, Size = v4},
                    u5.children
                ),
        }
        local createElement_3 = React.createElement
        local v6 = {ClipsDescendants = true, ZIndex = 2, Size = v2}
        v6.aspectRatio = if not u5.sticky then nil else u5.aspectRatio
        v6.LayoutOrder = if not u5.sticky then nil else Constants.MIN_LAYOUT_ORDER
        v6.testId = ("%*--full-bleed"):format(testId)
        v6.ref = a2
        local v7 = createElement_3(
            View,
            v6,
            if u5.sticky or not u5.aspectRatio then
                v5
            else
                React.createElement(
                    View,
                    {Size = UDim2.new(1, 0, 0, 9999), aspectRatio = u5.aspectRatio},
                    v5
                )
        )

        if not u5.sticky then
            return React.createElement("Folder", nil, v7)
        end

        return v7
    end)
)
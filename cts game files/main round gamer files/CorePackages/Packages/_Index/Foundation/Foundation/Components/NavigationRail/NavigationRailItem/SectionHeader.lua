-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.SectionHeader
-- Decompile time: 8.43 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Divider = require(Foundation.Components.Divider)
local StableFadeHost = require(script.Parent.Parent.StableFadeHost)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useSectionHeaderLayout = require(script.Parent.useSectionHeaderLayout)

local function getSectionBreak(a1, a2, a3) -- Line: 29; types: a1: boolean, a2: string?, a3: boolean
    if a3 and a2 ~= nil then
        return true, nil
    end

    return a1, a2
end

local function SectionTitle(a1) -- Line: 46; upvalues: React (val), View (val), Text (val); types: a1: table
    local v1 = a1.animatedTitleRowSize ~= nil
    local createElement = React.createElement
    local v2 = {LayoutOrder = 2}
    local animatedTitleRowSize = if not v1 then
        if not a1.isHeld then
            UDim2.fromScale(1, 0)
        else
            if a1.heldWidth == nil then
                UDim2.fromScale(1, 0)
            else
                UDim2.fromOffset(a1.heldWidth, 0)
    else
        a1.animatedTitleRowSize
    v2.Size = animatedTitleRowSize
    v2.sizeConstraint = if a1.titleMinHeight == nil or v1 then
        nil
    else
        {MinSize = Vector2.new(0, a1.titleMinHeight)}
    v2.tag = if not v1 then
        "row align-y-center auto-y padding-left-medium padding-right-small"
    else
        "row align-y-center padding-left-medium padding-right-small clip"
    v2.testId = ("%*--section-title-row"):format(a1.testId)

    return createElement(
        View,
        v2,
        {
            Text = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
                    testId = ("%*--section-title"):format(a1.testId),
                    Text = a1.sectionTitle,
                    textStyle = if a1.textTransparency == nil then
                        nil
                    else
                        a1.textTransparency:map(function(a1) -- Line: 69; types: a1: number
                            return {Transparency = a1}
                        end),
                }
            ),
        }
    )
end

local function PaddedDivider(a1)
    -- Line: 87
    -- upvalues: React (val), StableFadeHost (val), View (val)
    -- types: a1: table
    local v1 = a1.paddingTag or "size-full-0 auto-y padding-y-small"
    local v2 = if a1.transparency == nil then
        React.createElement(
            View,
            {
                LayoutOrder = if a1.dividerRevealSize ~= nil then nil else 1,
                tag = v1,
                testId = ("%*--divider-padding"):format(a1.testId),
            },
            {Line = a1.divider}
        )
    else
        React.createElement(
            StableFadeHost,
            {
                contentSize = Enum.AutomaticSize.Y,
                isFading = a1.isFading,
                LayoutOrder = if a1.dividerRevealSize ~= nil then nil else 1,
                tag = v1,
                testId = ("%*--divider-padding"):format(a1.testId),
                transparency = a1.transparency,
            },
            a1.divider
        )

    if a1.dividerRevealSize == nil then
        return v2
    end

    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "clip",
            Size = a1.dividerRevealSize,
            testId = ("%*--divider-clip"):format(a1.testId),
        },
        {Padded = v2}
    )
end

local function SectionDivider(a1)
    -- Line: 131
    -- upvalues: React (val), PaddedDivider (val), View (val)
    -- types: a1: table
    if not a1.isListBreak then
        return React.createElement(
            PaddedDivider,
            {
                divider = a1.divider,
                dividerRevealSize = if not a1.isReplacementDivider then nil else a1.dividerRevealSize,
                isFading = a1.isResizing == true,
                testId = a1.testId,
                transparency = if not a1.isReplacementDivider then nil else a1.incomingTransparency,
            }
        )
    end

    if a1.isReplacementDivider and a1.incomingTransparency ~= nil then
        return React.createElement(
            PaddedDivider,
            {
                paddingTag = "size-full-0 auto-y",
                divider = a1.divider,
                dividerRevealSize = a1.dividerRevealSize,
                isFading = a1.isResizing == true,
                testId = a1.testId,
                transparency = a1.incomingTransparency,
            }
        )
    end

    if a1.sectionTitle ~= nil and a1.breakLinePadding ~= nil then
        return React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y",
                padding = a1.breakLinePadding,
                testId = ("%*--divider-padding"):format(a1.testId),
            },
            {Line = a1.divider}
        )
    end

    return a1.divider
end

return function(a1)
    -- Line: 165
    -- upvalues: useSectionHeaderLayout (val), React (val), Divider (val), SectionDivider (val), SectionTitle (val)
    -- upvalues: View (val)
    -- types: a1: table
    local v1, v2
    local isHeld = a1.isHeld
    local heldWidth = a1.heldWidth
    local v3 = a1.isListBreak == true
    local v4 = useSectionHeaderLayout(a1.collapseProgress, a1.railWidth, isHeld, heldWidth, not v3, v3)
    local sectionPadding = if not v3 then nil else v4.sectionPadding
    local hasDivider = a1.hasDivider
    local sectionTitle = a1.sectionTitle

    if not a1.isCompact or sectionTitle == nil then
        v1 = hasDivider
        v2 = sectionTitle
    else
        v1 = true
        v2 = nil
    end

    local v5 = false

    if a1.sectionTitle ~= nil then
        v5 = not a1.hasDivider
    end

    local v6 = v1

    if not v6 then
        v6 = v5

        if v6 then
            v6 = true

            if a1.isTargetCollapsed ~= true then
                v6 = a1.isResizing == true
            end
        end
    end

    if not v6 and v2 == nil then
        return nil
    end

    local v7 = {breakLinePadding = sectionPadding}
    local createElement = React.createElement
    local v8 = {LayoutOrder = 1}
    local v9 = if not a1.hasDivider then
        ("%*--section-divider"):format(a1.testId)
    else
        ("%*--divider"):format(a1.testId)
    v8.testId = v9
    v7.divider = createElement(Divider, v8)
    v7.dividerRevealSize = v4.dividerRevealSize
    v7.incomingTransparency = v4.incomingTransparency
    v7.isListBreak = v3
    v7.isReplacementDivider = v5
    v7.isResizing = a1.isResizing
    v7.sectionTitle = a1.sectionTitle
    v7.testId = a1.testId
    local v10 = if a1.sectionTitle == nil then nil else ("%*--section"):format(a1.testId)
    local v11 = {Divider = if not v6 then nil else React.createElement(SectionDivider, v7)}
    v11.Title = if v2 == nil then
        nil
    else
        React.createElement(
            SectionTitle,
            {
                animatedTitleRowSize = v4.titleSize,
                heldWidth = heldWidth,
                isHeld = isHeld,
                sectionTitle = v2,
                testId = a1.testId,
                textTransparency = a1.collapseProgress,
                titleMinHeight = v4.titleMinHeight,
            }
        )
    local createElement_3 = React.createElement
    local v12 = {
        tag = {
            ["col size-full-0 auto-y clip"] = true,
            ["padding-bottom-small"] = not v3 and a1.sectionTitle == nil,
        },
    }
    v12.padding = if v3 then nil else if a1.sectionTitle == nil then nil else v4.sectionPadding
    v12.LayoutOrder = a1.LayoutOrder
    v12.testId = v10

    return createElement_3(View, v12, v11)
end
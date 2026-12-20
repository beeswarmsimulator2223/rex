-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Nav.NavControls
-- Decompile time: 3.93 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local View = require(Foundation.Components.View)

require(Foundation.Enums.PaginationSize)

local PaginationDirection = require(Foundation.Enums.PaginationDirection)
local NavButton = require(script.Parent.NavButton)
local paginationSlotsUtils = require(script.Parent.Parent.paginationSlotsUtils)

require(script.Parent.Parent.usePaginationSelectionChain)

local u44 = {
    start = {PaginationDirection.First, PaginationDirection.Backward},
    ["end"] = {PaginationDirection.Forward, PaginationDirection.Last},
}
local u45 = {start = "left-nav", ["end"] = "right-nav"}

local function shouldShowNavButton(a1, a2) -- Line: 56; upvalues: PaginationDirection (val); types: a2: table
    if a1 ~= PaginationDirection.First and a1 ~= PaginationDirection.Last then
        return true
    end

    return a2.hasFirstLastButtons
end

local function getIsDisabled(a1, a2) -- Line: 64; upvalues: PaginationDirection (val); types: a2: table
    if a1 == PaginationDirection.First then
        return a2.isFirstDisabled
    end

    if a1 == PaginationDirection.Backward then
        return a2.isBackDisabled
    end

    if a1 == PaginationDirection.Forward then
        return a2.isForwardDisabled
    end

    return a2.isLastDisabled
end

return React.memo(function(a1)
    -- Line: 76
    -- upvalues: u44 (val), PaginationDirection (val), paginationSlotsUtils (val), React (val), NavButton (val)
    -- upvalues: View (val), u45 (val)
    -- types: a1: table
    local createElement, isFirstDisabled, v1, v2, v3, v4
    local v5 = u44[a1.side]
    local v6 = {}
    local v7 = 0
    local v8 = #v5

    for i = 1, v8 do
        v2 = v5[i]

        if if v2 == PaginationDirection.First then
            a1.hasFirstLastButtons
        else
            if v2 ~= PaginationDirection.Last then true else a1.hasFirstLastButtons then
            v7 = v7 + 1
            v3 = paginationSlotsUtils.NAV_SLOT_IDS[v2]
            v4 = a1.selection.getSlotBindings(v3)
            createElement = React.createElement
            v1 = {baseTestId = a1.testId, slotSize = a1.size, direction = v2}
            isFirstDisabled = if v2 ~= PaginationDirection.First then
                if v2 ~= PaginationDirection.Backward then
                    if v2 ~= PaginationDirection.Forward then
                        a1.isLastDisabled
                    else
                        a1.isForwardDisabled
                else
                    a1.isBackDisabled
            else
                a1.isFirstDisabled
            v1.isDisabled = isFirstDisabled
            v1.LayoutOrder = v7
            v1.onDirectionActivated = a1.onDirectionActivated
            v1.ref = a1.selection.getSlotRef(v3)
            v1.Selectable = v4.Selectable
            v1.NextSelectionLeft = v4.NextSelectionLeft
            v1.NextSelectionRight = v4.NextSelectionRight
            v1.NextSelectionUp = v4.NextSelectionUp
            v1.NextSelectionDown = v4.NextSelectionDown
            v6[v2] = (createElement(NavButton, v1))
        end
    end

    return React.createElement(
        View,
        {
            tag = "row gap-xsmall auto-xy",
            LayoutOrder = a1.LayoutOrder,
            testId = ("%*--%*"):format(a1.testId, u45[a1.side]),
        },
        v6
    )
end)
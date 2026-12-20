-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.usePaginationNav
-- Decompile time: 4.76 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local PaginationDirection = require(Foundation.Enums.PaginationDirection)
require(Foundation.Enums.PaginationSize)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local NavPaginationLayout = require(script.Parent.Nav.NavPaginationLayout)
local paginationSlotsUtils = require(script.Parent.paginationSlotsUtils)
local usePaginationSelectionChain = require(script.Parent.usePaginationSelectionChain)

local function useNavCallbacks(a1, a2)
    -- Line: 60
    -- upvalues: React (val), PaginationDirection (val)
    -- types: a2: table
    local useCallback = React.useCallback
    local v1 = {a1.count, a1.onActivated, a1.page}
    local v2 = {
        onDirectionActivated = useCallback(
            function(a1_2) -- Line: 64; upvalues: PaginationDirection (upval), a1 (val)
                if a1_2 == PaginationDirection.First then
                    a1.onActivated(1)
                    return
                end

                if a1_2 == PaginationDirection.Last then
                    if a1.count == nil then
                        return
                    end

                    a1.onActivated(a1.count)

                    return
                end

                if a1_2 == PaginationDirection.Backward then
                    a1.onActivated(a1.page - 1)
                    return
                end

                a1.onActivated(a1.page + 1)
            end,
            v1
        ),
    }
    local isFirstDisabled = a2.isFirstDisabled or a2.isBackDisabled
    v2.isFirstDisabled = isFirstDisabled

    return v2
end

local function mergeNavPaginationLayoutProps(a1, a2, a3) -- Line: 85; upvalues: withCommonProps (val)
    local v1 = withCommonProps(a1, a2)
    v1.ref = a3

    return v1
end

return function(a1, a2, a3)
    -- Line: 95
    -- upvalues: React (val), paginationSlotsUtils (val), usePaginationSelectionChain (val), useNavCallbacks (val)
    -- upvalues: NavPaginationLayout (val), withCommonProps (val)
    -- types: a2: table, a3: function?
    local disabledState = a2.disabledState
    local useMemo = React.useMemo
    local v1 = {
        a2.hasFirstLastButtons,
        a2.currentPage,
        a2.pageSlots,
        disabledState.isBackDisabled,
        disabledState.isFirstDisabled,
        disabledState.isForwardDisabled,
        disabledState.isLastDisabled,
    }
    local u22 = usePaginationSelectionChain(
        useMemo(
            function() -- Line: 103; upvalues: paginationSlotsUtils (upval), a2 (val), disabledState (val)
                return paginationSlotsUtils.getPaginationSelectableSlotOrder({
                    hasFirstLastButtons = a2.hasFirstLastButtons,
                    isFirstDisabled = disabledState.isFirstDisabled,
                    isBackDisabled = disabledState.isBackDisabled,
                    isForwardDisabled = disabledState.isForwardDisabled,
                    isLastDisabled = disabledState.isLastDisabled,
                    pageSlots = a2.pageSlots,
                    currentPage = a2.currentPage,
                })
            end,
            v1
        ),
        {NextSelectionUp = a1.NextSelectionUp, NextSelectionDown = a1.NextSelectionDown},
        a3
    )
    local u28 = useNavCallbacks(
        a1,
        {
            isBackDisabled = disabledState.isBackDisabled,
            isFirstDisabled = disabledState.isFirstDisabled,
        }
    )
    local useCallback = React.useCallback
    local v2 = {
        a2.hasFirstLastButtons,
        disabledState.isBackDisabled,
        disabledState.isForwardDisabled,
        disabledState.isLastDisabled,
        u28.isFirstDisabled,
        u28.onDirectionActivated,
        a1,
        u22,
    }

    return {
        selection = u22,
        createLayout = useCallback(
            function(a1_2, a2_2)
                -- Line: 136
                -- upvalues: React (upval), NavPaginationLayout (upval), a1 (val), disabledState (val), u28 (val)
                -- upvalues: u22 (val), a2 (val), withCommonProps (upval)
                local createElement = React.createElement
                local v1 = NavPaginationLayout
                local v2 = {
                    pageContent = a1_2,
                    size = a1.size,
                    isBackDisabled = disabledState.isBackDisabled,
                    isFirstDisabled = u28.isFirstDisabled,
                    isForwardDisabled = disabledState.isForwardDisabled,
                    isLastDisabled = disabledState.isLastDisabled,
                    onDirectionActivated = u28.onDirectionActivated,
                    selection = u22,
                    hasFirstLastButtons = a2.hasFirstLastButtons,
                    testId = a1.testId,
                }
                local v3 = withCommonProps(a1, v2)
                v3.ref = a2_2

                return createElement(v1, v3)
            end,
            v2
        ),
    }
end
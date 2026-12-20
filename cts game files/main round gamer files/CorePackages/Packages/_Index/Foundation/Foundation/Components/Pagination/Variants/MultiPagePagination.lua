-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Variants.MultiPagePagination
-- Decompile time: 9.32 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useChipVariants = require(Foundation.Components.Chip.useChipVariants)
local ChipSize = require(Foundation.Enums.ChipSize)
local ChipVariant = require(Foundation.Enums.ChipVariant)
local PaginationSize = require(Foundation.Enums.PaginationSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local Ellipsis = require(script.Parent.Parent.Nav.Ellipsis)
local PageNumberSlot = require(script.Parent.Parent.Nav.PageNumberSlot)
local paginationSlotsUtils = require(script.Parent.Parent.paginationSlotsUtils)
local paginationUtils = require(script.Parent.Parent.paginationUtils)
local usePaginationAnimatedHighlight = require(script.Parent.Parent.usePaginationAnimatedHighlight)
local usePaginationNav = require(script.Parent.Parent.usePaginationNav)
local u81 = {hasFirstLastButtons = false, testId = "--foundation-pagination", size = PaginationSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 50
        -- upvalues: withDefaults (val), u81 (val), useTokens (val), React (val), paginationSlotsUtils (val)
        -- upvalues: usePaginationNav (val), usePaginationAnimatedHighlight (val), PaginationSize (val), ChipSize (val)
        -- upvalues: useChipVariants (val), ChipVariant (val), Ellipsis (val), PageNumberSlot (val), View (val)
        -- upvalues: paginationUtils (val)
        local u29
        local u5 = withDefaults(a1, u81)
        local size = u5.size
        local v1 = useTokens()
        local v2 = u5.page <= 1
        local v3 = u5.count <= u5.page
        local useMemo = React.useMemo
        local v4 = {u5.page, u5.count}
        local u25 = useMemo(
            function() -- Line: 58; upvalues: paginationSlotsUtils (upval), u5 (val)
                return paginationSlotsUtils.getVisiblePageSlots(u5.page, u5.count)
            end,
            v4
        )
        u29, v4 = React.useState(nil)
        local u41 = usePaginationNav(
            u5,
            {
                hasFirstLastButtons = u5.hasFirstLastButtons,
                currentPage = u5.page,
                pageSlots = u25,
                disabledState = {
                    isBackDisabled = v2,
                    isFirstDisabled = v2,
                    isForwardDisabled = v3,
                    isLastDisabled = v3,
                },
            },
            v4
        )
        local v5 = {u29}

        React.useImperativeHandle(
            a2,
            function() -- Line: 76; upvalues: u29 (val)
                return u29
            end,
            v5
        )

        local u54 = React.useRef(nil)
        local useMemo_2 = React.useMemo
        v5 = {u25, u41.selection}
        local u61 = useMemo_2(
            function() -- Line: 82; upvalues: u25 (val), paginationSlotsUtils (upval), u41 (val)
                local v1
                local v2 = {}

                for i, j in u25 do
                    if j ~= "ellipsis" then
                        v1 = paginationSlotsUtils.getPageSlotId(j)
                        v2[v1] = u41.selection.getSlotBindings(v1).ref
                    end
                end

                return v2
            end,
            v5
        )
        local u65 = paginationSlotsUtils.getPageSlotId(u5.page)
        local u74 = usePaginationAnimatedHighlight(u65, u54, u61, size, u25)

        return u41.createLayout(
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy",
                    testId = ("%*--pages"):format(u5.testId),
                    ref = u54,
                },
                {
                    ActivePageHighlight = if paginationUtils.needsWidePageSlot(u5.page) then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                Active = false,
                                tag = "radius-circle clip",
                                ZIndex = 1,
                                backgroundStyle = (useChipVariants(v1, if size ~= PaginationSize.Small then ChipSize.Medium else ChipSize.Small, ChipVariant.Utility, true, false, false)).chip.backgroundStyle,
                                Size = React.joinBindings({u74.highlightWidth, u74.activeItemHeight}):map(function(a1)
                                    -- Line: 164
                                    return UDim2.fromOffset(a1[1], a1[2])
                                end),
                                Position = u74.highlightPosition:map(function(a1) -- Line: 167; types: a1: number
                                    return UDim2.fromOffset(a1, 0)
                                end),
                                Visible = u74.isVisible,
                                selection = {Selectable = false},
                                testId = ("%*--active-page-highlight"):format(u5.testId),
                            }
                        ),
                    PagesRow = React.createElement(
                        View,
                        {
                            tag = "row gap-xsmall auto-xy",
                            LayoutOrder = 1,
                            ZIndex = 2,
                            onAbsoluteSizeChanged = React.useCallback(
                                function() -- Line: 144; upvalues: u61 (val), u65 (val), u54 (val), u74 (val)
                                    local v1 = u61[u65]

                                    if v1 and v1.current and u54.current then
                                        u74.updateHighlight(v1, true)
                                    end
                                end,
                                {u65, u61, u74.updateHighlight}
                            ),
                        },
                        (React.useMemo(
                            function()
                                -- Line: 100
                                -- upvalues: u25 (val), React (upval), Ellipsis (upval), size (val), u5 (val)
                                -- upvalues: paginationSlotsUtils (upval), u41 (val), PageNumberSlot (upval)
                                local createElement_2, v1, v2, v3, v4
                                local v5 = {}
                                local v6 = nil
                                local v7 = nil

                                for i, j in u25, v6, v7 do
                                    if j ~= "ellipsis" then
                                        v2 = paginationSlotsUtils.getPageSlotId(j)
                                        v3 = u41.selection.getSlotBindings(v2)
                                        v4 = ("Page-%*"):format(j)
                                        createElement_2 = React.createElement
                                        v1 = {
                                            slotSize = size,
                                            isChecked = j == u5.page,
                                            LayoutOrder = i,
                                            onPageActivated = u5.onActivated,
                                            page = j,
                                            testId = ("%*--page-%*"):format(u5.testId, j),
                                            ref = u41.selection.getSlotRef(v2),
                                            Selectable = v3.Selectable,
                                            NextSelectionLeft = v3.NextSelectionLeft,
                                            NextSelectionRight = v3.NextSelectionRight,
                                            NextSelectionUp = v3.NextSelectionUp,
                                            NextSelectionDown = v3.NextSelectionDown,
                                        }
                                        v5[v4] = (createElement_2(PageNumberSlot, v1))
                                    else
                                        v2 = if i ~= 2 then "ellipsis-trailing" else "ellipsis-leading"
                                        v5[v2] = (React.createElement(
                                            Ellipsis,
                                            {
                                                slotSize = size,
                                                LayoutOrder = i,
                                                testId = ("%*--ellipsis-%*"):format(u5.testId, i),
                                            }
                                        ))
                                    end
                                end

                                return v5
                            end,
                            {
                                u25,
                                u5.page,
                                size,
                                u5.testId,
                                u5.onActivated,
                                u41.selection,
                            }
                        ))
                    ),
                }
            ),
            nil
        )
    end)
)
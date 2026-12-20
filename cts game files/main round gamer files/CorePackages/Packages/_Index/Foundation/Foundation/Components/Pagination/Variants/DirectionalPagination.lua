-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Variants.DirectionalPagination
-- Decompile time: 3.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Chip = require(Foundation.Components.Chip)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local ChipSize = require(Foundation.Enums.ChipSize)
local ChipVariant = require(Foundation.Enums.ChipVariant)
local PaginationSize = require(Foundation.Enums.PaginationSize)
local PaginationVariant = require(Foundation.Enums.PaginationVariant)
local withDefaults = require(Foundation.Utility.withDefaults)

require(script.Parent.MultiPagePagination)

local paginationUtils = require(script.Parent.Parent.paginationUtils)
local usePaginationNav = require(script.Parent.Parent.usePaginationNav)
local u58 = {testId = "--foundation-pagination", size = PaginationSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 44
        -- upvalues: withDefaults (val), u58 (val), PaginationVariant (val), React (val), usePaginationNav (val)
        -- upvalues: paginationUtils (val), Chip (val), PaginationSize (val), ChipSize (val), ChipVariant (val)
        -- upvalues: View (val), Text (val)
        local u5 = withDefaults(a1, u58)
        local size = u5.size
        local count = u5.count
        local v1 = false

        if count ~= nil then
            v1 = u5.hasFirstLastButtons == true
        end

        local u17 = u5.variant == PaginationVariant.SinglePage
        local v2 = if u5.hasPreviousPage == nil then
            u5.page <= 1
        else
            u5.hasPreviousPage ~= true
        local v3 = if count == nil then
            if u5.hasNextPage == nil then true else u5.hasNextPage ~= true
        else
            count <= u5.page
        local u44, v4 = React.useState(nil)
        local v5 = usePaginationNav(
            u5,
            {
                hasFirstLastButtons = v1,
                currentPage = u5.page,
                disabledState = {
                    isBackDisabled = v2,
                    isFirstDisabled = v2,
                    isForwardDisabled = v3,
                    isLastDisabled = v3,
                },
            },
            v4
        )
        local v6 = {u44}

        React.useImperativeHandle(
            a2,
            function() -- Line: 71; upvalues: u44 (val)
                return u44
            end,
            v6
        )

        return v5.createLayout(
            (React.useMemo(
                function()
                    -- Line: 75
                    -- upvalues: u17 (val), u5 (val), paginationUtils (upval), React (upval), Chip (upval), size (val)
                    -- upvalues: PaginationSize (upval), ChipSize (upval), ChipVariant (upval), View (upval)
                    -- upvalues: Text (upval)
                    if not u17 then
                        return nil
                    end

                    local v1 = tostring(u5.page)

                    if not paginationUtils.needsWidePageSlot(u5.page) then
                        return React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                tag = paginationUtils.getCircularSlotTag(size),
                                testId = ("%*--page-label"):format(u5.testId),
                            },
                            {
                                Text = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 1,
                                        Text = v1,
                                        tag = paginationUtils.getPageLabelTag(size),
                                    }
                                ),
                            }
                        )
                    end

                    local createElement = React.createElement
                    local v2 = Chip
                    local v3 = {
                        LayoutOrder = 2,
                        isChecked = false,
                        isDisabled = true,
                        onActivated = function() -- Line: 87
                        end,
                    }
                    local Small = if size ~= PaginationSize.Small then
                        ChipSize.Medium
                    else
                        ChipSize.Small
                    v3.size = Small
                    v3.testId = ("%*--page-label"):format(u5.testId)
                    v3.text = v1
                    v3.variant = ChipVariant.Utility

                    return createElement(v2, v3)
                end,
                {u17, u5.page, size, u5.testId}
            ))
        )
    end)
)
-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Nav.PageNumberSlot
-- Decompile time: 5.99 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useChipVariants = require(Foundation.Components.Chip.useChipVariants)
local ChipSize = require(Foundation.Enums.ChipSize)
local ChipVariant = require(Foundation.Enums.ChipVariant)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local PaginationSize = require(Foundation.Enums.PaginationSize)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local Parent_3 = script.Parent.Parent
local paginationUtils = require(Parent_3.paginationUtils)

local function PageNumberText(a1) -- Line: 43; upvalues: React (val), Text (val); types: a1: table
    return React.createElement(
        Text,
        {
            LayoutOrder = 1,
            Text = tostring(a1.page),
            textStyle = a1.textStyle,
            tag = a1.textTag,
            padding = a1.padding,
            testId = ("%*--text"):format(a1.testId),
        }
    )
end

local u63 = {isIconSize = true, colorNamespace = ColorNamespace.Color}
local u65 = {[PaginationSize.Small] = "size-0-600", [PaginationSize.Medium] = "size-0-800"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 67
        -- upvalues: useTokens (val), paginationUtils (val), PaginationSize (val), ChipSize (val), useChipVariants (val)
        -- upvalues: ChipVariant (val), u65 (val), React (val), View (val), withCommonProps (val)
        -- upvalues: PresentationContext (val), u63 (val), PageNumberText (val)
        local Small
        local v1 = useTokens()
        local v2 = not a1.isChecked
        local v3 = paginationUtils.needsWidePageSlot(a1.page)
        local v4 = useChipVariants(v1, if a1.slotSize ~= PaginationSize.Small then ChipSize.Medium else ChipSize.Small, ChipVariant.Utility, true, false, false)
        local v5 = useChipVariants(v1, Small, ChipVariant.Utility, false, false, false)
        local v6 = ("row align-x-center align-y-center auto-x radius-circle %*"):format(u65[a1.slotSize])
        local useCallback = React.useCallback
        local v7 = {a1.onPageActivated, a1.page}
        local v8 = useCallback(
            function() -- Line: 78; upvalues: a1 (val)
                a1.onPageActivated(a1.page)
            end,
            v7
        )
        local v9 = {
            Selectable = v2 and a1.Selectable ~= false,
            NextSelectionLeft = a1.NextSelectionLeft,
            NextSelectionRight = a1.NextSelectionRight,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
        }

        if v3 then
            if v2 then
                return React.createElement(
                    View,
                    withCommonProps(
                        {LayoutOrder = a1.LayoutOrder, testId = a1.testId},
                        {
                            backgroundStyle = v5.chip.backgroundStyle,
                            padding = v5.chip.padding,
                            cursor = paginationUtils.getSlotCursor(v1),
                            onActivated = v8,
                            ref = a2,
                            selection = v9,
                            tag = v6,
                        }
                    ),
                    {
                        Label = React.createElement(
                            PresentationContext.Provider,
                            {value = u63},
                            {
                                Text = React.createElement(
                                    PageNumberText,
                                    {
                                        page = a1.page,
                                        textStyle = v5.text.contentStyle,
                                        textTag = v5.text.tag,
                                        padding = v5.text.padding,
                                        testId = a1.testId,
                                    }
                                ),
                            }
                        ),
                    }
                )
            end

            return React.createElement(
                View,
                withCommonProps(
                    {LayoutOrder = a1.LayoutOrder, testId = a1.testId},
                    {
                        backgroundStyle = v4.chip.backgroundStyle,
                        padding = v4.chip.padding,
                        ref = a2,
                        selection = {Selectable = false},
                        tag = v6,
                    }
                ),
                {
                    Text = React.createElement(
                        PageNumberText,
                        {
                            page = a1.page,
                            textStyle = v4.text.contentStyle,
                            textTag = v4.text.tag,
                            padding = v4.text.padding,
                            testId = a1.testId,
                        }
                    ),
                }
            )
        end

        local createElement_6 = React.createElement
        local v10 = withCommonProps(
            {LayoutOrder = a1.LayoutOrder, testId = a1.testId},
            {
                backgroundStyle = {Transparency = 1, Color3 = v1.Color.Surface.Surface_0.Color3},
                cursor = if not v2 then nil else paginationUtils.getSlotCursor(v1),
                onActivated = if not v2 then nil else v8,
                ref = a2,
                selection = if not v2 then {Selectable = false} else v9,
                tag = paginationUtils.getCircularSlotTag(a1.slotSize),
            }
        )
        local v11 = {}
        local createElement_7 = React.createElement
        local v12 = {page = a1.page}
        local contentStyle = if not a1.isChecked then
            v1.Color.Content.Default
        else
            v4.text.contentStyle
        v12.textStyle = contentStyle
        v12.textTag = paginationUtils.getPageLabelTextTag(a1.slotSize)
        v12.testId = a1.testId
        v11.Text = createElement_7(PageNumberText, v12)

        return createElement_6(View, v10, v11)
    end)
)
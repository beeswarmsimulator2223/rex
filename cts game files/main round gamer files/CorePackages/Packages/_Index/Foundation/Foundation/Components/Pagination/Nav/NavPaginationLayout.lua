-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Nav.NavPaginationLayout
-- Decompile time: 2.16 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(Foundation.Enums.PaginationDirection)
require(Foundation.Enums.PaginationSize)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local NavControls = require(script.Parent.NavControls)

require(script.Parent.Parent.usePaginationSelectionChain)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 36
        -- upvalues: React (val), View (val), withCommonProps (val), NavControls (val)
        return React.createElement(
            View,
            withCommonProps(
                a1,
                {tag = "row align-y-center gap-small auto-xy", ref = a2}
            ),
            {
                LeftNav = React.createElement(
                    NavControls,
                    {
                        side = "start",
                        LayoutOrder = 1,
                        size = a1.size,
                        isFirstDisabled = a1.isFirstDisabled,
                        isBackDisabled = a1.isBackDisabled,
                        isForwardDisabled = a1.isForwardDisabled,
                        isLastDisabled = a1.isLastDisabled,
                        onDirectionActivated = a1.onDirectionActivated,
                        hasFirstLastButtons = a1.hasFirstLastButtons,
                        testId = a1.testId,
                        selection = a1.selection,
                    }
                ),
                PageContent = a1.pageContent,
                RightNav = React.createElement(
                    NavControls,
                    {
                        side = "end",
                        size = a1.size,
                        LayoutOrder = if not a1.pageContent then 2 else 3,
                        isFirstDisabled = a1.isFirstDisabled,
                        isBackDisabled = a1.isBackDisabled,
                        isForwardDisabled = a1.isForwardDisabled,
                        isLastDisabled = a1.isLastDisabled,
                        onDirectionActivated = a1.onDirectionActivated,
                        hasFirstLastButtons = a1.hasFirstLastButtons,
                        testId = a1.testId,
                        selection = a1.selection,
                    }
                ),
            }
        )
    end)
)
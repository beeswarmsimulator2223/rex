-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Nav.Ellipsis
-- Decompile time: 1.25 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)

require(Foundation.Enums.PaginationSize)

local Parent_3 = script.Parent.Parent
local paginationUtils = require(Parent_3.paginationUtils)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: React (val), View (val), paginationUtils (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            tag = paginationUtils.getCircularSlotTag(a1.slotSize),
            testId = a1.testId,
        },
        {
            Text = React.createElement(
                Text,
                {
                    Text = "...",
                    LayoutOrder = 1,
                    tag = paginationUtils.getPageLabelTag(a1.slotSize),
                }
            ),
        }
    )
end)
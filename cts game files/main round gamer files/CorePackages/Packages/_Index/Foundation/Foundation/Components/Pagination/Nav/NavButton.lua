-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Nav.NavButton
-- Decompile time: 2.95 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local IconButton = require(Foundation.Components.IconButton)
local InputSize = require(Foundation.Enums.InputSize)
local PaginationDirection = require(Foundation.Enums.PaginationDirection)

require(Foundation.Components.Types)

local PaginationSize = require(Foundation.Enums.PaginationSize)
local Icon = BuilderIcons.Icon
local u37 = {}
u37[PaginationDirection.First] = {testIdSuffix = "first", icon = Icon.ChevronSmallLeftToLine}
u37[PaginationDirection.Backward] = {testIdSuffix = "back", icon = Icon.ChevronSmallLeft}
u37[PaginationDirection.Forward] = {testIdSuffix = "forward", icon = Icon.ChevronSmallRight}
u37[PaginationDirection.Last] = {testIdSuffix = "last", icon = Icon.ChevronSmallRightToLine}

local function getInputSize(a1) -- Line: 43; upvalues: PaginationSize (val), InputSize (val)
    if a1 == PaginationSize.Small then
        return InputSize.XSmall
    end

    return InputSize.Small
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 60
        -- upvalues: u37 (val), React (val), IconButton (val), PaginationSize (val), InputSize (val)
        -- upvalues: ButtonVariant (val)
        local v1 = u37[a1.direction]
        local v2 = ("%*--%*"):format(a1.baseTestId, v1.testIdSuffix)
        local useCallback = React.useCallback
        local v3 = {a1.onDirectionActivated, a1.direction}
        local v4 = useCallback(
            function() -- Line: 64; upvalues: a1 (val)
                a1.onDirectionActivated(a1.direction)
            end,
            v3
        )
        local createElement = React.createElement
        local v5 = {
            isCircular = true,
            LayoutOrder = a1.LayoutOrder,
            testId = v2,
            ref = a2,
            icon = v1.icon,
        }
        local XSmall = if a1.slotSize ~= PaginationSize.Small then
            InputSize.Small
        else
            InputSize.XSmall
        v5.size = XSmall
        v5.variant = ButtonVariant.Utility
        v5.isDisabled = a1.isDisabled
        v5.onActivated = v4
        v5.Selectable = a1.Selectable
        v5.NextSelectionLeft = a1.NextSelectionLeft
        v5.NextSelectionRight = a1.NextSelectionRight
        v5.NextSelectionUp = a1.NextSelectionUp
        v5.NextSelectionDown = a1.NextSelectionDown

        return createElement(IconButton, v5)
    end)
)
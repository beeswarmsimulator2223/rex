-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.Header.SheetHeader
-- Decompile time: 6.11 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContext = require(Sheet.SheetContext)
local SheetType = require(Sheet.SheetType)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local View = require(Foundation.Components.View)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 19
        -- upvalues: useTokens (val), React (val), SheetContext (val), SheetType (val), View (val)
        -- upvalues: CloseAffordance (val), CloseAffordanceVariant (val)
        -- types: a1: table
        local v1
        local u3 = useTokens()
        local v2 = React.useContext(SheetContext)
        local innerScrollY = v2.innerScrollY
        local setHasHeader = v2.setHasHeader
        local hasFullBleed = v2.hasFullBleed
        local sheetType = v2.sheetType
        local closeSheet = v2.closeSheet
        local testId = v2.testId
        local closeAffordanceRef = v2.closeAffordanceRef
        local contentStartRef = v2.contentStartRef

        assert(innerScrollY and setHasHeader and closeSheet and testId, "SheetHeader must be used within a Sheet")

        local v3 = sheetType == SheetType.Bottom
        React.useEffect(
            function() -- Line: 35; upvalues: setHasHeader (val)
                setHasHeader(true)
                return function() -- Line: 37; upvalues: setHasHeader (upval)
                    setHasHeader(false)
                end
            end,
            {}
        )

        local hasCloseAffordance = if a1.hasCloseAffordance ~= nil then
            a1.hasCloseAffordance
        else
            not v3
        local createElement = React.createElement
        local v4 = {
            ZIndex = 2,
            tag = "col size-full-0 auto-y",
            testId = ("%*--header"):format(testId),
            ref = a2,
        }
        local v5 = {}
        local createElement_2 = React.createElement
        local v6 = {
            SubContent = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row items-center shrink gap-small size-full-0 auto-y"},
                a1.children
            ),
        }

        if not hasCloseAffordance then
            v1 = nil
        else
            local createElement_3 = React.createElement
            local v7 = {
                LayoutOrder = 2,
                onActivated = closeSheet,
                ref = closeAffordanceRef,
                NextSelectionDown = contentStartRef,
            }
            local OverMedia = if not hasFullBleed then
                CloseAffordanceVariant.Utility
            else
                CloseAffordanceVariant.OverMedia
            v7.variant = OverMedia
            v7.testId = ("%*--header--close-affordance"):format(testId)
            v1 = createElement_3(CloseAffordance, v7)
        end

        v6.CloseAffordance = v1
        v5.Content = createElement_2(
            View,
            {
                LayoutOrder = 1,
                tag = "row align-y-center items-center gap-small size-full-1400 auto-y margin-left-small padding-y-small padding-right-medium",
            },
            v6
        )
        v5.BottomBorder = React.createElement(
            View,
            {
                LayoutOrder = 2,
                backgroundStyle = innerScrollY:map(function(a1) -- Line: 71; upvalues: u3 (val); types: a1: number
                    return {
                        Color3 = u3.Color.Stroke.Default.Color3,
                        Transparency = math.lerp(1, u3.Color.Stroke.Default.Transparency, (math.clamp(a1 / u3.Size.Size_1200, 0, 1))),
                    }
                end),
                testId = ("%*--header--bottom-border"):format(testId),
                Size = UDim2.new(1, 0, 0, u3.Stroke.Standard),
            }
        )

        return createElement(View, v4, v5)
    end)
)
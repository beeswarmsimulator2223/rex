-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCard
-- Decompile time: 2.33 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local UIBlox = require(Parent.UIBlox)
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind

require(AvatarExperienceUIKit.BackgroundLayers.BackgroundLayers)

local ItemCardBackgroundsWrapper = require(script.Parent.ItemCardBackgroundsWrapper)

return (React.forwardRef(function(a1, a2)
    -- Line: 29
    -- upvalues: useSelectionCursor (val), CursorKind (val), useTokens (val), React (val)
    -- upvalues: ItemCardBackgroundsWrapper (val), View (val)
    -- types: a1: table
    local v1
    local v2 = useSelectionCursor(CursorKind.RoundedRect)
    local v3 = useTokens()
    local createElement = React.createElement
    local v4 = {
        Selectable = a1.Selectable,
        SelectionImageObject = v2,
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local Activated = React.Event.Activated
    v4[Activated] = if not a1.isDisabled then a1.onActivated else nil
    v4.ref = a2
    v4.Size = a1.Size
    v4.AutomaticSize = a1.AutomaticSize
    v4.LayoutOrder = a1.LayoutOrder
    v4.SelectionGroup = true
    v4[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v4[React.Tag] = a1.tag

    if a1.backgroundLayers == nil then
        v1 = {
            ItemCardListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, v3.Gap.Small),
                }
            ),
            ItemCardHeaderSlot = a1.headerSlot,
            ItemCardFooterSlot = a1.footerSlot,
        }
    elseif not (#a1.backgroundLayers > 0) then
        v1 = {
            ItemCardListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, v3.Gap.Small),
                }
            ),
            ItemCardHeaderSlot = a1.headerSlot,
            ItemCardFooterSlot = a1.footerSlot,
        }
    else
        v1 = {
            BackgroundsWrapper = React.createElement(
                ItemCardBackgroundsWrapper,
                {
                    backgroundLayers = a1.backgroundLayers,
                    imageScaleType = a1.imageScaleType,
                    headerSlot = a1.headerSlot,
                    footerSlot = a1.footerSlot,
                }
            ),
        }
        v1.SelectedBorder = if not a1.showSelectionBorderWithBackground then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full stroke-standard stroke-system-contrast radius-medium",
                    testId = "card-selection-stroke",
                    ZIndex = 2,
                }
            )
    end

    return createElement("TextButton", v4, v1)
end))
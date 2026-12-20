-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Components.SuggestedItemList
-- Decompile time: 2.61 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local AXCommon = require(Parent.AXCommon)
local SuggestedItem = require(AvatarExperienceSearch.Components.SuggestedItem)
local Divider = require(AvatarExperienceSearch.Components.Divider)
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

return function(a1)
    -- Line: 31
    -- upvalues: React (val), SuggestedItem (val), Divider (val), AXRecentlyViewedSearchItemsIXPTest (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.items}
    local v2 = useMemo(
        function() -- Line: 32; upvalues: React (upval), a1 (val), SuggestedItem (upval), Divider (upval)
            local createElement_2, createElement_4, v1, v2, v3, v4
            local v5 = {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                    }
                ),
            }
            local v6 = nil
            local v7 = nil

            for i, j in a1.items, v6, v7 do
                v3 = ("SuggestedItem%*"):format(i)
                createElement_2 = React.createElement
                v4 = {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    LayoutOrder = i,
                }
                v1 = {
                    ItemLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                        }
                    ),
                }
                createElement_4 = React.createElement
                v2 = {
                    layoutOrder = 0,
                    text = j.text,
                    type = j.type,
                    onActivate = j.onActivate,
                    onTrailingButtonActivate = j.onRemove,
                    ref = if i ~= 1 then nil else a1.firstSuggestedItemRef,
                }
                v1.Item = createElement_4(SuggestedItem, v2)
                v1.Divider = if not (i < #a1.items) then
                    nil
                else
                    React.createElement(
                        Divider,
                        {layoutOrder = 1}
                    )
                v5[v3] = (createElement_2("Frame", v4, v1))
            end

            return v5
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        Selectable = false,
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
    }
    v3.AutomaticSize = if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        nil
    else
        if not a1.disableScroll then nil else Enum.AutomaticSize.Y
    v3.CanvasSize = UDim2.fromScale(1, 1)
    v3.ScrollingDirection = Enum.ScrollingDirection.Y
    v3.Size = UDim2.fromScale(1, 1)

    return createElement("ScrollingFrame", v3, v2)
end
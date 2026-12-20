-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemDetails.BundleAssetsList
-- Decompile time: 7.01 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local ItemCardThumbnail = AvatarExperienceUIKit.ItemCardComponents.ItemCardThumbnail
local ItemCardHeader = AvatarExperienceUIKit.ItemCardComponents.ItemCardHeader
local ItemCard = AvatarExperienceUIKit.ItemCardComponents.ItemCard
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)

require(AvatarExperienceInspectAndBuy.Types)

local getItemWidth = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).getItemWidth

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), ViewType (val), React (val), ItemCard (val), getItemWidth (val), ItemCardHeader (val)
    -- upvalues: ItemCardThumbnail (val), Foundation (val)
    -- types: a1: table
    local v1
    local u94 = useTokens()
    local itemData = a1.itemData
    local v2 = a1.view == ViewType.WideLandscape
    local v3 = a1.view == ViewType.Compact
    local v4, u112 = React.useBinding(Vector2.new(0, 0))
    local v5 = {}
    local u27 = if v2 then 4 else if not v3 then 6 else 4

    if not itemData.assetsInBundle then
        v1 = a1
    else
        local v6
        local v7 = nil
        local v8 = nil
        v1 = a1

        for i, j in itemData.assetsInBundle, v7, v8 do
            v6 = "AssetItemCard" .. i
            v5[v6] = (React.createElement(
                ItemCard,
                {
                    Size = v4:map(function(a1)
                        -- Line: 57
                        -- upvalues: getItemWidth (upval), u27 (val), u94 (val)
                        -- types: a1: userdata
                        return UDim2.new(0, getItemWidth(a1.X, u27, u94.Gap.Medium), 1, 0)
                    end),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    headerSlot = React.createElement(
                        ItemCardHeader,
                        {LayoutOrder = 1},
                        React.createElement(
                            ItemCardThumbnail,
                            {url = "rbxthumb://type=Asset&id=" .. j.id .. "&w=420&h=420"}
                        )
                    ),
                    footerSlot = if not j.name then
                        nil
                    else
                        React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-y text-body-small content-emphasis text-truncate-split text-align-x-left size-full-0 text-wrap",
                                LayoutOrder = 2,
                                Text = j.name,
                            }
                        ),
                }
            ))
        end
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-y size-full-0 col align-x-left align-y-top gap-small",
            LayoutOrder = v1.LayoutOrder or 5,
            onAbsoluteSizeChanged = React.useCallback(
                function(a1) -- Line: 81; upvalues: u112 (val); types: a1: userdata
                    u112(a1.AbsoluteSize)
                end,
                {}
            ),
        },
        {
            IncludedPartsLabel = React.createElement(
                Foundation.View,
                {tag = "auto-xy padding-top-xxlarge", LayoutOrder = 1},
                {
                    Label = React.createElement(
                        Foundation.Text,
                        {
                            tag = "text-title-medium text-align-x-left content-emphasis",
                            LayoutOrder = 1,
                            Text = v1.headerLabel,
                        }
                    ),
                }
            ),
            BundleAssets = React.createElement(
                Foundation.View,
                {
                    tag = "auto-y size-full-0 padding-y-small row align-x-left align-y-top gap-medium wrap",
                    LayoutOrder = 2,
                },
                v5
            ),
        }
    )
end
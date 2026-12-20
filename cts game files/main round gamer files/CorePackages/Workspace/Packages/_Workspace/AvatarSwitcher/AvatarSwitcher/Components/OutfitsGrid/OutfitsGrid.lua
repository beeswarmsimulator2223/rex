-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitsGrid.OutfitsGrid
-- Decompile time: 9.10 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local FlatList = require(Parent.VirtualizedList).FlatList
local OutfitsRow = require(AvatarSwitcher.Components.OutfitsRow)

require(AvatarSwitcher.types)

local u30 = game:DefineFastInt("AvatarSwitcherGridWindowSize", 10)
local u36 = game:DefineFastInt("AvatarSwitcherGridInitialNumToRender", 10)
local u43 = game:DefineFastInt("AvatarSwitcherGridOnEndReachedThreshold", 200) / 100
local u54 = if not require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherUiFixes then
    108
else
    game:DefineFastInt("AvatarSwitcherTileSize", 98)

return function(a1)
    -- Line: 35
    -- upvalues: useTokens (val), React (val), OutfitsRow (val), u54 (val), Foundation (val), FlatList (val), u30 (val)
    -- upvalues: u36 (val), u43 (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6, u7 = React.useState(3)

    React.useEffect(
        function() -- Line: 40; upvalues: a1 (val)
            task.spawn(function() -- Line: 41; upvalues: a1 (upval)
                a1.fetchNextOutfitsPage()
            end)
        end,
        {}
    )

    return (React.createElement(
        Foundation.View,
        {
            tag = "size-full-full",
            onAbsoluteSizeChanged = React.useCallback(
                function(a1) -- Line: 64; upvalues: u7 (val), u54 (upval); types: a1: userdata
                    u7((math.max(3, (math.floor(a1.AbsoluteSize.X / u54)))))
                end,
                {}
            ),
            padding = {
                left = UDim.new(0, -v1.Padding.XXSmall),
                right = UDim.new(0, -v1.Padding.XXSmall),
            },
        },
        {
            ClipFrame = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-full clip",
                    padding = {
                        top = UDim.new(0, v1.Padding.XXSmall),
                        left = UDim.new(0, v1.Padding.XXSmall),
                        right = UDim.new(0, v1.Padding.XXSmall),
                    },
                },
                {
                    OutfitsList = React.createElement(
                        FlatList,
                        {
                            renderItem = React.useCallback(
                                function(a1_2)
                                    -- Line: 55
                                    -- upvalues: React (upval), OutfitsRow (upval), u6 (val), a1 (val)
                                    return React.createElement(
                                        OutfitsRow,
                                        {
                                            outfits = a1_2.item,
                                            desiredItemsCount = u6,
                                            rowNumber = a1_2.index,
                                            disabled = a1.disabled,
                                        }
                                    )
                                end,
                                {u6}
                            ),
                            data = React.useMemo(
                                function() -- Line: 46; upvalues: a1 (val), u6 (val)
                                    local v1 = {}
                                    local v2 = #a1.outfits

                                    for i = 1, v2, u6 do
                                        table.insert(
                                            v1,
                                            {(unpack(a1.outfits, i, i + u6 - 1))}
                                        )
                                    end

                                    return v1
                                end,
                                {a1.outfits, u6}
                            ),
                            onEndReached = a1.fetchNextOutfitsPage,
                            windowSize = u30,
                            initialNumToRender = u36,
                            onEndReachedThreshold = u43,
                            contentContainerStyle = {BackgroundTransparency = 1},
                            style = {
                                BackgroundTransparency = 1,
                                ScrollBarThickness = 0,
                                ClipsDescendants = false,
                            },
                            ListFooterComponent = not a1.lastPageReached
                                and React.createElement(
                                    Foundation.View,
                                    {tag = "size-0-full position-top-center padding-small"},
                                    {React.createElement(Foundation.Loading)}
                                ),
                        }
                    ),
                }
            ),
        }
    ))
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryCategory.LibraryGridView
-- Decompile time: 7.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local LibraryTile = require(script.Parent.Parent.LibraryTile)

require(script.Parent.Parent.LibraryTypes)

local useHardwareInsets = require(BuildExperience.Components.ChatSheet.useHardwareInsets)
local ScrollView = Foundation.ScrollView
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility

return function(a1)
    -- Line: 31
    -- upvalues: Foundation (val), useHardwareInsets (val), React (val), View (val), Skeleton (val), Radius (val)
    -- upvalues: LibraryTile (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local bottom = useHardwareInsets().bottom
    local Medium = v1.Gap.Medium
    local v2 = Foundation.Hooks.useScaledValue(180)
    local Size_1200 = v1.Size.Size_1200
    local u20, u301 = React.useState(Vector2.zero)
    local v3 = math.max(3, (math.ceil((u20.X + Medium) / (v2 + Medium))))
    local v4 = math.floor((math.max(0, u20.X - Medium * (v3 - 1))) / v3)
    local u261 = v4 + Size_1200
    local v5 = math.ceil((if not a1.isLoading then #a1.items else v3) / v3)
    local u302 = math.max(0, v5 * u261 + (math.max(0, v5 - 1)) * Medium)
    local useCallback = React.useCallback
    local v6 = {a1.hasMore, a1.onLoadMore}
    local u70 = useCallback(
        function() -- Line: 47; upvalues: a1 (val)
            if a1.hasMore then
                a1.onLoadMore()
            end
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {u20.Y, u302, a1.hasMore, u70}

    useEffect(
        function() -- Line: 53; upvalues: a1 (val), u20 (val), u302 (val), u70 (val)
            if a1.hasMore and 0 < u20.Y and u302 <= u20.Y then
                u70()
            end
        end,
        v7
    )

    local useCallback_2 = React.useCallback
    v7 = {u261, a1.hasMore, u70}
    local v8 = useCallback_2(
        function(a1_2) -- Line: 59; upvalues: a1 (val), u261 (val), u70 (val); types: a1_2: userdata
            if a1.hasMore and not (u261 <= 0) then
                local v1 = a1_2.CanvasPosition.Y + a1_2.AbsoluteWindowSize.Y

                if a1_2.AbsoluteCanvasSize.Y - u261 <= v1 then
                    u70()
                end
            end
        end,
        v7
    )
    v6 = {}

    if not a1.isLoading then
        local tileKey
        local v9 = nil
        local v10 = nil

        for i, j in a1.items, v9, v10 do
            tileKey = j.tileKey or j.itemId or j.displayName
            v6[tileKey] = (React.createElement(
                View,
                {LayoutOrder = i, Size = UDim2.fromOffset(v4, u261)},
                {
                    Tile = React.createElement(
                        LibraryTile,
                        {
                            tileKey = j.tileKey,
                            itemId = j.itemId,
                            itemKind = j.itemKind,
                            isFolder = j.isFolder,
                            folderPreview = j.folderPreview,
                            displayName = j.displayName,
                            unavailableText = j.unavailableText,
                            thumbnail = j.thumbnail,
                            model = j.model,
                            onActivated = j.onActivated,
                            isSoundPlaying = j.isSoundPlaying,
                            onTogglePlayback = j.onTogglePlayback,
                            Size = UDim2.fromScale(1, 1),
                            mediaSize = UDim2.new(1, 0, 1, -Size_1200),
                        }
                    ),
                }
            ))
        end
    else
        local v11

        for k = 1, v3 do
            v11 = tostring(k)
            v6[v11] = (React.createElement(
                View,
                {
                    tag = "col gap-small",
                    LayoutOrder = k,
                    Size = UDim2.fromOffset(v4, u261),
                    testId = ("Library.Category.Skeleton.%*"):format(k),
                },
                {
                    Thumbnail = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 1, -Size_1200),
                            radius = Radius.Medium,
                        }
                    ),
                    Title = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(0.75, 0, 0, v1.Size.Size_500),
                            radius = Radius.Small,
                        }
                    ),
                }
            ))
        end
    end

    return React.createElement(
        View,
        {
            tag = "size-full",
            testId = "Library.Category.Grid",
            LayoutOrder = a1.LayoutOrder,
            onAbsoluteSizeChanged = function(a1) -- Line: 120; upvalues: u301 (val); types: a1: userdata
                u301(a1.AbsoluteSize)
            end,
        },
        {
            Scroll = React.createElement(
                ScrollView,
                {
                    BorderSizePixel = 0,
                    tag = "size-full",
                    testId = "Library.Category.Grid.Scroll",
                    onCanvasPositionChanged = v8,
                    scrollingFrameRef = a1.scrollingFrameRef,
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(1, 0, 0, u302),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        scrollBarVisibility = ScrollBarVisibility.None,
                    },
                },
                {
                    Content = React.createElement(
                        View,
                        {
                            tag = "size-full-0 auto-y",
                            testId = "Library.Category.Grid.Content",
                            padding = {bottom = UDim.new(0, bottom)},
                        },
                        {
                            Layout = React.createElement(
                                "UIGridLayout",
                                {
                                    CellPadding = UDim2.fromOffset(Medium, Medium),
                                    CellSize = UDim2.fromOffset(v4, u261),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                }
                            ),
                            Items = React.createElement(React.Fragment, nil, v6),
                        }
                    ),
                }
            ),
        }
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryBrowser.LibraryBrowserView
-- Decompile time: 10.87 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AppComposition = require(Parent.AppComposition)
local Display = require(Parent.Display)
local SignalsReact = require(Parent.SignalsReact)
local LibraryTile = require(script.Parent.Parent.LibraryTile)

require(script.Parent.Parent.LibraryTypes)

local LibraryWorldCutoutView = require(script.Parent.Parent.LibraryWorldCutout.LibraryWorldCutoutView)
local useHardwareInsets = require(BuildExperience.Components.ChatSheet.useHardwareInsets)
local Icon = Foundation.Icon
local ScrollView = Foundation.ScrollView
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility

local function renderLoadingTiles(a1, a2, a3, a4)
    -- Line: 38
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: string, a2: number, a3: number
    local v1
    local v2 = {}

    for i = 1, 4 do
        v1 = tostring(i)
        v2[v1] = (React.createElement(
            View,
            {
                tag = "col gap-small",
                LayoutOrder = i,
                Size = UDim2.fromOffset(a3, a3 + a4.Size.Size_1000),
                testId = ("Library.Category.%*.Skeleton.%*"):format(a1, i),
            },
            {
                Thumbnail = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 1,
                        Size = UDim2.fromOffset(a3, a3),
                        radius = Radius.Medium,
                    }
                ),
                Title = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 2,
                        Size = UDim2.fromOffset(a4.Size.Size_1800, a4.Size.Size_400),
                        radius = Radius.Small,
                    }
                ),
            }
        ))
    end

    return React.createElement(
        ScrollView,
        {
            Size = UDim2.new(1, 0, 0, a3 + a4.Size.Size_1000),
            scroll = {
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                CanvasSize = UDim2.fromOffset(0, 0),
                ScrollingDirection = Enum.ScrollingDirection.X,
                scrollBarVisibility = ScrollBarVisibility.None,
            },
            testId = ("Library.Category.%*.Skeleton"):format(a1),
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "row gap-small size-0-full auto-x",
                    padding = {left = UDim.new(0, a2), right = UDim.new(0, a2)},
                },
                v2
            ),
        }
    )
end

local function renderCategory(a1, a2, a3, a4, a5)
    -- Line: 82
    -- upvalues: React (val), LibraryTile (val), renderLoadingTiles (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: View (val), Foundation (val), Text (val), Icon (val), IconName (val), IconSize (val)
    -- types: a2: number, a3: number, a4: number
    local tileKey, v1
    local v2 = a4 + a5.Size.Size_1000
    local v3 = {}
    local categoryKey = a1.categoryKey or a1.itemKind
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.items, v4, v5 do
        tileKey = j.tileKey or j.itemId or tostring(i)
        v3[tileKey] = (React.createElement(
            LibraryTile,
            {
                compact = true,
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
                LayoutOrder = i,
                Size = UDim2.fromOffset(v7, v2),
                mediaSize = UDim2.fromOffset(v7, v7),
            }
        ))
    end

    local onOpenCategory = if not (v6.status == "Ready") then nil else v6.onOpenCategory

    return React.createElement(
        View,
        {
            tag = "col gap-large size-full-0 auto-y",
            LayoutOrder = v1,
            testId = ("Library.Category.%*"):format(categoryKey),
        },
        {
            Header = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row align-y-center gap-xsmall size-full-600",
                    onActivated = onOpenCategory,
                    selection = {Selectable = onOpenCategory ~= nil},
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                    padding = {left = UDim.new(0, v8), right = UDim.new(0, v8)},
                    testId = ("Library.Category.%*.Header"):format(categoryKey),
                },
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                            Text = v6.title,
                            testId = ("Library.Section.%*.Title"):format(categoryKey),
                        }
                    ),
                    Chevron = if onOpenCategory == nil then
                        nil
                    else
                        React.createElement(
                            Icon,
                            {
                                LayoutOrder = 2,
                                name = IconName.ChevronLargeRight,
                                size = IconSize.Small,
                                style = v9.Color.Content.Default,
                                testId = ("Library.Category.%*.Header.Chevron"):format(categoryKey),
                            }
                        ),
                }
            ),
            Cells = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, v2),
                    testId = ("Library.Category.%*.Cells"):format(categoryKey),
                },
                {
                    Content = if v6.status == "Loading" then
                        renderLoadingTiles(categoryKey, v8, v7, v9)
                    else
                        if v6.status ~= "NotReady" then
                            React.createElement(
                                ScrollView,
                                {
                                    onCanvasPositionChanged = v6.onScrollChanged,
                                    onAbsoluteCanvasSizeChanged = v6.onScrollChanged,
                                    onAbsoluteWindowSizeChanged = v6.onScrollChanged,
                                    Size = UDim2.new(1, 0, 0, v2),
                                    scroll = {
                                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                                        CanvasSize = UDim2.fromOffset(0, 0),
                                        ScrollingDirection = Enum.ScrollingDirection.X,
                                        scrollBarVisibility = ScrollBarVisibility.None,
                                    },
                                    testId = ("Library.Section.%*.Carousel"):format(categoryKey),
                                },
                                {
                                    Content = React.createElement(
                                        View,
                                        {
                                            tag = "row gap-small size-0-full auto-x",
                                            padding = {
                                                left = UDim.new(0, v8),
                                                right = UDim.new(0, v8),
                                            },
                                        },
                                        v3
                                    ),
                                }
                            )
                        else
                            renderLoadingTiles(categoryKey, v8, v7, v9),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 178
    -- upvalues: AppComposition (val), useHardwareInsets (val), Foundation (val), SignalsReact (val), Display (val)
    -- upvalues: renderCategory (val), React (val), View (val), Skeleton (val), Radius (val), renderLoadingTiles (val)
    -- upvalues: Text (val), LibraryWorldCutoutView (val), ScrollView (val)
    -- types: a1: table
    local categoryKey, createElement_6, v1, v2
    local margin = AppComposition.useCompositionLayout().margin
    local bottom = useHardwareInsets().bottom
    local v3 = Foundation.Hooks.useTokens()
    local v4 = Foundation.Hooks.useScaledValue(160)
    local Size_2400 = if SignalsReact.useSignalState(Display.GetDisplayStore(false).getDisplaySize)
        ~= Enum.DisplaySize.Small then
        v4
    else
        v3.Size.Size_2400
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1.categories, v6, v7 do
        categoryKey = j.categoryKey or j.itemKind
        v5[categoryKey] = (renderCategory(j, i, margin, Size_2400, v3))
    end

    if v8.status == "Loading" then
        v5 = {}

        for k, n in {"Model", "Image", "Sound"} do
            createElement_6 = React.createElement
            v1 = {
                tag = "col gap-large size-full-0 auto-y",
                LayoutOrder = k,
                testId = ("Library.Section.%*.Skeleton"):format(n),
            }
            v2 = {
                Heading = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y",
                        padding = {left = UDim.new(0, margin), right = UDim.new(0, margin)},
                    },
                    {
                        Skeleton = React.createElement(
                            Skeleton,
                            {
                                Size = UDim2.fromOffset(v3.Size.Size_2800, v3.Size.Size_600),
                                radius = Radius.Small,
                                testId = ("Library.Section.%*.HeadingSkeleton"):format(n),
                            }
                        ),
                    }
                ),
                Cards = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "size-full-0 auto-y"},
                    {Content = renderLoadingTiles(n, margin, Size_2400, v3)}
                ),
            }
            v5[n] = (createElement_6(View, v1, v2))
        end
    elseif v8.status == "NotReady" then
        v5 = {}

        for m, i5 in {"Model", "Image", "Sound"} do
            createElement_6 = React.createElement
            v1 = {
                tag = "col gap-large size-full-0 auto-y",
                LayoutOrder = m,
                testId = ("Library.Section.%*.Skeleton"):format(i5),
            }
            v2 = {
                Heading = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y",
                        padding = {left = UDim.new(0, margin), right = UDim.new(0, margin)},
                    },
                    {
                        Skeleton = React.createElement(
                            Skeleton,
                            {
                                Size = UDim2.fromOffset(v3.Size.Size_2800, v3.Size.Size_600),
                                radius = Radius.Small,
                                testId = ("Library.Section.%*.HeadingSkeleton"):format(i5),
                            }
                        ),
                    }
                ),
                Cards = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "size-full-0 auto-y"},
                    {Content = renderLoadingTiles(i5, margin, Size_2400, v3)}
                ),
            }
            v5[i5] = (createElement_6(View, v1, v2))
        end
    elseif #v8.categories == 0 then
        v5.Empty = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-muted",
                Text = v8.strings.empty,
            }
        )
    end

    local worldCutout = v8.worldCutout

    if worldCutout ~= nil then
        local createElement_2 = React.createElement
        local v9 = {LayoutOrder = 0, inset = margin}
        local v10 = true

        if v8.status ~= "Loading" then
            v10 = v8.status == "NotReady"
        end

        v9.isLoading = v10
        v9.title = worldCutout.title
        v9.onActivated = worldCutout.onActivated
        v9.onRectChanged = worldCutout.onRectChanged
        v5.WorldCutout = createElement_2(LibraryWorldCutoutView, v9)
    end

    return React.createElement(
        View,
        {tag = "col size-full", testId = "Library.Browser"},
        {
            Body = React.createElement(
                ScrollView,
                {
                    LayoutOrder = 1,
                    tag = "fill size-full-0",
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromOffset(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                    },
                },
                {
                    Content = React.createElement(
                        View,
                        {
                            tag = "col size-full-0 auto-y padding-top-medium",
                            testId = "Library.Browser.Content",
                            padding = {bottom = UDim.new(0, v3.Padding.Small + bottom)},
                        },
                        {
                            Categories = React.createElement(
                                View,
                                {LayoutOrder = 1, tag = "col gap-large size-full-0 auto-y"},
                                v5
                            ),
                        }
                    ),
                }
            ),
        }
    )
end
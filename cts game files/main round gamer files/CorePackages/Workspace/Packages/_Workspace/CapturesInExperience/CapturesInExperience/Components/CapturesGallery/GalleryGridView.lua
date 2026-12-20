-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesGallery.GalleryGridView
-- Decompile time: 11.78 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local useScreenSize = RobloxAppHooks.useScreenSize
local GridView = UIBlox.App.Grid.GridView
local GalleryActionContainer = require(Parent_2.Components.CapturesGallery.GalleryActionContainer)
local GalleryItem = require(Parent_2.Components.CapturesGallery.GalleryItem)
local ShowMoreButton = require(Parent_2.Components.Common.ShowMoreButton)

require(Parent_2.Types)

local function getItemsPerRow(a1) -- Line: 40; types: a1: number
    return (math.clamp(math.floor(a1 / 120), 1, 4))
end

local function getGalleryItemSize(a1, a2) -- Line: 44; types: a1: number, a2: number
    local v1 = math.clamp(math.floor(a2 / 120), 1, 4)
    local v2 = a2 - 4 * (v1 - 1)
    local v3 = math.min(v2 / v1, v2)

    return Vector2.new(math.floor(v3), (math.floor(v3 * a1)))
end

local function getItemsPerPage(a1, a2, a3) -- Line: 54; types: a1: number, a2: number, a3: userdata
    if a1 <= 0 then
        return 0
    end

    local v1 = math.floor(a1 / a3.Y)

    if a1 < a3.Y * v1 + (v1 - 1) * 4 then
        v1 = v1 - 1
    end

    return (math.max(v1 * (math.clamp(math.floor(a2 / 120), 1, 4)), 8))
end

local function renderGalleryItem(a1, a2) -- Line: 69; upvalues: React (val), GalleryItem (val); types: a2: number
    return React.createElement(
        GalleryItem,
        {capture = a1, captureIndex = a2}
    )
end

return function(a1)
    -- Line: 76
    -- upvalues: React (val), useScreenSize (val), useEffectOnce (val), Dash (val), GalleryActionContainer (val)
    -- upvalues: GridView (val), renderGalleryItem (val), ShowMoreButton (val)
    -- types: a1: table
    local u176, v1, v2
    local v3, u8 = React.useState(Vector2.new(0, 0))
    local u12, u13 = React.useState(0)
    local v4 = useScreenSize()
    local v5 = u12 < #a1.captures
    local v6 = false

    if 0 < v3.X then
        v6 = 0 < v3.Y
    end

    local v7 = React.useCallback(
        function(a1) -- Line: 84; upvalues: u8 (val); types: a1: userdata
            u8(a1.AbsoluteSize)
        end,
        {}
    )
    local v8 = math.clamp(v4.Y / v4.X, 0.42857142857142855, 1)
    local v9 = v3.Y - 12 - 40 - 36
    local X_2 = v3.X
    local v10 = X_2
    local v11 = math.clamp(math.floor(v10 / 120), 1, 4)
    v10 = v10 - 4 * (v11 - 1)
    local v12 = math.min(v10 / v11, v10)
    local v13 = v12 * v8
    local v14 = Vector2.new(math.floor(v12), (math.floor(v13)))

    if not (v9 <= 0) then
        v12 = math.floor(v9 / v14.Y)

        if v9 < v14.Y * v12 + (v12 - 1) * 4 then
            v12 = v12 - 1
        end

        u176 = math.max(v12 * (math.clamp(math.floor(X_2 / 120), 1, 4)), 8)
    else
        u176 = 0
    end

    if u176 < u12 then
        local v15 = X_2 - 9
        v12 = v15
        v13 = math.clamp(math.floor(v12 / 120), 1, 4)
        v12 = v12 - 4 * (v13 - 1)
        v1 = math.min(v12 / v13, v12)
        v2 = v1 * v8
        v14 = Vector2.new(math.floor(v1), (math.floor(v2)))

        if not (v9 <= 0) then
            v13 = math.floor(v9 / v14.Y)

            if v9 < v14.Y * v13 + (v13 - 1) * 4 then
                v13 = v13 - 1
            end

            u176 = math.max(v13 * (math.clamp(math.floor(v15 / 120), 1, 4)), 8)
        else
            u176 = 0
        end
    end

    v13 = u176 ~= 0
    useEffectOnce(
        function() -- Line: 106; upvalues: u13 (val), u176 (ref)
            u13(u176)
        end,
        v13
    )

    v13 = {v3}
    React.useEffect(
        function() -- Line: 110; upvalues: u12 (val), u176 (ref), u13 (val)
            if u12 < u176 then
                u13(u176)
            end
        end,
        v13
    )

    v13 = {u12, u176}
    v11 = React.useCallback(
        function() -- Line: 116; upvalues: u13 (val), u12 (val), u176 (ref)
            u13(u12 + u176)
        end,
        v13
    )
    local useMemo = React.useMemo
    v1 = {a1.captures, u12}
    v12 = useMemo(
        function() -- Line: 120; upvalues: a1 (val), u12 (val), Dash (upval)
            return Dash.slice(a1.captures, 1, (math.min(#a1.captures, u12)))
        end,
        v1
    )
    local createElement = React.createElement
    v2 = {BackgroundTransparency = 1, LayoutOrder = a1.LayoutOrder}
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v2.Size = Size
    v2[React.Change.AbsoluteSize] = v7

    return (createElement(
        "Frame",
        v2,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
            GalleryActionContainer = React.createElement(
                GalleryActionContainer,
                {isDisabled = false, LayoutOrder = 1, itemCount = #a1.captures}
            ),
            ScrollingFrame = React.createElement(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    ScrollBarThickness = 1,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.fromScale(1, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    Size = UDim2.new(1, 0, 1, -36),
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            Padding = UDim.new(0, 12),
                        }
                    ),
                    GridView = v6
                        and React.createElement(
                            GridView,
                            {
                                LayoutOrder = 1,
                                itemPadding = Vector2.new(4, 4),
                                items = v12,
                                itemSize = v14,
                                renderItem = renderGalleryItem,
                            }
                        ),
                    ShowMoreButton = v5
                        and React.createElement(
                            ShowMoreButton,
                            {LayoutOrder = 2, buttonHeight = 40, onActivated = v11}
                        ),
                }
            ),
        }
    ))
end
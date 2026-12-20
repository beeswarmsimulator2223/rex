-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileView
-- Decompile time: 18.80 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local LoadableImage = UIBlox.App.Loading.LoadableImage
local useCursor = UIBlox.App.SelectionCursor.useCursor
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local RightAlignedButtonWrapper = require(GameTile.Footer.RightAlignedButtonWrapper)
local ZoomAnimatedFrame = require(GameTile.ZoomAnimatedFrame)
local GameTileViewConfig = require(GameTile.GameTileViewConfig)
local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppMigrateGameTileHoverFixes = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileHoverFixes
local FFlagLuaAppHomePageFirstImageLoadObserver = (require(Parent.SharedFlags)).FFlagLuaAppHomePageFirstImageLoadObserver

return function(a1)
    -- Line: 97
    -- upvalues: useDesignTokens (val), useTokens (val), GameTileViewConfig (val), useCursor (val)
    -- upvalues: FFlagLuaAppMigrateGameTileHoverFixes (val), React (val), FFlagLuaAppContinueSortInstantPlay (val)
    -- upvalues: ZoomAnimatedFrame (val), ImageSetLabel (val), Images (val)
    -- upvalues: FFlagLuaAppHomePageFirstImageLoadObserver (val), LoadableImage (val), RightAlignedButtonWrapper (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local Medium, thumbnailComponent, v1
    local v2 = useDesignTokens()
    local v3 = if not a1.isUnifiedGameTile then nil else a1.numLinesForTitle or 1
    local v4 = a1.numLinesForMetadata or 1
    local textSizeOffset = a1.textSizeOffset
    local v5 = useTokens()
    local v6 = GameTileViewConfig.getElementSizes(v2, textSizeOffset, if not a1.isUnifiedGameTile then nil else v3, if not a1.isUnifiedGameTile then nil else v5, if not a1.isUnifiedGameTile then nil else true, v4)
    local v7 = UDim.new(0, if not v5 then v2.Size.Size_200 else if not a1.isUnifiedGameTile then v2.Size.Size_200 else v5.Radius.Medium)
    local v8 = useCursor(v7)
    local TitleMedium = if not v5 then
        v2.Typography.TitleLarge
    else
        if not a1.isUnifiedGameTile then
            v2.Typography.TitleLarge
        else
            v5.Typography.TitleMedium
    local FontSize = TitleMedium.FontSize
    local Emphasis = if not v5 then
        v2.Color.Content.Emphasis
    else
        if not a1.isUnifiedGameTile then
            v2.Color.Content.Emphasis
        else
            v5.Color.Content.Emphasis
    local Size_100 = v2.Size.Size_100
    local hoverPadding = a1.isUnifiedGameTile and a1.hoverPadding or v2.Size.Size_300
    local playButtonHeight = if not a1.hidePlayButton then v6.playButtonHeight else 0
    local Size_300 = if not a1.isUnifiedGameTile then
        if not a1.isContained then 0 else v2.Size.Size_300
    else
        if not a1.isContained then 0 else a1.containmentSidePadding or v5.Padding.Medium
    local Size_300_2 = if a1.hidePlayButton then
        0
    else
        if not a1.isContained then
            v2.Size.Size_300
        else
            if not a1.isUnifiedGameTile then v2.Size.Size_300 else 0
    local isHovered = a1.isHovered
    local isUnifiedGameTile = FFlagLuaAppMigrateGameTileHoverFixes and isHovered and a1.isUnifiedGameTile
    local v9 = UDim.new(1, -(if not a1.isUnifiedGameTile then v2.Size.Size_300 + Size_300 else Size_300))
    local Size = a1.Size or UDim2.fromScale(1, 1)

    if isHovered then
        Size = Size + UDim2.fromOffset(hoverPadding * 2, hoverPadding * 2)
    end

    local v10 = GameTileViewConfig.getFooterHeight(v2, a1.isContained, a1.footerMetadata == nil, a1.title == nil, textSizeOffset, a1.extraFooterSpace, v3, v5, a1.isUnifiedGameTile, a1.numLinesForMetadata)
    local footerTopPadding = if a1.title then
        v6.footerTopPadding
    else
        if not a1.footerMetadata then 0 else v6.footerTopPadding
    local paddingAboveMetadata = if not a1.title then
        0
    else
        if not a1.footerMetadata then 0 else v6.paddingAboveMetadata
    local titleHeight = if not a1.title then 0 else v6.titleHeight
    local Transparency = if not v5 then
        isHovered and v2.Color.Surface.Surface_300.Transparency or 1
    else
        if not a1.isUnifiedGameTile then
            isHovered and v2.Color.Surface.Surface_300.Transparency or 1
        else
            isHovered and v5.Color.Surface.Surface_100.Transparency or 1
    local Color3 = if not v5 then
        v2.Color.Surface.Surface_300.Color3
    else
        if not a1.isUnifiedGameTile then
            v2.Color.Surface.Surface_300.Color3
        else
            v5.Color.Surface.Surface_100.Color3

    if a1.backgroundStyle then
        Transparency = isHovered and a1.backgroundStyle.Transparency or 1
        Color3 = a1.backgroundStyle.Color3
    end

    local u401 = React.useRef(false)
    local useCallback = React.useCallback
    local v11 = {a1.onGuiStateChanged}
    local v12 = useCallback(
        function(...) -- Line: 198; upvalues: u401 (ref), a1 (val)
            u401.current = false

            if a1.onGuiStateChanged then
                a1.onGuiStateChanged(...)
            end
        end,
        v11
    )
    local useCallback_2 = React.useCallback
    v11 = {a1.onTouchLongPress, a1.isDisabled}
    local v13 = useCallback_2(
        function() -- Line: 205; upvalues: a1 (val), u401 (ref)
            if a1.onTouchLongPress and not a1.isDisabled then
                local current = u401.current
                u401.current = true

                if current == false then
                    a1.onTouchLongPress()
                end
            end
        end,
        v11
    )
    local useCallback_3 = React.useCallback
    v11 = {a1.onActivated, a1.isDisabled}
    local v14 = useCallback_3(
        function() -- Line: 215; upvalues: u401 (ref), a1 (val)
            if u401.current then
                u401.current = false
                return
            end

            if a1.onActivated and not a1.isDisabled then
                a1.onActivated()
            end
        end,
        v11
    )
    local v15 = nil

    if FFlagLuaAppContinueSortInstantPlay then
        local useCallback_4 = React.useCallback
        local v16 = {a1.onMetadataActivated, a1.isDisabled}
        v15 = useCallback_4(
            function() -- Line: 229; upvalues: u401 (ref), a1 (val)
                if u401.current then
                    u401.current = false
                    return
                end

                if a1.onMetadataActivated and not a1.isDisabled then
                    a1.onMetadataActivated()
                end
            end,
            v16
        )
    end

    local isTouchPreferredInput = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        a1.isTouchPreferredInput and a1.onMetadataActivated ~= nil
    local createElement = React.createElement
    local v17 = {isZoomEnabled = isHovered, expansionOffsetX = Size_100 * 2, expansionOffsetTop = Size_100}
    local v18 = playButtonHeight + Size_300_2
    local v19 = v18
        + (if not a1.hidePlayButton then Size_100 else 0) / (a1.imageAspectRatio or 1)
        + Size_100
    v17.expansionOffsetBottom = v19
        + (if not a1.hideMetadata then
            0
        else
            if not a1.footerMetadata then 0 else v6.metadataHeight)
    v17.reducedMotion = a1.reducedMotion
    local v20 = {}
    v19 = isHovered
        and React.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                ZIndex = -1,
                Position = UDim2.new(0.5, 0, 0.5, 2),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, hoverPadding + 18, 1, hoverPadding + 20),
                Image = Images["component_assets/dropshadow_56_8"],
                ImageColor3 = v2.Color.Common.Shadow.Color3,
                ImageTransparency = v2.Color.Common.Shadow.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(35, 35, 37, 37),
            }
        )
        or nil
    v20.HoverShadow = v19
    local createElement_3 = React.createElement
    v18 = {
        SelectionOrder = a1.SelectionOrder,
        ref = a1.forwardRef,
        Size = Size,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        SelectionImageObject = v8,
        Active = not a1.isDisabled,
        [React.Change.GuiState] = v12,
        [React.Event.Activated] = v14,
    }
    v18[React.Event.SelectionGained] = a1.onSelectionGained
    v18[React.Event.SelectionLost] = a1.onSelectionLost
    v18[React.Event.TouchLongPress] = v13
    v18.ClipsDescendants = false
    v18.Text = ""
    v18.BackgroundTransparency = Transparency
    v18.BackgroundColor3 = Color3
    v18.AutoButtonColor = false
    v18.Selectable = a1.Selectable
    v18[React.Tag] = "data-testid=--game-tile"
    local v21 = {}
    local v22 = isHovered
        and React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, hoverPadding),
                PaddingTop = UDim.new(0, hoverPadding),
                PaddingRight = UDim.new(0, hoverPadding),
                PaddingBottom = UDim.new(0, hoverPadding),
            }
        )
        or nil
    v21.UIPadding = v22
    v21.UICorner = React.createElement(
        "UICorner",
        {
            CornerRadius = if not FFlagLuaAppMigrateGameTileHoverFixes then
                v7 + UDim.new(0, hoverPadding)
            else
                if not a1.isUnifiedGameTile then v7 + UDim.new(0, hoverPadding) else v7,
        }
    )
    v21.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local createElement_7 = React.createElement
    local v23 = {}
    local v24 = if not FFlagLuaAppHomePageFirstImageLoadObserver then nil else "observed-image"
    v23[React.Tag] = v24
    v23.BackgroundTransparency = 1
    v23.Size = UDim2.new(1, 0, 1, 0)
    v23.LayoutOrder = 1
    v23.ZIndex = -1
    local v25 = {}

    if not a1.thumbnailComponent then
        local createElement_8 = React.createElement
        local v26 = {
            BackgroundTransparency = 1,
            showFailedStateWhenLoadingFailed = true,
            useShimmerAnimationWhileLoading = true,
            ZIndex = -2,
            Image = a1.image,
        }
        v26.Size = UDim2.new(1, 0, 1, if not a1.isContained then 0 else if isUnifiedGameTile then 0 else Medium)
        v26.cornerRadius = v7
        v26.ScaleType = if not a1.isContained then
            nil
        else
            if isUnifiedGameTile then nil else Enum.ScaleType.Tile
        v26.TileSize = if not a1.isContained then
            nil
        else
            if isUnifiedGameTile then nil else UDim2.new(1, 0, 1, -Medium)
        thumbnailComponent = createElement_8(LoadableImage, v26)
    else
        thumbnailComponent = a1.thumbnailComponent
    end

    v25.Thumbnail = thumbnailComponent
    v25.ContainedBackgroundTop = if not a1.isContained or isUnifiedGameTile then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                ZIndex = -1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, v10 - Medium),
                Position = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = Color3,
            }
        )
    v25.UIAspectRatioConstraint = React.createElement(
        "UIAspectRatioConstraint",
        {AspectRatio = a1.imageAspectRatio or 1}
    )
    v25.ThumbnailOverlay = a1.thumbnailOverlay
    v25.OverflowMenu = a1.overflowMenu
    v21.ThumbnailFrame = createElement_7("Frame", v23, v25)
    local createElement_11 = React.createElement
    v25 = {Size = UDim2.new(1, 0, 0, v10), LayoutOrder = 2}
    v25.BackgroundTransparency = if not a1.isContained then 1 else 0
    v25.BackgroundColor3 = Color3
    v25.BorderSizePixel = 0
    v25.Active = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        if not isTouchPreferredInput then nil else not a1.isDisabled
    local v27 = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        if not isTouchPreferredInput then nil else v12
    v25[React.Change.GuiState] = v27
    v27 = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        if not isTouchPreferredInput then nil else v15
    v25[React.Event.TouchTap] = v27
    v27 = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        if not isTouchPreferredInput then nil else v13
    v25[React.Event.TouchLongPress] = v27
    v24 = {
        UICorner = if not a1.isContained then nil else React.createElement(
            "UICorner",
            {CornerRadius = v7}
        ),
    }
    local createElement_13 = React.createElement
    local v28 = {Button = a1.rightCornerButton}
    v28.Padding = UDim.new(0, if not a1.isContained then v2.Size.Size_300 else 0)
    local createElement_14 = React.createElement
    local Fragment = React.Fragment
    local v29 = {}

    if not a1.title then
        v1 = nil
    else
        local createElement_15 = React.createElement
        local v30 = {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Position = UDim2.new(0, Size_300, 0, footerTopPadding),
        }
        v30.Size = UDim2.new(1, -2 * Size_300, 0, titleHeight)
        v30.Text = a1.title
        v30.FontFace = normalizeFontFace(TitleMedium.Font)
        v30.TextSize = FontSize
        v30.TextTransparency = Emphasis.Transparency
        v30.TextColor3 = Emphasis.Color3
        v30.TextWrapped = if not v3 then
            false
        else
            if not a1.isUnifiedGameTile then false else v3 > 1
        v30.TextTruncate = Enum.TextTruncate.SplitWord
        v30.TextXAlignment = Enum.TextXAlignment.Left
        v30.TextYAlignment = if not a1.isUnifiedGameTile then
            Enum.TextYAlignment.Center
        else
            Enum.TextYAlignment.Top
        v1 = createElement_15("TextLabel", v30) or nil
    end

    v29.Title = v1
    local footerMetadata = a1.footerMetadata
        and React.createElement(
            "Frame",
            {
                ClipsDescendants = false,
                BackgroundTransparency = 1,
                LayoutOrder = 5,
                Position = UDim2.new(0, Size_300, 0, titleHeight + footerTopPadding + paddingAboveMetadata),
                Size = UDim2.new(v9, UDim.new(0, v6.metadataHeight)),
            },
            {MetadataContent = a1.footerMetadata}
        )
    v29.Metadata = footerMetadata
    local extraFooterContent = a1.extraFooterContent
        and a1.extraFooterSpace
            and React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -Size_300 * 2, 0, a1.extraFooterSpace),
                    Position = UDim2.new(0, Size_300, 0, titleHeight + footerTopPadding + paddingAboveMetadata + v6.metadataHeight),
                },
                {a1.extraFooterContent}
            )
    v29.ExtraContent = extraFooterContent
    v28.Content = createElement_14(Fragment, nil, v29)
    v24.TextWrapper = createElement_13(RightAlignedButtonWrapper, v28)
    v21.BottomContent = createElement_11("Frame", v25, v24) or nil
    v22 = isHovered
        and React.createElement(
            "Frame",
            {
                LayoutOrder = 6,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, Size_300_2),
            }
        )
        or nil
    v21.PaddingAboveActionRow = v22
    v22 = isHovered
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 7,
                Size = UDim2.new(1, 0, 0, playButtonHeight),
            },
            {Content = a1.hoverActionRow}
        )
        or nil
    v21.ActionRow = v22
    v20.GameTileContent = createElement_3("TextButton", v18, v21)

    return (createElement(ZoomAnimatedFrame, v17, v20))
end
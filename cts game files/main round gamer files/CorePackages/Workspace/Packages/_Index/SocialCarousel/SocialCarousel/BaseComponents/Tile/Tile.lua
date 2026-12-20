-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.BaseComponents.Tile.Tile
-- Decompile time: 13.30 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local React = require(Parent.React)
local Enums = Foundation.Enums
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local Radius = Foundation.Enums.Radius
local FFlagSocialCarouselShowLoadingSkeleton = require(SocialCarousel.Flags.FFlagSocialCarouselShowLoadingSkeleton)
local FFlagSocialCarouselUnselectableSkeleton = require(SocialCarousel.Flags.FFlagSocialCarouselUnselectableSkeleton)
local FFlagSocialCarouselXSmallTileText = require(SocialCarousel.Flags.FFlagSocialCarouselXSmallTileText)
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)
local useXSmallTileTypography = require(SocialCarousel.Hooks.useXSmallTileTypography)
local FIntSocalCarouselMaxNewRequestsCount = require(SocialCarousel.Flags.FIntSocalCarouselMaxNewRequestsCount)

return function(a1)
    -- Line: 52
    -- upvalues: React (val), useTokens (val), FFlagSocialCarouselXXSmallTiles (val)
    -- upvalues: FFlagSocialCarouselXSmallTileText (val), useXSmallTileTypography (val)
    -- upvalues: FFlagSocialCarouselShowLoadingSkeleton (val), GetTextSize (val), View (val), Image (val), Enums (val)
    -- upvalues: Text (val), StatusIndicator (val), StatusIndicatorVariant (val)
    -- upvalues: FIntSocalCarouselMaxNewRequestsCount (val), FFlagSocialCarouselUnselectableSkeleton (val)
    -- upvalues: Skeleton (val), Radius (val), Icon (val), IconSize (val)
    -- types: a1: table
    local u43, v1, v2, v3, v4, v5
    local tileRef = a1.tileRef

    if not tileRef then
        tileRef = React.useRef(nil)
    end

    local v6 = useTokens()
    local v7 = nil
    local v8 = nil
    local u32 = nil
    local v9 = nil

    if FFlagSocialCarouselXXSmallTiles then
        local u17, u31
        v4, u17 = React.useBinding(0)
        v7 = v4
        local useCallback = React.useCallback
        local v10 = {a1.iconScale}
        v8 = useCallback(
            function(a1_2) -- Line: 62; upvalues: u17 (val), a1 (val); types: a1_2: userdata
                u17(a1_2.AbsoluteSize.X * (a1.iconScale or 0))
            end,
            v10
        )
        v5, u31 = React.useBinding(0)
        u32 = v5
        v9 = React.useCallback(
            function(a1) -- Line: 67; upvalues: u31 (val); types: a1: userdata
                u31(a1.AbsoluteSize.X)
            end,
            {}
        )
    end

    v4, u43 = React.useState(false)
    v5 = if not FFlagSocialCarouselXSmallTileText then nil else useXSmallTileTypography()
    local title = if not v5 then v6.Typography.TitleSmall else v5.title
    local label = if not v5 then v6.Typography.LabelSmall else v5.label
    local isLoading = FFlagSocialCarouselShowLoadingSkeleton and a1.isLoading
    local u88 = React.useMemo(
        function() -- Line: 78; upvalues: a1 (val), GetTextSize (upval), title (val)
            if not a1.title then
                return Vector2.new(0, 0)
            end

            return GetTextSize(
                a1.title,
                title.FontSize,
                title.Font,
                Vector2.new(500, 500),
                {addTemporaryPadding = false}
            )
        end,
        {
            a1.title,
            if FFlagSocialCarouselXSmallTileText then
                title
            else
                if not FFlagSocialCarouselXXSmallTiles then nil else title,
        }
    )
    local useMemo_2 = React.useMemo
    local v11 = {a1.titleIcon, a1.presenceIconEnabled}
    local u97 = useMemo_2(
        function() -- Line: 97; upvalues: a1 (val), React (upval), View (upval), Image (upval)
            if not a1.presenceIconEnabled and not a1.titleIcon then
                return nil
            end

            if a1.presenceIconEnabled then
                return (React.createElement(
                    View,
                    {tag = "size-300-300 bg-system-success radius-circle", LayoutOrder = 1}
                ))
            end

            if a1.titleIcon then
                return (React.createElement(
                    Image,
                    {tag = "size-300-300 radius-circle", LayoutOrder = 1, Image = a1.titleIcon}
                ))
            end

            return nil
        end,
        v11
    )
    local useMemo_3 = React.useMemo
    local v12 = {}
    local titleOverhang = if not FFlagSocialCarouselXXSmallTiles then nil else a1.titleOverhang
    v12[1] = u88
    v12[2] = titleOverhang
    v12[3] = if not FFlagSocialCarouselXXSmallTiles then nil else u32
    v12[4] = if not FFlagSocialCarouselXXSmallTiles then nil else u97
    local v13 = useMemo_3(
        function()
            -- Line: 120
            -- upvalues: FFlagSocialCarouselXXSmallTiles (upval), u32 (ref), React (upval), u97 (val), a1 (val)
            -- upvalues: u88 (val), tileRef (val)
            if FFlagSocialCarouselXXSmallTiles and u32 then
                return React.createElement(
                    "UISizeConstraint",
                    {
                        MaxSize = u32:map(function(a1_2)
                            -- Line: 123
                            -- upvalues: u97 (upval), a1 (upval), u88 (upval)
                            -- types: a1_2: number
                            return Vector2.new(math.max(0, a1_2 - (if not u97 then 0 else 16) + 2 * (a1.titleOverhang or 0)), u88.Y)
                        end),
                    }
                )
            end

            if not tileRef.current then
                return nil
            end

            return (React.createElement(
                "UISizeConstraint",
                {
                    MaxSize = Vector2.new(if not u97 then tileRef.current.AbsoluteSize.X else tileRef.current.AbsoluteSize.X - 16, u88.Y),
                }
            ))
        end,
        v12
    )
    v11 = React.useCallback(
        function(a1) -- Line: 149; upvalues: u43 (val), Enums (upval)
            local v1 = true

            if a1 ~= Enums.ControlState.Hover then
                v1 = a1 == Enums.ControlState.Pressed
            end

            u43(v1)
        end,
        {}
    )
    local useMemo_4 = React.useMemo
    local v14 = {a1.subtitle, if not FFlagSocialCarouselXSmallTileText then nil else label}
    v12 = useMemo_4(
        function() -- Line: 153; upvalues: a1 (val), React (upval), Text (upval), label (val)
            if not a1.subtitle then
                return nil
            end

            return (React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y clip text-truncate-end",
                    LayoutOrder = 3,
                    fontStyle = label,
                    Text = a1.subtitle,
                }
            ))
        end,
        v14
    )
    local useMemo_5 = React.useMemo
    local v15 = {a1.badge}
    local v16 = useMemo_5(
        function()
            -- Line: 166
            -- upvalues: a1 (val), React (upval), StatusIndicator (upval), StatusIndicatorVariant (upval)
            -- upvalues: FIntSocalCarouselMaxNewRequestsCount (upval)
            if not a1.badge then
                return nil
            end

            return (React.createElement(
                StatusIndicator,
                {
                    Position = UDim2.new(0.9, 0, 0.1, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    variant = StatusIndicatorVariant.Emphasis,
                    value = tonumber(a1.badge),
                    max = FIntSocalCarouselMaxNewRequestsCount,
                }
            ))
        end,
        v15
    )
    local createElement = React.createElement
    local v17 = {
        tag = "auto-none",
        testId = a1.testId,
        Size = a1.itemSize,
        LayoutOrder = a1.index,
        ref = tileRef,
        onAbsoluteSizeChanged = v9,
        onStateChanged = v11,
    }
    v17.onActivated = if not isLoading then a1.onActivated else nil
    local v18 = {affordance = Enums.StateLayerAffordance.None}
    v17.stateLayer = v18

    if not FFlagSocialCarouselUnselectableSkeleton then
        if isLoading or not a1.selectionOrder then
            v18 = nil
        else
            v18 = {SelectionOrder = a1.selectionOrder}
            v18.Selectable = if a1.selectable == nil then true else a1.selectable
        end
    elseif isLoading then
        v18 = {Selectable = false}
    elseif isLoading or not a1.selectionOrder then
        v18 = nil
    else
        v18 = {SelectionOrder = a1.selectionOrder}
        v18.Selectable = if a1.selectable == nil then true else a1.selectable
    end

    v17.selection = v18
    v18 = {}
    local createElement_2 = React.createElement
    local v19 = {}

    if not isLoading then
        local createElement_5 = React.createElement
        local v20 = {LayoutOrder = 1, Image = a1.image}
        v2 = {
            ["size-full"] = true,
            ["aspect-1-1"] = true,
            ["bg-shift-300"] = not v4 and not a1.altBackground,
            ["bg-system-neutral"] = not v4 and a1.altBackground,
            ["radius-circle"] = true,
        }
        v3 = v4 and not a1.altBackground
        v2["bg-shift-400"] = v3
        v2["bg-system-contrast"] = v4 and a1.altBackground
        v2["align-x-center"] = true
        v2["align-y-center"] = true
        v2.row = true
        v20.tag = v2
        v20.onAbsoluteSizeChanged = if not FFlagSocialCarouselXXSmallTiles then
            nil
        else
            if not a1.iconScale then nil else v8
        v2 = {}

        if not a1.icon then
            v3 = nil
        else
            local createElement_6 = React.createElement
            local v21 = {name = a1.icon}
            v21.size = if not FFlagSocialCarouselXXSmallTiles then
                IconSize.Large
            else
                if not a1.iconScale then IconSize.Large else v7
            v21.variant = if not FFlagSocialCarouselXXSmallTiles then nil else a1.iconVariant
            v3 = createElement_6(Icon, v21)
        end

        v2.Icon = v3
        v1 = createElement_5(Image, v20, v2)
    else
        v1 = React.createElement(
            View,
            {tag = "size-full aspect-1-1", LayoutOrder = 1},
            {
                AvatarSkeleton = React.createElement(
                    Skeleton,
                    {tag = "size-full", radius = Radius.Circle}
                ),
            }
        )
    end

    v19.Image = v1
    local createElement_7 = React.createElement
    v2 = {}
    v2.TitleIcon = if not isLoading then u97 else nil
    v3 = if not a1.title or isLoading then
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 16),
                radius = if not isLoading then nil else Radius.Small,
            }
        )
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-align-x-left clip text-truncate-end",
                LayoutOrder = 2,
                fontStyle = title,
                Text = a1.title,
            },
            {UISizeConstraint = v13}
        )
    v2.Title = v3
    v19.TextContainer = createElement_7(
        View,
        {tag = "size-full-0 row auto-y gap-xsmall align-x-center align-y-center", LayoutOrder = 2},
        v2
    )
    v19.Subtitle = if not isLoading then v12 else nil
    v18.Content = createElement_2(
        View,
        {tag = "size-full col align-x-center gap-small"},
        v19
    )
    v18.Badge = if not isLoading then v16 else nil

    return (createElement(View, v17, v18))
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar.Components.AppHeaderBarComponent
-- Decompile time: 23.59 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local HeaderBar = UIBlox.App.Bar.HeaderBar
local UtilityActionIcon = UIBlox.App.Button.UtilityActionIcon
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local u40 = game:DefineFastFlag("AppHeaderBarUseSizeFull", false)
local FFlagEnableClassicThemeHeaderBackground = SharedFlags.FFlagEnableClassicThemeHeaderBackground
local AppHeaderBarClassicThemeBackground = if not FFlagEnableClassicThemeHeaderBackground then
    nil
else
    require(script.Parent.AppHeaderBarClassicThemeBackground)
local useClassicThemeHeaderBackgroundConfig = if not FFlagEnableClassicThemeHeaderBackground then
    nil
else
    require(script.Parent.Parent.Hooks.useClassicThemeHeaderBackgroundConfig)

require(Parent_2.Types)

local u62 = {
    automaticHeight = false,
    hasDivider = false,
    onMedia = false,
    isTitleCentered = false,
    enableHeaderImageBackground = if not FFlagEnableClassicThemeHeaderBackground then nil else false,
}
u62.utilitiesGap = UDim.new(0, 0)

local function BarTitle(a1)
    -- Line: 49
    -- upvalues: useStyle (val), React (val), GetTextSize (val), normalizeFontFace (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), Cryo (val)
    -- types: a1: table
    local Tokens = useStyle().Tokens
    local layoutOrder = a1.layoutOrder
    local title = a1.title
    local titleFont = a1.titleFont

    if not titleFont then
        titleFont = Tokens.Typography.HeadingLarge
    end

    local White_100 = if not a1.onMedia then
        Tokens.Color.Content.Emphasis
    else
        Tokens.Color.Extended.White.White_100
    local useMemo = React.useMemo
    local v1 = {title, titleFont.FontSize, titleFont.Font, Tokens}
    local v2 = useMemo(
        function() -- Line: 59; upvalues: GetTextSize (upval), title (val), titleFont (val), Tokens (val)
            local v1 = Vector2.new((1 / 0), (1 / 0))
            local v2 = GetTextSize(
                title,
                titleFont.FontSize,
                titleFont.Font,
                v1,
                {addTemporaryPadding = false}
            )

            return UDim2.fromOffset(v2.X + 2, v2.Y + Tokens.Size.Size_50 * 2)
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {
        LayoutOrder = layoutOrder,
        Size = v2,
        BackgroundTransparency = 1,
        Text = title,
        FontFace = normalizeFontFace(titleFont.Font),
        TextSize = titleFont.FontSize,
        LineHeight = titleFont.LineHeight,
        TextColor3 = White_100.Color3,
        TextTransparency = White_100.Transparency,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
    }
    local Tag = React.Tag
    v3[Tag] = if not FFlagLuaAppAddTestIdsForArrow or not a1.testId then
        nil
    else
        ("data-testid=--%*"):format(a1.testId)

    return createElement(
        "TextLabel",
        v3,
        Cryo.Dictionary.join(
            a1.children or {},
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, Tokens.Size.Size_50),
                        PaddingBottom = UDim.new(0, Tokens.Size.Size_50),
                    }
                ),
            }
        )
    )
end

local function useRenderLeft(a1) -- Line: 94; upvalues: React (val), BarTitle (val)
    local renderNavigation = a1.renderNavigation
    local title = a1.title
    local titleTestId = a1.titleTestId
    local onMedia = a1.onMedia
    local titleFontStyle = a1.titleFontStyle
    local isTitleCentered = a1.isTitleCentered
    local groupTransparencyLeft = a1.groupTransparencyLeft

    return React.useCallback(
        function(a1)
            -- Line: 103
            -- upvalues: React (upval), groupTransparencyLeft (val), renderNavigation (val), title (val)
            -- upvalues: isTitleCentered (val), BarTitle (upval), titleFontStyle (val), onMedia (val), titleTestId (val)
            local v1
            local createElement = React.createElement
            local v2 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                GroupTransparency = if not groupTransparencyLeft then nil else groupTransparencyLeft.transparency,
            }
            v2.ref = if not groupTransparencyLeft then nil else groupTransparencyLeft.guiObjectRef
            v2.AutomaticSize = Enum.AutomaticSize.XY
            local v3 = {
                ListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            v3.Navigation = if not renderNavigation then nil else renderNavigation({layoutOrder = 1})

            if not title or isTitleCentered then
                v1 = nil
            else
                local createElement_3 = React.createElement
                local children = if not a1 then nil else a1.children
                v1 = createElement_3(
                    BarTitle,
                    {
                        layoutOrder = 2,
                        title = title,
                        titleFont = titleFontStyle,
                        onMedia = onMedia,
                        testId = titleTestId,
                    },
                    children
                )
            end

            v3.Title = v1

            return createElement(if not groupTransparencyLeft then "Frame" else "CanvasGroup", v2, v3)
        end,
        {
            renderNavigation,
            title,
            titleTestId,
            titleFontStyle,
            groupTransparencyLeft,
            onMedia,
            isTitleCentered,
        }
    )
end

local function useRenderCenter(a1) -- Line: 135; upvalues: React (val), u40 (val), BarTitle (val)
    local renderCenter = a1.renderCenter
    local title = a1.title
    local titleTestId = a1.titleTestId
    local onMedia = a1.onMedia
    local titleFontStyle = a1.titleFontStyle
    local isTitleCentered = a1.isTitleCentered
    local groupTransparencyCenter = a1.groupTransparencyCenter

    return React.useCallback(
        function()
            -- Line: 144
            -- upvalues: renderCenter (val), React (upval), groupTransparencyCenter (val), u40 (upval), title (val)
            -- upvalues: isTitleCentered (val), BarTitle (upval), titleFontStyle (val), onMedia (val), titleTestId (val)
            if renderCenter then
                return React.createElement(
                    if not groupTransparencyCenter then "Frame" else "CanvasGroup",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        GroupTransparency = if not groupTransparencyCenter then nil else groupTransparencyCenter.transparency,
                        ref = if not groupTransparencyCenter then nil else groupTransparencyCenter.guiObjectRef,
                        Size = if not u40 then nil else UDim2.fromScale(1, 1),
                        AutomaticSize = if not u40 then Enum.AutomaticSize.XY else nil,
                    },
                    {CenterContent = renderCenter()}
                )
            end

            if title and isTitleCentered then
                return React.createElement(
                    BarTitle,
                    {
                        title = title,
                        titleFont = titleFontStyle,
                        onMedia = onMedia,
                        testId = titleTestId,
                    }
                )
            end

            return nil
        end,
        {
            renderCenter,
            title,
            titleTestId,
            titleFontStyle,
            isTitleCentered,
            onMedia,
            groupTransparencyCenter,
        }
    )
end

local function useRenderRight(a1) -- Line: 169; upvalues: React (val), UtilityActionIcon (val)
    local renderUserInfo = a1.renderUserInfo
    local avatarActionIcon = a1.avatarActionIcon
    local searchActionIcon = a1.searchActionIcon
    local renderUtilities = a1.renderUtilities
    local utilitiesGap = a1.utilitiesGap
    local groupTransparencyRight = a1.groupTransparencyRight

    return React.useCallback(
        function()
            -- Line: 178
            -- upvalues: React (upval), groupTransparencyRight (val), utilitiesGap (val), renderUserInfo (val)
            -- upvalues: avatarActionIcon (val), UtilityActionIcon (upval), searchActionIcon (val)
            -- upvalues: renderUtilities (val)
            return React.createElement(
                if not groupTransparencyRight then "Frame" else "CanvasGroup",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(0, 1),
                    GroupTransparency = if not groupTransparencyRight then nil else groupTransparencyRight.transparency,
                    ref = if not groupTransparencyRight then nil else groupTransparencyRight.guiObjectRef,
                    AutomaticSize = Enum.AutomaticSize.X,
                },
                {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = utilitiesGap,
                        }
                    ),
                    UserInfo = if not renderUserInfo then
                        nil
                    else
                        renderUserInfo({layoutOrder = 1, itemsGap = utilitiesGap}),
                    Avatar = if not avatarActionIcon then
                        nil
                    else
                        React.createElement(
                            UtilityActionIcon,
                            {
                                layoutOrder = 2,
                                icon = avatarActionIcon.icon,
                                iconColor = {},
                                onActivated = avatarActionIcon.onActivated,
                            }
                        ),
                    SearchIcon = if not searchActionIcon then
                        nil
                    else
                        React.createElement(
                            UtilityActionIcon,
                            {
                                layoutOrder = 3,
                                icon = searchActionIcon.icon,
                                onActivated = searchActionIcon.onActivated,
                            }
                        ),
                    Utilities = if not renderUtilities then
                        nil
                    else
                        renderUtilities({layoutOrder = 4, itemsGap = utilitiesGap}),
                }
            )
        end,
        {
            renderUserInfo,
            avatarActionIcon,
            searchActionIcon,
            renderUtilities,
            utilitiesGap,
            groupTransparencyRight,
        }
    )
end

local function shouldRenderRight(a1) -- Line: 226
    local renderUserInfo = a1.renderUserInfo
    local avatarActionIcon = a1.avatarActionIcon
    local searchActionIcon = a1.searchActionIcon
    local renderUtilities = a1.renderUtilities

    if not renderUserInfo and not avatarActionIcon and not searchActionIcon and not renderUtilities then
        return false
    end

    return true
end

return function(a1)
    -- Line: 238
    -- upvalues: Cryo (val), u62 (val), useRenderLeft (val), useRenderCenter (val), useRenderRight (val)
    -- upvalues: FFlagEnableClassicThemeHeaderBackground (val), useClassicThemeHeaderBackgroundConfig (val), React (val)
    -- upvalues: AppHeaderBarClassicThemeBackground (val), HeaderBar (val)
    local v1 = Cryo.Dictionary.join(u62, a1)
    local barHeight = v1.barHeight
    local zIndex = v1.zIndex
    local automaticHeight = v1.automaticHeight
    local groupTransparency = v1.groupTransparency
    local backgroundStyle = v1.backgroundStyle
    local hasDivider = v1.hasDivider
    local onMedia = v1.onMedia
    local onHeaderActivated = v1.onHeaderActivated
    local paddingLeft = v1.paddingLeft
    local paddingTop = v1.paddingTop
    local paddingRight = v1.paddingRight
    local paddingBottom = v1.paddingBottom
    local tag = v1.tag
    local v2 = useRenderLeft(v1)
    local v3 = useRenderCenter(v1)
    local v4 = useRenderRight(v1)
    local renderUserInfo = v1.renderUserInfo
    local avatarActionIcon = v1.avatarActionIcon
    local searchActionIcon = v1.searchActionIcon
    local renderUtilities = v1.renderUtilities
    local v5 = if not FFlagEnableClassicThemeHeaderBackground then
        nil
    else
        useClassicThemeHeaderBackgroundConfig()
    local enableHeaderImageBackground = FFlagEnableClassicThemeHeaderBackground
        and v1.enableHeaderImageBackground and v5 ~= nil
    local v6 = nil
    local u54 = nil

    if FFlagEnableClassicThemeHeaderBackground then
        u54 = React.useRef(nil)
        local guiObjectRef = if not groupTransparency then nil else groupTransparency.guiObjectRef
        local v7 = {guiObjectRef}
        v6 = React.useCallback(
            function(a1) -- Line: 274; upvalues: u54 (ref), guiObjectRef (val); types: a1: userdata?
                u54.current = a1

                if type(guiObjectRef) == "function" then
                    guiObjectRef(a1)
                    return
                end

                if guiObjectRef then
                    guiObjectRef.current = a1
                end
            end,
            v7
        )
    end

    return (React.createElement(
        if not groupTransparency then "Frame" else "CanvasGroup",
        {
            Size = UDim2.fromScale(1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            GroupTransparency = if not groupTransparency then nil else groupTransparency.transparency,
            ref = if not FFlagEnableClassicThemeHeaderBackground then
                if not groupTransparency then nil else groupTransparency.guiObjectRef
            else
                v6,
            AutomaticSize = Enum.AutomaticSize.Y,
            [React.Tag] = tag,
        },
        {
            HeaderImageBackground = if not enableHeaderImageBackground then
                nil
            else
                React.createElement(
                    AppHeaderBarClassicThemeBackground,
                    {config = v5, containerRef = u54}
                ),
            Bar = React.createElement(
                HeaderBar,
                {
                    barHeight = barHeight,
                    renderLeft = v2,
                    renderCenter = v3,
                    renderRight = if not (if renderUserInfo then
                        true
                    else
                        if avatarActionIcon then
                            true
                        else
                            if searchActionIcon then true else not not renderUtilities) then
                        nil
                    else
                        v4,
                    onHeaderActivated = onHeaderActivated,
                    backgroundStyle = backgroundStyle,
                    backgroundTransparency = if not enableHeaderImageBackground then nil else 1,
                    isOnMedia = onMedia,
                    automaticHeight = automaticHeight,
                    paddingLeft = paddingLeft,
                    paddingTop = paddingTop,
                    paddingRight = paddingRight,
                    paddingBottom = paddingBottom,
                    zIndex = zIndex,
                    hasDivider = hasDivider,
                }
            ),
        }
    ))
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformViewAdaptor.ProfileFullView
-- Decompile time: 19.41 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local FullscreenPageWithSafeArea = (require(Parent.AppBlox)).FullscreenPageWithSafeArea
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useIsMeTab = require(ProfilePlatform.Hooks.useIsMeTab)
local Constants = require(ProfilePlatform.Common.Constants)
local VisibilityControl = (require(Parent.AppNavBar)).VisibilityControl
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagProfilePlatformMeTabScrollAway = require(ProfilePlatform.Flags.FFlagProfilePlatformMeTabScrollAway)
local View = Foundation.View
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local useStyle = UIBlox.Core.Style.useStyle

return function(a1)
    -- Line: 48
    -- upvalues: useStyle (val), useProfileFormFactor (val), Enums (val), FFlagAXEnableProfileTab (val)
    -- upvalues: useProfileWrapperContext (val), useIsMeTab (val), useProfileJsonComponent (val), Constants (val)
    -- upvalues: React (val), FFlagProfilePlatformMeTabScrollAway (val), VisibilityControl (val), UserInputService (val)
    -- upvalues: View (val), IconButton (val), IconSize (val), FullscreenPageWithSafeArea (val)
    -- types: a1: table
    local Theme = useStyle().Theme
    local v1 = useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local v2 = if not FFlagAXEnableProfileTab then nil else useProfileWrapperContext()
    local v3 = if not FFlagAXEnableProfileTab then nil else v2.forceFullView == true
    local v4 = if not FFlagAXEnableProfileTab then nil else useIsMeTab()
    local v5 = if not v1 then 16 else 36
    local v6 = if not v1 then 16 else 24
    local v7 = useProfileJsonComponent(Enums.Components.CoverPhoto) or {}
    local v8 = if not v3 then
        if v7.coverPhotoId == nil then 56 else -Constants.PAGE_PADDING
    else
        0
    local v9, u69 = React.useState(0)
    local v10 = v9 > 50
    local u77 = if not FFlagProfilePlatformMeTabScrollAway then nil else v3
    local u83 = if not FFlagProfilePlatformMeTabScrollAway then nil else React.useRef(false)
    local u89 = if not FFlagProfilePlatformMeTabScrollAway then nil else React.useRef(0)
    local v11 = {if not FFlagProfilePlatformMeTabScrollAway then nil else u77}
    local v12 = React.useCallback(
        function(a1) -- Line: 93; upvalues: u69 (val), u77 (val), u83 (val), u89 (val), VisibilityControl (upval)
            local CanvasPosition = a1.CanvasPosition
            u69((math.abs(CanvasPosition.Y)))

            if u77 then
                if u83.current then
                    local v1 = CanvasPosition.Y - u89.current

                    if v1 ~= 0 then
                        VisibilityControl.onTouchMoved(-v1)
                    end
                end

                u89.current = CanvasPosition.Y
            end
        end,
        v11
    )

    if FFlagProfilePlatformMeTabScrollAway then
        local v13 = {u77}
        React.useEffect(
            function()
                -- Line: 116
                -- upvalues: u77 (val), UserInputService (upval), u83 (val), VisibilityControl (upval)
                if not u77 then
                    return function() -- Line: 118
                    end
                end

                local u7 = UserInputService.TouchStarted:Connect(function() -- Line: 120; upvalues: u83 (upval)
                    u83.current = true
                end)
                local u13 = UserInputService.TouchEnded:Connect(function()
                    -- Line: 123
                    -- upvalues: u83 (upval), VisibilityControl (upval)
                    u83.current = false
                    VisibilityControl.onTouchEnded()
                end)

                return function() -- Line: 127; upvalues: u7 (val), u13 (val), VisibilityControl (upval)
                    u7:Disconnect()
                    u13:Disconnect()
                    VisibilityControl.show()
                end
            end,
            v13
        )
    end

    local v14 = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 1000,
            Size = UDim2.new(1, 0, 0, 56),
            Position = UDim2.fromOffset(0, 0),
            BackgroundColor3 = Theme.BackgroundDefault.Color,
            BackgroundTransparency = if not v10 then 1 else 0.1,
        },
        {
            DropShadow = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 2),
                    Position = UDim2.new(0, 0, 1, 0),
                    BackgroundColor3 = Theme.DropShadow.Color,
                    BackgroundTransparency = if not v10 then 1 else Theme.DropShadow.Transparency,
                }
            ),
            HeaderContent = React.createElement(
                View,
                {tag = "padding-medium", Size = UDim2.fromScale(1, 1)},
                {
                    CloseButton = React.createElement(
                        IconButton,
                        {
                            icon = "icons/navigation/close",
                            backgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.new(0, 0, 0.5, 0),
                            iconSize = IconSize.Medium,
                            onActivated = a1.navigateBack,
                        }
                    ),
                }
            ),
        }
    )
    local createElement_5 = React.createElement
    local v15 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, if not v1 then 1 else 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0, 0, 0, v8),
    }
    local v16 = {
        UIListLayout = if not v1 then
            nil
        else
            React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 0),
                }
            ),
    }
    local createElement_7 = React.createElement
    local v17 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, if not v1 then 1 else 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v17.LayoutOrder = if not v1 then nil else 1
    local v18 = {
        UISizeConstraint = if not v1 then
            nil
        else
            React.createElement(
                "UISizeConstraint",
                {
                    MaxSize = Vector2.new(if not v1 then (1 / 0) else if not FFlagAXEnableProfileTab then 1018 else if v4 then (1 / 0) else 1018, (1 / 0)),
                }
            ),
    }
    local createElement_9 = React.createElement
    local v19 = {
        PaddingLeft = if not FFlagAXEnableProfileTab then
            if not v1 then nil else UDim.new(0, v5)
        else
            if not v4 then if not v1 then nil else UDim.new(0, v5) else nil,
    }
    v19.PaddingRight = if not FFlagAXEnableProfileTab then
        if not v1 then nil else UDim.new(0, v5)
    else
        if not v4 then if not v1 then nil else UDim.new(0, v5) else nil
    v19.PaddingTop = if not FFlagAXEnableProfileTab then
        if not v1 then nil else UDim.new(0, v6)
    else
        if not v4 then if not v1 then nil else UDim.new(0, v6) else UDim.new(0, 24)
    v19.PaddingBottom = UDim.new(0, v6)
    v18.UIPadding = createElement_9("UIPadding", v19)
    v18.Content = a1.renderContent()
    v16.ConstrainedContent = createElement_7("Frame", v17, v18)
    v11 = createElement_5("Frame", v15, v16)
    local createElement_10 = React.createElement
    v16 = {includeStatusBar = if not FFlagAXEnableProfileTab then true else not v3}
    v16.useFullScalePage = FFlagAXEnableProfileTab and v3 or nil
    v16.BackgroundColor3 = Theme.BackgroundDefault.Color
    v16.BackgroundTransparency = Theme.BackgroundDefault.Transparency
    local v20 = {
        ContentContainer = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromOffset(0, 0),
            },
            {
                ScrollingFrame = React.createElement(
                    "ScrollingFrame",
                    {
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromOffset(0, 0),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ScrollBarThickness = 0,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        CanvasSize = UDim2.new(1, 0, 0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        Selectable = false,
                        ElasticBehavior = Enum.ElasticBehavior.Never,
                        [React.Change.CanvasPosition] = v12,
                    },
                    {ContentFrame = v11}
                ),
            }
        ),
    }
    v20.StickyHeader = if not FFlagAXEnableProfileTab then v14 else if not v3 then v14 else nil

    return createElement_10(FullscreenPageWithSafeArea, v16, v20)
end
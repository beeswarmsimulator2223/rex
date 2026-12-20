-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileTopBar.ProfileTopBar
-- Decompile time: 8.56 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local Constants = require(ProfilePlatform.Common.Constants)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useInspectAvatarChromeFade = if not FFlagProfileInspectAvatarSlideIn then
    nil
else
    require(ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarChromeFade)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Divider = Foundation.Divider
local u60 = Images["icons/navigation/close"]
local u66 = Constants.USER_PROFILE_HEADER_HEIGHT + Constants.CTA_BUTTON_HEIGHT
    + Constants.PAGE_PADDING

return function(a1)
    -- Line: 40
    -- upvalues: useLastInputMode (val), useStyle (val), FFlagProfileInspectAvatarSlideIn (val)
    -- upvalues: useProfileWrapperContext (val), useInspectAvatarChromeFade (val), useProfileScrollContext (val)
    -- upvalues: React (val), FFlagProfilePlatformNewProfileHeader (val), u66 (val), View (val), ImageSetLabel (val)
    -- upvalues: u60 (val), Divider (val)
    -- types: a1: table
    local v1
    local v2 = useLastInputMode() == "Focus"
    local v3 = useStyle()
    local v4 = nil

    if FFlagProfileInspectAvatarSlideIn then
        v4 = useInspectAvatarChromeFade((tostring((useProfileWrapperContext()).profileId)))
    end

    local v5 = useProfileScrollContext()
    local scrollY = if not v5 then 0 else v5.scrollY
    local useCallback = React.useCallback
    local v6 = {a1.navigateBack}
    local v7 = useCallback(
        function() -- Line: 54; upvalues: a1 (val)
            a1.navigateBack()
        end,
        v6
    )
    local v8 = if not FFlagProfilePlatformNewProfileHeader then 10 else nil
    local useMemo = React.useMemo
    local v9 = {a1.backgroundTransparency, scrollY}
    v6 = useMemo(
        function() -- Line: 60; upvalues: a1 (val), u66 (upval), scrollY (val)
            if a1.backgroundTransparency ~= nil then
                return a1.backgroundTransparency
            end

            local v1 = u66 - 50

            if scrollY < v1 then
                return 1
            end

            if u66 <= scrollY then
                return 0
            end

            return 1 - (scrollY - v1) / 50
        end,
        v9
    )
    local createElement = React.createElement
    local v10 = {}

    if v2 or a1.hideNavigationButton then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local v11 = {
            tag = "bg-over-media-0 radius-circle",
            AnchorPoint = if not FFlagProfilePlatformNewProfileHeader then nil else Vector2.new(0, 0.5),
        }
        local v12 = if not FFlagProfilePlatformNewProfileHeader then
            UDim2.new(0, 10, 0, v8)
        else
            UDim2.new(0, 10, 0.5, 0)
        v11.Position = v12
        v11.Size = UDim2.new(0, 36, 0, 36)
        v11.onActivated = v7
        v11.backgroundStyle = {Transparency = 1 - v6}
        v1 = createElement_2(
            View,
            v11,
            {
                InnerButton = React.createElement(
                    "ImageButton",
                    {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        [React.Event.Activated] = v7,
                    },
                    {
                        CloseButtonImage = React.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, 24, 0, 24),
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Image = u60,
                                ImageColor3 = v3.Theme.IconEmphasis.Color,
                                ImageTransparency = v3.Theme.IconEmphasis.Transparency,
                            }
                        ),
                    }
                ),
            }
        )
    end

    v10.LeftNavigationButton = v1
    v10.BottomDivider = React.createElement(
        Divider,
        {
            Position = UDim2.new(0, 0, 1, -1),
            Size = UDim2.new(1, 0, 0, 1),
            Visible = v6 < 1,
        }
    )
    local v13 = createElement(
        View,
        {
            tag = "bg-surface-0 position-top-left size-full-full",
            ZIndex = 100,
            backgroundStyle = {Transparency = v6},
        },
        v10
    )

    if FFlagProfileInspectAvatarSlideIn and v4 then
        return React.createElement(
            View,
            {tag = "size-full", ZIndex = 100, GroupTransparency = v4},
            {TopBar = v13}
        )
    end

    return v13
end
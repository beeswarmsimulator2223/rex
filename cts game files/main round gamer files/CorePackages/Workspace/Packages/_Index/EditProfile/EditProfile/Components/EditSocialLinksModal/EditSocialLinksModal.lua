-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditSocialLinksModal.EditSocialLinksModal
-- Decompile time: 14.73 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local EditSocialNetworksItem = require(EditProfile.Components.EditSocialNetworksItem)
local DropdownMenu = UIBlox.App.Menu.DropdownMenu
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(EditProfile.Common.TextKeys)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useNavigationProps = (require(Parent.RobloxAppNavigation)).useNavigationProps
local Constants = require(EditProfile.Common.Constants)

require(EditProfile.Common.Types)

local SocialNetworksInEditProfileIXP = require(EditProfile.Flags.SocialNetworksInEditProfileIXP)
local FFlagEditProfileFixFocusNavigation = require(EditProfile.Flags.FFlagEditProfileFixFocusNavigation)
local FocusNavigatorWrapper = require(EditProfile.Utils.FocusNavigatorWrapper)

return function(a1)
    -- Line: 43
    -- upvalues: React (val), Constants (val), useLocalization (val), TextKeys (val), useNavigationProps (val)
    -- upvalues: SocialNetworksInEditProfileIXP (val), useStyle (val), useScreenSize (val)
    -- upvalues: FFlagEditProfileFixFocusNavigation (val), FocusNavigatorWrapper (val), VerticalScrollView (val)
    -- upvalues: InteractiveAlert (val), EditSocialNetworksItem (val), normalizeFontFace (val), DropdownMenu (val)
    -- upvalues: ButtonType (val)
    -- types: a1: table
    local u5, u6 = React.useState(a1.socialNetworks.facebook)
    local u11, u12 = React.useState(a1.socialNetworks.twitter)
    local u17, u18 = React.useState(a1.socialNetworks.youtube)
    local u23, u24 = React.useState(a1.socialNetworks.twitch)
    local u29, u30 = React.useState(a1.socialNetworks.guilded)
    local u34, u35 = React.useState(a1.socialNetworksVisbility)
    local v1, u40 = React.useState(0)
    local u45 = u34 == Constants.VisibilitySettings.NoOne
    local u86 = useLocalization({
        cancelButtonText = TextKeys.CancelButtonText,
        saveButtonText = TextKeys.SaveButtonText,
        socialNetworks = TextKeys.SocialNetworks,
        Facebook = TextKeys.Facebook,
        X = TextKeys.X,
        YouTube = TextKeys.YouTube,
        Twitch = TextKeys.Twitch,
        Guilded = TextKeys.Guilded,
        FacebookExample = TextKeys.FacebookExample,
        TwitterExample = TextKeys.TwitterExample,
        YouTubeExample = TextKeys.YouTubeExample,
        TwitchExample = TextKeys.TwitchExample,
        GuildedExample = TextKeys.GuildedExample,
        AllUsers = TextKeys.AllUsersDropDown,
        Friends = TextKeys.FriendsDropDown,
        NoOne = TextKeys.NoOneDropDown,
        FriendsFollowingAndFollowers = TextKeys.FriendsFollowingAndFollowersDropDown,
        FriendsAndFollowing = TextKeys.FriendsAndFollowingDropDown,
        VisibleTo = TextKeys.VisibleTo,
    })
    local u89 = useNavigationProps(function(a1, a2) -- Line: 73
        return {focusOn = a2.focusOn}
    end)
    local u93 = SocialNetworksInEditProfileIXP.useGetExperimentVariant({isExposureEnabled = true})
    local u95 = useStyle()
    local Font = u95.Font
    local Theme = u95.Theme
    local u101 = Font.BaseSize * Font.Body.RelativeSize
    local u103 = useScreenSize()

    local function onSave()
        -- Line: 87
        -- upvalues: a1 (val), u34 (val), u5 (val), u11 (val), u17 (val), u23 (val), u29 (val)
        a1.saveOnActivated(u34, u5, u11, u17, u23, u29)
    end

    local u117 = React.useCallback(
        function(a1) -- Line: 91; upvalues: u35 (val)
            u35(a1)
        end,
        {}
    )

    if not FFlagEditProfileFixFocusNavigation then
        return React.createElement(
            VerticalScrollView,
            {
                useAutomaticCanvasSize = true,
                canvasSizeY = UDim.new(),
                elasticBehavior = Enum.ElasticBehavior.Never,
            },
            {
                React.createElement(
                    InteractiveAlert,
                    {
                        title = u86.socialNetworks,
                        screenSize = u103,
                        anchorPoint = Vector2.new(0.5, 0),
                        position = UDim2.new(0.5, 0, 0, 30 + v1),
                        middleContent = function()
                            -- Line: 292
                            -- upvalues: React (upval), EditSocialNetworksItem (upval), u6 (val), u86 (val), u5 (val)
                            -- upvalues: u93 (val), SocialNetworksInEditProfileIXP (upval), u89 (val), u45 (val)
                            -- upvalues: u40 (val), u12 (val), u11 (val), u18 (val), u17 (val), u24 (val), u23 (val)
                            -- upvalues: u30 (val), u29 (val), normalizeFontFace (upval), u95 (val), u101 (val)
                            -- upvalues: Theme (val), DropdownMenu (upval), u34 (val), u117 (val), u103 (val)
                            -- upvalues: Constants (upval)
                            local createElement = React.createElement
                            local v1 = {
                                BackgroundTransparency = 1,
                                AutomaticSize = Enum.AutomaticSize.XY,
                            }
                            local v2 = {
                                UIListLayout = React.createElement(
                                    "UIListLayout",
                                    {
                                        FillDirection = Enum.FillDirection.Vertical,
                                        VerticalAlignment = Enum.VerticalAlignment.Center,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                    }
                                ),
                            }
                            local createElement_3 = React.createElement
                            local v3 = {
                                textChanged = u6,
                                networkTitle = u86.Facebook,
                                initialText = u5,
                                placeholderText = u86.FacebookExample,
                                layoutOrder = if u93 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                    2
                                else
                                    1,
                                focusOn = u89.focusOn == 1,
                                isVisibilityNoOne = u45,
                                setKeyboardOffset = u40,
                            }
                            v2.Facebook = createElement_3(EditSocialNetworksItem, v3)
                            local createElement_4 = React.createElement
                            v3 = {
                                textChanged = u12,
                                networkTitle = u86.X,
                                initialText = u11,
                                placeholderText = u86.TwitterExample,
                                layoutOrder = if u93 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                    3
                                else
                                    2,
                                focusOn = u89.focusOn == 2,
                                isVisibilityNoOne = u45,
                                setKeyboardOffset = u40,
                            }
                            v2.Twitter = createElement_4(EditSocialNetworksItem, v3)
                            local createElement_5 = React.createElement
                            v3 = {
                                textChanged = u18,
                                networkTitle = u86.YouTube,
                                initialText = u17,
                                placeholderText = u86.YouTubeExample,
                                layoutOrder = if u93 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                    4
                                else
                                    3,
                                focusOn = u89.focusOn == 3,
                                isVisibilityNoOne = u45,
                                setKeyboardOffset = u40,
                            }
                            v2.YouTube = createElement_5(EditSocialNetworksItem, v3)
                            local createElement_6 = React.createElement
                            v3 = {
                                textChanged = u24,
                                networkTitle = u86.Twitch,
                                initialText = u23,
                                placeholderText = u86.TwitchExample,
                                layoutOrder = if u93 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                    5
                                else
                                    4,
                                focusOn = u89.focusOn == 4,
                                isVisibilityNoOne = u45,
                                setKeyboardOffset = u40,
                            }
                            v2.Twitch = createElement_6(EditSocialNetworksItem, v3)
                            local createElement_7 = React.createElement
                            v3 = {
                                textChanged = u30,
                                networkTitle = u86.Guilded,
                                initialText = u29,
                                placeholderText = u86.GuildedExample,
                                layoutOrder = if u93 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                    6
                                else
                                    5,
                                focusOn = u89.focusOn == 5,
                                isVisibilityNoOne = u45,
                                setKeyboardOffset = u40,
                            }
                            v2.Guilded = createElement_7(EditSocialNetworksItem, v3)
                            v2.Visibility = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    ZIndex = 2,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    LayoutOrder = if u93
                                        ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                        1
                                    else
                                        6,
                                },
                                {
                                    UIListLayout = React.createElement(
                                        "UIListLayout",
                                        {
                                            FillDirection = Enum.FillDirection.Vertical,
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            Padding = UDim.new(0, 12),
                                        }
                                    ),
                                    NetworkLabel = React.createElement(
                                        "TextLabel",
                                        {
                                            LayoutOrder = -1,
                                            BackgroundTransparency = 1,
                                            RichText = true,
                                            ZIndex = 0,
                                            FontFace = normalizeFontFace(u95.Tokens.Typography.BodyLarge.Font),
                                            Text = u86.VisibleTo,
                                            TextSize = u101,
                                            TextColor3 = Theme.TextDefault.Color,
                                            AutomaticSize = Enum.AutomaticSize.XY,
                                        }
                                    ),
                                    Dropdown = React.createElement(
                                        DropdownMenu,
                                        {
                                            dropdownMenuListPositionFixed = true,
                                            showDropShadow = true,
                                            placeholder = u86[u34],
                                            onChange = u117,
                                            screenSize = Vector2.new(math.clamp(u103.X - 48, 272, 400) - 48, 640),
                                            height = UDim.new(0, u101 + 20),
                                            cellDatas = {
                                                {text = u86.AllUsers, key = Constants.VisibilitySettings.AllUsers},
                                                {text = u86.FriendsFollowingAndFollowers, key = Constants.VisibilitySettings.FriendsFollowingAndFollowers},
                                                {text = u86.FriendsAndFollowing, key = Constants.VisibilitySettings.FriendsAndFollowing},
                                                {text = u86.Friends, key = Constants.VisibilitySettings.Friends},
                                                {text = u86.NoOne, key = Constants.VisibilitySettings.NoOne},
                                            },
                                            defaultKey = u34,
                                        }
                                    ),
                                }
                            )

                            return createElement("Frame", v1, v2)
                        end,
                        buttonStackInfo = {
                            buttonHeight = 48,
                            marginBetween = 6,
                            buttons = {
                                {
                                    buttonType = ButtonType.Secondary,
                                    props = {
                                        onActivated = a1.cancelOnActivated,
                                        text = u86.cancelButtonText,
                                    },
                                },
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {onActivated = onSave, text = u86.saveButtonText},
                                },
                            },
                            forcedFillDirection = Enum.FillDirection.Horizontal,
                        },
                    }
                ),
            }
        )
    end

    return FocusNavigatorWrapper(
        {onClose = a1.cancelOnActivated},
        {
            React.createElement(
                VerticalScrollView,
                {
                    useAutomaticCanvasSize = true,
                    canvasSizeY = UDim.new(),
                    elasticBehavior = Enum.ElasticBehavior.Never,
                },
                {
                    React.createElement(
                        InteractiveAlert,
                        {
                            title = u86.socialNetworks,
                            screenSize = u103,
                            anchorPoint = Vector2.new(0.5, 0),
                            position = UDim2.new(0.5, 0, 0, 30 + v1),
                            middleContent = function()
                                -- Line: 109
                                -- upvalues: React (upval), EditSocialNetworksItem (upval), u6 (val), u86 (val)
                                -- upvalues: u5 (val), u93 (val), SocialNetworksInEditProfileIXP (upval), u89 (val)
                                -- upvalues: u45 (val), u40 (val), u12 (val), u11 (val), u18 (val), u17 (val), u24 (val)
                                -- upvalues: u23 (val), u30 (val), u29 (val), normalizeFontFace (upval), u95 (val)
                                -- upvalues: u101 (val), Theme (val), DropdownMenu (upval), u34 (val), u117 (val)
                                -- upvalues: u103 (val), Constants (upval)
                                local createElement = React.createElement
                                local v1 = {
                                    BackgroundTransparency = 1,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                }
                                local v2 = {
                                    UIListLayout = React.createElement(
                                        "UIListLayout",
                                        {
                                            FillDirection = Enum.FillDirection.Vertical,
                                            VerticalAlignment = Enum.VerticalAlignment.Center,
                                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                        }
                                    ),
                                }
                                local createElement_3 = React.createElement
                                local v3 = {
                                    textChanged = u6,
                                    networkTitle = u86.Facebook,
                                    initialText = u5,
                                    placeholderText = u86.FacebookExample,
                                    layoutOrder = if u93
                                        ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                        2
                                    else
                                        1,
                                    focusOn = u89.focusOn == 1,
                                    isVisibilityNoOne = u45,
                                    setKeyboardOffset = u40,
                                }
                                v2.Facebook = createElement_3(EditSocialNetworksItem, v3)
                                local createElement_4 = React.createElement
                                v3 = {
                                    textChanged = u12,
                                    networkTitle = u86.X,
                                    initialText = u11,
                                    placeholderText = u86.TwitterExample,
                                    layoutOrder = if u93
                                        ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                        3
                                    else
                                        2,
                                    focusOn = u89.focusOn == 2,
                                    isVisibilityNoOne = u45,
                                    setKeyboardOffset = u40,
                                }
                                v2.Twitter = createElement_4(EditSocialNetworksItem, v3)
                                local createElement_5 = React.createElement
                                v3 = {
                                    textChanged = u18,
                                    networkTitle = u86.YouTube,
                                    initialText = u17,
                                    placeholderText = u86.YouTubeExample,
                                    layoutOrder = if u93
                                        ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                        4
                                    else
                                        3,
                                    focusOn = u89.focusOn == 3,
                                    isVisibilityNoOne = u45,
                                    setKeyboardOffset = u40,
                                }
                                v2.YouTube = createElement_5(EditSocialNetworksItem, v3)
                                local createElement_6 = React.createElement
                                v3 = {
                                    textChanged = u24,
                                    networkTitle = u86.Twitch,
                                    initialText = u23,
                                    placeholderText = u86.TwitchExample,
                                    layoutOrder = if u93
                                        ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                        5
                                    else
                                        4,
                                    focusOn = u89.focusOn == 4,
                                    isVisibilityNoOne = u45,
                                    setKeyboardOffset = u40,
                                }
                                v2.Twitch = createElement_6(EditSocialNetworksItem, v3)
                                local createElement_7 = React.createElement
                                v3 = {
                                    textChanged = u30,
                                    networkTitle = u86.Guilded,
                                    initialText = u29,
                                    placeholderText = u86.GuildedExample,
                                    layoutOrder = if u93
                                        ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                        6
                                    else
                                        5,
                                    focusOn = u89.focusOn == 5,
                                    isVisibilityNoOne = u45,
                                    setKeyboardOffset = u40,
                                }
                                v2.Guilded = createElement_7(EditSocialNetworksItem, v3)
                                v2.Visibility = React.createElement(
                                    "Frame",
                                    {
                                        BackgroundTransparency = 1,
                                        ZIndex = 2,
                                        Size = UDim2.new(1, 0, 0, 0),
                                        AutomaticSize = Enum.AutomaticSize.Y,
                                        LayoutOrder = if u93
                                            ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                                            1
                                        else
                                            6,
                                    },
                                    {
                                        UIListLayout = React.createElement(
                                            "UIListLayout",
                                            {
                                                FillDirection = Enum.FillDirection.Vertical,
                                                SortOrder = Enum.SortOrder.LayoutOrder,
                                                Padding = UDim.new(0, 12),
                                            }
                                        ),
                                        NetworkLabel = React.createElement(
                                            "TextLabel",
                                            {
                                                LayoutOrder = -1,
                                                BackgroundTransparency = 1,
                                                RichText = true,
                                                ZIndex = 0,
                                                FontFace = normalizeFontFace(u95.Tokens.Typography.BodyLarge.Font),
                                                Text = u86.VisibleTo,
                                                TextSize = u101,
                                                TextColor3 = Theme.TextDefault.Color,
                                                AutomaticSize = Enum.AutomaticSize.XY,
                                            }
                                        ),
                                        Dropdown = React.createElement(
                                            DropdownMenu,
                                            {
                                                dropdownMenuListPositionFixed = true,
                                                showDropShadow = true,
                                                placeholder = u86[u34],
                                                onChange = u117,
                                                screenSize = Vector2.new(math.clamp(u103.X - 48, 272, 400) - 48, 640),
                                                height = UDim.new(0, u101 + 20),
                                                cellDatas = {{text = u86.AllUsers, key = Constants.VisibilitySettings.AllUsers}, {text = u86.FriendsFollowingAndFollowers, key = Constants.VisibilitySettings.FriendsFollowingAndFollowers}, {text = u86.FriendsAndFollowing, key = Constants.VisibilitySettings.FriendsAndFollowing}, {text = u86.Friends, key = Constants.VisibilitySettings.Friends}, {text = u86.NoOne, key = Constants.VisibilitySettings.NoOne}},
                                                defaultKey = u34,
                                            }
                                        ),
                                    }
                                )

                                return createElement("Frame", v1, v2)
                            end,
                            buttonStackInfo = {
                                buttonHeight = 48,
                                marginBetween = 6,
                                buttons = {
                                    {
                                        buttonType = ButtonType.Secondary,
                                        props = {
                                            onActivated = a1.cancelOnActivated,
                                            text = u86.cancelButtonText,
                                        },
                                    },
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {onActivated = onSave, text = u86.saveButtonText},
                                    },
                                },
                                forcedFillDirection = Enum.FillDirection.Horizontal,
                            },
                        }
                    ),
                }
            ),
        }
    )
end
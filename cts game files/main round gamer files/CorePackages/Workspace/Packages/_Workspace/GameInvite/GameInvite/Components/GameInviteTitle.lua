-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteTitle
-- Decompile time: 17.07 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Components = GameInvite.Components
local Context = GameInvite.Context
local Parent = GameInvite.Parent
local utils = GameInvite.utils
local FriendsMenu = require(Parent.FriendsMenu)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local DeviceInfo = require(Parent.NotificationsCommon).DeviceInfo
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local FriendsMenuSearch = FriendsMenu.FriendsMenuSearch
local FriendsListContext = FriendsMenu.FriendsListContext
local InviteFriendContext = FriendsMenu.InviteFriendContext
local GameInviteAnalyticsManager = require(GameInvite.analytics.GameInviteAnalyticsManager)
local GameInviteModalManager = require(GameInvite.GameInviteModalManager)
local ShareGameInviteLink = require(Components.ShareGameInviteLink)
local isExperienceOlderThanOneWeek = require(utils.isExperienceOlderThanOneWeek)

require(GameInvite.gameInviteModalType)

local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local GameInviteConstants = require(GameInvite.GameInviteConstants)
local shouldShowJoinCta = require(utils.shouldShowJoinCta)
local FFlagGameInviteInExpJoinCta = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local isGameInviteJoinForPioneerEnabled = require(Parent.NotificationsCommon).isGameInviteJoinForPioneerEnabled
local GameInviteModalLayoutContext = require(Context.GameInviteModalLayoutContext)
local GameDetailsContext = require(Context.GameDetailsContext)
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableGameInviteModalVRSupport = SharedFlags.GetFFlagEnableGameInviteModalVRSupport
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight
local isSideSheetEnabled = if not FFlagAlignSideSheetWindowCloseRight then
    false
else
    require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local TitleIconSize = GameInviteConstants.Layout.TitleIconSize
local SidePadding = GameInviteConstants.Layout.SidePadding
local u108 = Images["icons/navigation/close"]
local u109 = Images["icons/menu/search"]
local u110 = {
    cancelText = "Feature.SettingsHub.Action.CancelSearch",
    inviteFriends = "CoreScripts.InGameMenu.PageTitle.InviteFriends",
    copyLink = "Feature.SocialShare.Action.CopyLink",
    joinOrInviteFriends = if FFlagGameInviteInExpJoinCta then
        "CoreScripts.InGameMenu.PageTitle.JoinOrInviteFriends"
    else
        if not isGameInviteJoinForPioneerEnabled then
            nil
        else
            "CoreScripts.InGameMenu.PageTitle.JoinOrInviteFriends",
}

local function u118(a1, a2, a3)
    -- Line: 67
    -- upvalues: GetFFlagEnableGameInviteModalVRSupport (val), IsVRAppBuild (val), isExperienceOlderThanOneWeek (val)
    -- types: a2: boolean, a3: boolean
    if not GetFFlagEnableGameInviteModalVRSupport() then
        local isCoreScript_2 = not a2

        if isCoreScript_2 then
            isCoreScript_2 = a3

            if isCoreScript_2 then
                isCoreScript_2 = a1

                if isCoreScript_2 then
                    isCoreScript_2 = a1.isCoreScript

                    if isCoreScript_2 then
                        isCoreScript_2 = false

                        if a1.serverType == "StandardServer" then
                            isCoreScript_2 = isExperienceOlderThanOneWeek(a1.gameDetails)
                        end
                    end
                end
            end
        end

        return isCoreScript_2
    end

    local isCoreScript = not IsVRAppBuild()

    if isCoreScript then
        isCoreScript = a3

        if isCoreScript then
            isCoreScript = not a2

            if isCoreScript then
                isCoreScript = a1

                if isCoreScript then
                    isCoreScript = a1.isCoreScript

                    if isCoreScript then
                        isCoreScript = false

                        if a1.serverType == "StandardServer" then
                            isCoreScript = isExperienceOlderThanOneWeek(a1.gameDetails)
                        end
                    end
                end
            end
        end
    end

    return isCoreScript
end

return function(a1)
    -- Line: 96
    -- upvalues: useStyle (val), React (val), GameInviteModalLayoutContext (val), GameDetailsContext (val)
    -- upvalues: FriendsListContext (val), InviteFriendContext (val), getLocalizedStrings (val), u110 (val)
    -- upvalues: FFlagGameInviteInExpJoinCta (val), isGameInviteJoinForPioneerEnabled (val), shouldShowJoinCta (val)
    -- upvalues: useAppPolicy (val), DeviceInfo (val), u118 (val), GetTextSize (val), TitleIconSize (val)
    -- upvalues: FFlagAlignSideSheetWindowCloseRight (val), isSideSheetEnabled (val), GameInviteConstants (val)
    -- upvalues: GameInviteModalManager (val), SidePadding (val), ImageSetButton (val), u108 (val)
    -- upvalues: normalizeFontFace (val), u109 (val), ShareGameInviteLink (val), FriendsMenuSearch (val)
    -- upvalues: GameInviteAnalyticsManager (val)
    -- types: a1: table
    local u2 = useStyle()
    local v1 = React.useContext(GameInviteModalLayoutContext)
    local v2 = React.useContext(GameDetailsContext)
    local v3 = React.useContext(FriendsListContext)
    local u18 = React.useContext(InviteFriendContext)
    local v4, u23 = React.useState(false)
    local u26 = getLocalizedStrings(u110)
    local joinOrInviteFriends = if FFlagGameInviteInExpJoinCta then
        if not shouldShowJoinCta(v2) then u26.inviteFriends else u26.joinOrInviteFriends
    else
        if not isGameInviteJoinForPioneerEnabled then
            u26.inviteFriends
        else
            if not shouldShowJoinCta(v2) then u26.inviteFriends else u26.joinOrInviteFriends
    local searchFriends = v3.searchFriends
    local v5 = useAppPolicy(function(a1) -- Line: 113
        return a1.getExperienceInviteShareLinkEnabled()
    end)
    local u49 = v1.modalMode == "compact"
    local isFullWidth = v1.isFullWidth
    local u54 = DeviceInfo.isDesktopDevice()
    local u66 = u118(v2, DeviceInfo.isConsole(), v5)
    local u68 = u54

    if u68 then
        u68 = not isFullWidth
    end

    local u79 = u2.Font.BaseSize * u2.Font.Header2.RelativeSize
    local u85 = u2.Font.BaseSize * u2.Font.Body.RelativeSize
    local v6 = GetTextSize(
        u26.copyLink,
        u79,
        u2.Tokens.Typography.TitleLarge.Font,
        Vector2.new(300 - TitleIconSize, (1 / 0)),
        {addTemporaryPadding = false}
    )
    local u126 = nil
    local u174 = 0

    if u66 then
        if not u54 or not u68 then
            u126 = UDim2.new(0, TitleIconSize, 0, TitleIconSize)
            u174 = u174 + TitleIconSize
        else
            local v7 = math.ceil(v6.X) + 10
            u126 = UDim2.new(0, v7, 1, 0)
            u174 = u174 + v7
        end
    end

    if u49 then
        u174 = u174 + TitleIconSize
    end

    if u49 and u66 then
        u174 = u174 + 4
    end

    local isCoreScript = FFlagAlignSideSheetWindowCloseRight

    if isCoreScript then
        isCoreScript = isSideSheetEnabled

        if isCoreScript then
            isCoreScript = v2.isCoreScript

            if isCoreScript then
                isCoreScript = false

                if v2.trigger == GameInviteConstants.Triggers.GameMenu then
                    isCoreScript = not a1.hideCloseButton
                end
            end
        end
    end

    if isCoreScript then
        if u174 > 0 then
            u174 = u174 + 4
        end

        u174 = u174 + TitleIconSize
    end

    local function u175() -- Line: 168; upvalues: GameInviteModalManager (upval), u18 (val)
        GameInviteModalManager:closeModal((u18.getMaxRecipientRowNum()))
    end

    local function u188() -- Line: 172; upvalues: u23 (val)
        u23(true)
    end

    local function u201() -- Line: 176; upvalues: u23 (val), searchFriends (val)
        u23(false)
        searchFriends("")
    end

    if not u49 and v4 then
        u23(false)
        searchFriends("")
    end

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 1),
            LayoutOrder = a1.layoutOrder,
            Position = UDim2.new(0, 0, 1, 0),
            Size = a1.size,
        },
        if not v4 then
            (React.useMemo(
                function()
                    -- Line: 188
                    -- upvalues: React (upval), SidePadding (upval), u174 (ref), a1 (val), isCoreScript (val)
                    -- upvalues: ImageSetButton (upval), TitleIconSize (upval), u175 (val), u108 (upval), u2 (val)
                    -- upvalues: joinOrInviteFriends (val), u79 (val), normalizeFontFace (upval), u49 (val), u188 (val)
                    -- upvalues: u109 (upval), u66 (val), ShareGameInviteLink (upval), u54 (val), u68 (val), u126 (ref)
                    local v1 = {
                        UIPadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, SidePadding),
                                PaddingRight = UDim.new(0, SidePadding),
                            }
                        ),
                    }
                    v1.UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    )
                    local createElement_3 = React.createElement
                    local v2 = {
                        LayoutOrder = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, u174, 1, 0),
                    }
                    local v3 = {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                Padding = UDim.new(0, 4),
                            }
                        ),
                    }
                    v3.CloseButton = if a1.hideCloseButton or isCoreScript then
                        nil
                    else
                        React.createElement(
                            ImageSetButton,
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, TitleIconSize, 0, TitleIconSize),
                                [React.Event.Activated] = u175,
                                ["Image"] = u108,
                                ["ImageColor3"] = u2.Theme.IconEmphasis.Color,
                                ["ImageTransparency"] = u2.Theme.IconEmphasis.Transparency,
                                ["BorderSizePixel"] = 0,
                            }
                        )
                    v1.LeftActionContainer = createElement_3("Frame", v2, v3)
                    v1.Title = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            LayoutOrder = 1,
                            Text = joinOrInviteFriends,
                            TextSize = u79,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextColor3 = u2.Theme.TextEmphasis.Color,
                            FontFace = normalizeFontFace(u2.Tokens.Typography.TitleLarge.Font),
                            Size = UDim2.new(1, u174 * 2 * -1, 1, 0),
                        }
                    )
                    local createElement_7 = React.createElement
                    v2 = {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, u174, 1, 0),
                    }
                    v3 = {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                Padding = UDim.new(0, 4),
                            }
                        ),
                    }
                    local v4 = u49
                        and React.createElement(
                            ImageSetButton,
                            {
                                LayoutOrder = 0,
                                BackgroundTransparency = 1,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Size = UDim2.new(0, TitleIconSize, 0, TitleIconSize),
                                [React.Event.Activated] = u188,
                                ["Image"] = u109,
                                ["ImageColor3"] = u2.Theme.IconEmphasis.Color,
                                ["ImageTransparency"] = u2.Theme.IconEmphasis.Transparency,
                                ["BorderSizePixel"] = 0,
                            }
                        )
                        or nil
                    v3.SearchButton = v4
                    v4 = u66
                        and React.createElement(
                            ShareGameInviteLink,
                            {layoutOrder = 1, isDesktop = u54, isFullSize = u68, size = u126}
                        )
                        or nil
                    v3.ShareGameInviteLink = v4
                    v3.CloseButton = if not isCoreScript then
                        nil
                    else
                        React.createElement(
                            ImageSetButton,
                            {
                                LayoutOrder = 2,
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, TitleIconSize, 0, TitleIconSize),
                                [React.Event.Activated] = u175,
                                ["Image"] = u108,
                                ["ImageColor3"] = u2.Theme.IconEmphasis.Color,
                                ["ImageTransparency"] = u2.Theme.IconEmphasis.Transparency,
                                ["BorderSizePixel"] = 0,
                            }
                        )
                    v1.RightActionContainer = createElement_7("Frame", v2, v3)

                    return v1
                end,
                {v4, u68, u49, u66, u54, joinOrInviteFriends, isCoreScript}
            ))
        else
            (React.useMemo(
                function()
                    -- Line: 281
                    -- upvalues: React (upval), FriendsMenuSearch (upval), GameInviteAnalyticsManager (upval), u85 (val)
                    -- upvalues: u2 (val), u26 (val), normalizeFontFace (upval), u201 (val)
                    return {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                Padding = UDim.new(0, 4),
                            }
                        ),
                        SearchBox = React.createElement(
                            FriendsMenuSearch,
                            {
                                layoutOrder = 0,
                                focusElement = true,
                                size = UDim2.new(1, -120, 1, -20),
                                onFocus = function() -- Line: 294; upvalues: GameInviteAnalyticsManager (upval)
                                    GameInviteAnalyticsManager:onSearchFocused()
                                end,
                            }
                        ),
                        CancelButton = React.createElement(
                            "TextButton",
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                AnchorPoint = Vector2.new(1, 0.5),
                                Position = UDim2.new(1, 0, 0.5, 0),
                                Size = UDim2.new(0, 100, 1, 0),
                                TextSize = u85,
                                TextColor3 = u2.Theme.UIDefault.Color,
                                Text = u26.cancelText,
                                FontFace = normalizeFontFace(u2.Tokens.Typography.BodyLarge.Font),
                                [React.Event.Activated] = u201,
                            }
                        ),
                    }
                end,
                {v4}
            ))
    ))
end
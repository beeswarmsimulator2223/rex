-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.CreateLayoutValues
-- Decompile time: 22.77 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local memoize = (require(Parent.AppCommonLib)).memoize
local Images = require(Parent.UIBlox).App.ImageSet.Images
local Foundation = require(Parent.Foundation)
local FFlagPlayerListFoundationSubscriptionIcon = require(Parent_2.Flags.FFlagPlayerListFoundationSubscriptionIcon)

return (memoize(function(a1, a2)
    -- Line: 165
    -- upvalues: Images (val), FFlagPlayerListFoundationSubscriptionIcon (val), Foundation (val)
    local v1 = {IsTenFoot = a1}

    if not a1 then
        v1.ContainerPadding = 4
        v1.ContainerPosition = UDim2.new(1, -4, 0, 4)
        v1.ContainerSize = UDim2.new(0, 0, 0.5, 0)
        v1.ExtraContainerPadding = 16
        v1.AnchorPoint = Vector2.new(1, 0)
        v1.PlayerDropDownSizeX = 300
        v1.PlayerDropDownOffset = 4
        v1.PlayerScrollListPosition = UDim2.new(0, 0, 0, 0)
        v1.PlayerScrollListSize = UDim2.new(1, -1, 1, 0)
        v1.EntryBaseSizeX = 150
        v1.EntrySizeIncreasePerStat = 11
        v1.PlayerEntrySizeY = 40
        v1.EntryPadding = 0
        v1.TeamEntrySizeY = 24
        v1.StatEntrySizeX = 66
        v1.TitleBarSizeY = 20
        v1.EntryXOffset = 0
        v1.TeamEntryBackgroundTransparency = 0.5
        v1.IconButtonBackgroundTransparency = 0.3
        v1.DropDownHeaderBackgroundTransparency = 0.1
        v1.OverrideBackgroundTransparency = 0.3
        v1.FadedBackgroundTransparency = 0.65
        v1.FadedBackgroundScaleDelta = 0.05
        v1.PlayerIconSize = UDim2.new(0, 16, 0, 16)
        v1.InitalPlayerEntryPadding = 12
        v1.PlayerEntryPadding = 12
        v1.PlayerEntryNamePadding = 4
        v1.TeamEntryTextPadding = 15
        v1.StatTextPadding = 4
        v1.PlayerNameSize = UDim2.new(1, -34, 1, 0)
        v1.PlayerNameTextSize = 14
        v1.StatTextSize = 14
        v1.ScrollImageColor = Color3.fromRGB(216, 216, 216)
        v1.ScrollImageTransparency = 0.5
        v1.ScrollBarOffset = 4
        v1.ScrollBarSize = 8
    else
        v1.ContainerPosition = UDim2.new(0.5, 0, 0.5, 0)
        v1.ContainerSize = UDim2.new(0, 350, 0, 720)
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.PlayerDropDownSizeX = 0
        v1.PlayerScrollListPosition = UDim2.new(0, 0, 0, 105)
        v1.PlayerScrollListSize = UDim2.new(1, 19, 1, 0)
        v1.PlayerScrollListInnerFramePosition = UDim2.new(0, 0, 0, 0)
        v1.PlayerScrollListInnerFrameSize = UDim2.new(1, 0, 1, 0)
        v1.EntrySizeX = 350
        v1.PlayerEntrySizeY = 100
        v1.EntryPadding = 5
        v1.TeamEntrySizeY = 32
        v1.StatEntrySizeX = 250
        v1.EntryXOffset = -20
        v1.BackgroundStyle = {
            Default = {Transparency = 0.25, Color = Color3.fromRGB(60, 60, 60)},
            Hovered = {Transparency = 0.25, Color = Color3.fromRGB(50, 181, 255)},
            HoveredTitle = {Transparency = 0, Color = Color3.fromRGB(50, 181, 255)},
            Title = {Transparency = 0, Color = Color3.fromRGB(25, 25, 25)},
        }
        v1.TeamEntryBackgroundTransparency = 0.25
        v1.DefaultTextStyle = {
            Transparency = 0,
            StrokeTransparency = 0.75,
            Color = Color3.fromRGB(255, 255, 243),
            StrokeColor = Color3.fromRGB(34, 34, 34),
        }
        v1.HoveredTextStyle = {
            Transparency = 0,
            StrokeTransparency = 0.75,
            Color = Color3.fromRGB(19, 19, 19),
            StrokeColor = Color3.fromRGB(34, 34, 34),
        }
        v1.PlayerIconSize = UDim2.new(0, 64, 0, 64)
        v1.InitalPlayerEntryPadding = 18
        v1.PlayerEntryPadding = 8
        v1.PlayerEntryNamePadding = 8
        v1.TeamEntryTextPadding = 5
        v1.StatTextPadding = 0
        v1.PlayerNameSize = UDim2.new(1, -88, 1, 0)
        v1.PlayerNameTextSize = 32
        v1.StatTextSize = 32
        v1.ScrollImageColor = Color3.fromRGB(31, 31, 31)
        v1.ScrollImageTransparency = 0.5
    end

    v1.TopBarOffset = a2.TopBarHeight
    v1.PlayerDropDownSizeXMobile = 327
    v1.ScrollBarSizeMobile = 2
    v1.PlayerNameSizeXMobile = 194
    v1.PlayerIconSizeMobile = UDim2.fromOffset(20, 20)
    v1.PlayerNameTextSizeMobile = 16
    v1.StatTextSizeMobile = 16
    v1.PlayerNamePaddingXMobile = 14
    v1.TeamEntryTextPadding = 15
    v1.TeamEntryTextPaddingMobile = 14
    v1.RowHoverColor = Color3.fromRGB(0, 0, 0)
    v1.RowDefaultColor = Color3.fromRGB(84, 84, 84)
    v1.MaxLeaderstats = 4
    v1.MaxLeaderstatsSmallScreen = 1
    v1.PlayerEntryFont = Enum.Font.SourceSans
    v1.TitlePlayerEntryFont = Enum.Font.SourceSansBold
    v1.TeamEntryFont = Enum.Font.SourceSans
    v1.StatFont = Enum.Font.SourceSans
    v1.TitleStatFont = Enum.Font.SourceSansBold
    v1.TeamStatFont = Enum.Font.SourceSansBold
    v1.StatNameFont = Enum.Font.SourceSans
    v1.PlayerIconBackgroundSize = UDim2.new(0, 66, 0, 66)
    v1.PlayerBackgroundImage = "rbxasset://textures/ui/PlayerList/CharacterImageBackground.png"
    v1.RobloxIconImage = "rbxasset://textures/ui/Shell/Icons/RobloxIcon24.png"
    v1.IconSelectedColor = Color3.fromRGB(19, 19, 19)
    v1.IconUnSelectedColor = Color3.fromRGB(255, 255, 255)
    v1.SelectedEntryColor = Color3.fromRGB(0, 255, 255)
    v1.ShadowImage = "rbxasset://textures/ui/PlayerList/TileShadowMissingTop.png"
    v1.ShadowSize = 5
    v1.ShadowSliceRect = Rect.new(6, 6, 9, 9)
    v1.DefaultThumbnail = "rbxasset://textures/ui/Shell/Icons/DefaultProfileIcon.png"
    v1.BlockedIcon = Images["icons/status/unavailable_small"]
    local v2 = {}
    v2[Enum.FriendStatus.Friend] = Images["icons/status/player/friend"]
    v2[Enum.FriendStatus.FriendRequestReceived] = Images["icons/status/player/pending"]
    v1.FriendIcons = v2
    v1.FollowingIcon = Images["icons/status/player/following"]
    v1.PlaceOwnerIcon = Images["icons/status/player/developer"]
    v2 = {}
    v2[Enum.MembershipType.Premium] = Images["icons/status/premium_small"]
    v1.MembershipIcons = v2

    if not FFlagPlayerListFoundationSubscriptionIcon then
        v1.SubscriptionIcon = Images["icons/menu/gem_small"]
    else
        v1.SubscriptionIcon = {isFoundationIcon = true, name = Foundation.Enums.IconName.RobloxPlus}
    end

    v1.CustomPlayerIcons = {
        [7210880] = "rbxassetid://134032333",
        [13268404] = "rbxassetid://113059239",
        [261] = "rbxassetid://105897927",
    }
    v1.NeutralTeamColor = BrickColor.new("White")
    v1.NeutralTeamName = "Neutral"
    v1.DropDownButtonSizeY = 56
    v1.DropDownButtonPadding = 0
    v1.DropDownPadding = 10
    v1.DropDownRightOptionSize = 55
    v1.DropDownIconSize = 36
    v1.DropDownHeaderSizeY = 80
    v1.DropDownHeaderBackgroundSize = 65
    v1.DropDownScreenSidePadding = 4

    return v1
end))
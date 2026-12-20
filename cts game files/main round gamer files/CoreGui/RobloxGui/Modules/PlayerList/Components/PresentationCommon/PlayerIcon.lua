-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.PlayerIcon
-- Decompile time: 11.91 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local t = require(CorePackages.Packages.t)
local playerInterface = require(RobloxGui.Modules.Interfaces.playerInterface)
local Parent_2 = script.Parent.Parent
local Connection = Parent_2.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local useLayoutValues = PlayerList.Common.useLayoutValues
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagHidePremiumIconography = SharedFlags.FFlagHidePremiumIconography
local FFlagCoreUiMigrateUIBloxToFoundation = SharedFlags.FFlagCoreUiMigrateUIBloxToFoundation
local Parent = Parent_2.Parent
local FFlagPlayerListReduceRerenders = require(Parent.Flags.FFlagPlayerListReduceRerenders)
local FFlagPlayerListFoundationSubscriptionIcon = PlayerList.Flags.FFlagPlayerListFoundationSubscriptionIcon
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

local function isFoundationImage(a1) -- Line: 34; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "" then
            v1 = a1:match("^%w+://.*$") == nil
        end
    end

    return v1
end

local u85 = Roact.PureComponent:extend("PlayerIcon")
u85.validateProps = t.strictInterface({
    player = playerInterface,
    layoutOrder = t.optional(t.integer),
    isSmallTouchDevice = t.optional(t.boolean),
    playerIconInfo = t.strictInterface({
        isPlaceOwner = t.boolean,
        avatarIcon = t.optional(t.table),
        specialGroupIcon = t.optional(t.table),
    }),
    playerRelationship = t.strictInterface({
        isBlocked = t.boolean,
        friendStatus = t.enum(Enum.FriendStatus),
        isFollowing = t.boolean,
        isFollower = t.boolean,
    }),
    layoutValues = t.optional(t.table),
})

local function getSocialIconImage(a1, a2) -- Line: 61
    local v1 = a1.FriendIcons[a2.friendStatus]

    if a2.isBlocked then
        return a1.BlockedIcon
    end

    if v1 then
        return v1
    end

    return nil
end

local function getIconImage(a1, a2, a3, a4)
    -- Line: 73
    -- upvalues: FFlagEnableBlackbirdCheck (val), FFlagHidePremiumIconography (val)
    local v1 = a1.FriendIcons[a4.friendStatus]
    local BlockedIcon = if not a4.isBlocked then if not v1 then nil else v1 else a1.BlockedIcon

    if BlockedIcon then
        return BlockedIcon
    end

    if a3.isPlaceOwner then
        return a1.PlaceOwnerIcon
    end

    if a1.CustomPlayerIcons[a2.UserId] then
        return a1.CustomPlayerIcons[a2.UserId]
    end

    if a3.specialGroupIcon then
        return a3.specialGroupIcon
    end

    if a4.isFollowing then
        return a1.FollowingIcon
    end

    v1 = a2.MembershipType == Enum.MembershipType.Premium

    if not FFlagEnableBlackbirdCheck then
        if v1 then
            local v2 = a1.MembershipIcons[a2.MembershipType]

            if v2 then
                return v2
            end
        end

        return ""
    end

    local EngineFeature = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
        and a2.HasRobloxSubscription

    if EngineFeature then
        return a1.SubscriptionIcon
    end

    if not FFlagHidePremiumIconography and v1 then
        local v3 = a1.MembershipIcons[a2.MembershipType]

        if v3 then
            return v3
        end
    end

    return ""
end

function u85.render(a1)
    -- Line: 115
    -- upvalues: WithLayoutValues (val), Roact (val), getIconImage (val), FFlagCoreUiMigrateUIBloxToFoundation (val)
    -- upvalues: FFlagPlayerListFoundationSubscriptionIcon (val), Foundation (val), ImageSetLabel (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 116
        -- upvalues: a1 (val), Roact (upval), getIconImage (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval)
        -- upvalues: FFlagPlayerListFoundationSubscriptionIcon (upval), Foundation (upval), ImageSetLabel (upval)
        local name_2, v1, v2
        local layoutValues = a1.props.layoutValues
        local playerIconInfo = a1.props.playerIconInfo
            and a1.props.playerIconInfo.avatarIcon

        if playerIconInfo == nil then
            playerIconInfo = layoutValues.DefaultThumbnail
        end

        if layoutValues.IsTenFoot then
            return Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = a1.props.layoutOrder or 1,
                    Size = layoutValues.PlayerIconBackgroundSize,
                    Image = layoutValues.PlayerBackgroundImage,
                },
                {
                    Roact.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = layoutValues.PlayerIconSize,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = playerIconInfo,
                        }
                    ),
                }
            )
        end

        if a1.props.isSmallTouchDevice then
            local name
            v1 = getIconImage(layoutValues, a1.props.player, a1.props.playerIconInfo, a1.props.playerRelationship)

            if FFlagCoreUiMigrateUIBloxToFoundation then
                name = if typeof(v1) ~= "table" then v1 else v1.name

                if FFlagCoreUiMigrateUIBloxToFoundation then
                    if typeof(v1) == "table" and v1.Image ~= nil then
                        name = v1.Image
                    end

                    v2 = false

                    if name ~= nil then
                        v2 = false

                        if name ~= "" then
                            v2 = name:match("^%w+://.*$") == nil
                        end
                    end

                    if not v2 then
                        return Roact.createElement(
                            Foundation.Image,
                            {
                                Image = name,
                                imageRect = if typeof(v1) ~= "table" then
                                    nil
                                else
                                    {offset = v1.ImageRectOffset, size = v1.ImageRectSize},
                                Size = layoutValues.PlayerIconSizeMobile,
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.new(0, layoutValues.PlayerNamePaddingXMobile, 0.5, 0),
                            }
                        )
                    end
                end

                return Roact.createElement(
                    Foundation.Icon,
                    {
                        name = name,
                        size = Foundation.Enums.IconSize.Medium,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, layoutValues.PlayerNamePaddingXMobile, 0.5, 0),
                    }
                )
            end

            if FFlagPlayerListFoundationSubscriptionIcon
                and typeof(v1) == "table"
                and v1.isFoundationIcon then
                name = if typeof(v1) ~= "table" then v1 else v1.name

                if FFlagCoreUiMigrateUIBloxToFoundation then
                    if typeof(v1) == "table" and v1.Image ~= nil then
                        name = v1.Image
                    end

                    v2 = false

                    if name ~= nil then
                        v2 = false

                        if name ~= "" then
                            v2 = name:match("^%w+://.*$") == nil
                        end
                    end

                    if not v2 then
                        return Roact.createElement(
                            Foundation.Image,
                            {
                                Image = name,
                                imageRect = if typeof(v1) ~= "table" then
                                    nil
                                else
                                    {offset = v1.ImageRectOffset, size = v1.ImageRectSize},
                                Size = layoutValues.PlayerIconSizeMobile,
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.new(0, layoutValues.PlayerNamePaddingXMobile, 0.5, 0),
                            }
                        )
                    end
                end

                return Roact.createElement(
                    Foundation.Icon,
                    {
                        name = name,
                        size = Foundation.Enums.IconSize.Medium,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, layoutValues.PlayerNamePaddingXMobile, 0.5, 0),
                    }
                )
            end

            return Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, layoutValues.PlayerNamePaddingXMobile, 0.5, 0),
                    Size = layoutValues.PlayerIconSizeMobile,
                    Image = v1,
                }
            )
        end

        v1 = getIconImage(layoutValues, a1.props.player, a1.props.playerIconInfo, a1.props.playerRelationship)

        if FFlagCoreUiMigrateUIBloxToFoundation then
            name_2 = if typeof(v1) ~= "table" then v1 else v1.name

            if FFlagCoreUiMigrateUIBloxToFoundation then
                if typeof(v1) == "table" and v1.Image ~= nil then
                    name_2 = v1.Image
                end

                v2 = false

                if name_2 ~= nil then
                    v2 = false

                    if name_2 ~= "" then
                        v2 = name_2:match("^%w+://.*$") == nil
                    end
                end

                if not v2 then
                    return Roact.createElement(
                        Foundation.Image,
                        {
                            Image = name_2,
                            imageRect = if typeof(v1) ~= "table" then
                                nil
                            else
                                {offset = v1.ImageRectOffset, size = v1.ImageRectSize},
                            Size = layoutValues.PlayerIconSize,
                            LayoutOrder = a1.props.layoutOrder,
                        }
                    )
                end
            end

            return Roact.createElement(
                Foundation.Icon,
                {
                    name = name_2,
                    size = Foundation.Enums.IconSize.Small,
                    LayoutOrder = a1.props.layoutOrder,
                }
            )
        end

        if FFlagPlayerListFoundationSubscriptionIcon and typeof(v1) == "table" and v1.isFoundationIcon then
            name_2 = if typeof(v1) ~= "table" then v1 else v1.name

            if FFlagCoreUiMigrateUIBloxToFoundation then
                if typeof(v1) == "table" and v1.Image ~= nil then
                    name_2 = v1.Image
                end

                v2 = false

                if name_2 ~= nil then
                    v2 = false

                    if name_2 ~= "" then
                        v2 = name_2:match("^%w+://.*$") == nil
                    end
                end

                if not v2 then
                    return Roact.createElement(
                        Foundation.Image,
                        {
                            Image = name_2,
                            imageRect = if typeof(v1) ~= "table" then
                                nil
                            else
                                {offset = v1.ImageRectOffset, size = v1.ImageRectSize},
                            Size = layoutValues.PlayerIconSize,
                            LayoutOrder = a1.props.layoutOrder,
                        }
                    )
                end
            end

            return Roact.createElement(
                Foundation.Icon,
                {
                    name = name_2,
                    size = Foundation.Enums.IconSize.Small,
                    LayoutOrder = a1.props.layoutOrder,
                }
            )
        end

        return Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = a1.props.layoutOrder,
                Size = layoutValues.PlayerIconSize,
                Image = v1,
            }
        )
    end)
end

local function mapStateToProps(a1) -- Line: 239
    return {isSmallTouchDevice = a1.displayOptions.isSmallTouchDevice}
end

local function v1(a1) -- Line: 245; upvalues: useLayoutValues (val), React (val), u85 (val), Cryo (val)
    return React.createElement(
        u85,
        Cryo.Dictionary.join(
            a1,
            {layoutValues = useLayoutValues()}
        )
    )
end

if FFlagPlayerListReduceRerenders then
    return React.memo(RoactRodux.connect(mapStateToProps, nil)(v1))
end

return RoactRodux.connect(mapStateToProps, nil)(v1)
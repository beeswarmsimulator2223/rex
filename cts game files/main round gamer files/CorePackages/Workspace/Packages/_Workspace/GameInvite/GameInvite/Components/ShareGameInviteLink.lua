-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.ShareGameInviteLink
-- Decompile time: 9.68 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local RoactUtils = require(Parent.RoactUtils)
local Throttle = require(Parent.NotificationsCommon).Throttle
local ReducerDependencies = require(Parent.NotificationsCommon).ReducerDependencies
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local GameInviteAnalyticsManager = require(GameInvite.analytics.GameInviteAnalyticsManager)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoduxNetworking = ReducerDependencies.RoduxNetworking
local ShareLinksNetworking = ReducerDependencies.ShareLinksNetworking
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux
local NetworkStatus = RoduxNetworking.Enum.NetworkStatus
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local LinkButton = UIBlox.App.Button.LinkButton
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images

game:DefineFastFlag("generateGameInviteShareLinkOnClick", false)

local u66 = Images["icons/actions/share"]
local u67 = Images["icons/menu/link"]
local u68 = {copied = "Feature.SocialShare.Label.Copied", copyLink = "Feature.SocialShare.Action.CopyLink"}

return function(a1)
    -- Line: 46
    -- upvalues: React (val), useSelector (val), useStyle (val), useDispatch (val), getLocalizedStrings (val), u68 (val)
    -- upvalues: ShareLinksNetworking (val), ShareLinksRodux (val), GameInviteAnalyticsManager (val), default (val)
    -- upvalues: Throttle (val), LinkButton (val), NetworkStatus (val), ImageSetButton (val), u67 (val), u66 (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = useSelector(function(a1) -- Line: 49
        return a1
    end)
    local v3 = useStyle()
    local u12 = useDispatch()
    local v4 = getLocalizedStrings(u68)
    local ShareInviteLink = v2.ShareLinks.Invites.ShareInviteLink

    local function u19()
        -- Line: 61
        -- upvalues: u12 (val), ShareLinksNetworking (upval), ShareLinksRodux (upval)
        -- upvalues: GameInviteAnalyticsManager (upval), default (upval)
        (u12(
            (ShareLinksNetworking.GenerateLink.API({
                linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue(),
            }))
        )):andThen(function(a1)
            -- Line: 64
            -- upvalues: GameInviteAnalyticsManager (upval), ShareLinksRodux (upval), default (upval)
            local linkId = a1.responseBody.linkId
            GameInviteAnalyticsManager:linkGenerated({
                linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue(),
                linkId = linkId,
            })

            if game:GetFastFlag("generateGameInviteShareLinkOnClick")
                and a1
                and a1.responseBody
                and a1.responseBody.shortUrl
                and default then
                default:shareUrl({context = "V1Menu", url = a1.responseBody.shortUrl})
            end
        end)
    end

    React.useEffect(
        function() -- Line: 86; upvalues: ShareInviteLink (val), u19 (val)
            if not game:GetFastFlag("generateGameInviteShareLinkOnClick") and not ShareInviteLink then
                u19()
            end
        end,
        {}
    )

    local v5 = ShareLinksNetworking.GenerateLink.getStatus(
        v2,
        {linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue()}
    )
    local v6 = Throttle(function()
        -- Line: 100
        -- upvalues: ShareInviteLink (val), GameInviteAnalyticsManager (upval), default (upval), u19 (val), a1 (val)
        -- upvalues: u5 (val)
        local linkId = if not ShareInviteLink then nil else ShareInviteLink.linkId
        GameInviteAnalyticsManager:onShareButtonClick(linkId)

        if not ShareInviteLink then
            u19()
        elseif default then
            default:shareUrl({context = "V1Menu", url = ShareInviteLink.shortUrl})
        end

        if a1.isDesktop then
            u5(true)

            task.delay(
                1,
                function() -- Line: 116; upvalues: u5 (upval)
                    u5(false)
                end
            )
        end
    end)

    if not a1.isDesktop then
        return React.createElement(
            ImageSetButton,
            {
                LayoutOrder = a1.layoutOrder,
                BackgroundTransparency = 1,
                Size = a1.size,
                [React.Event.Activated] = v6,
                ["Image"] = u66,
                ["ImageColor3"] = v3.Theme.IconEmphasis.Color,
                ["ImageTransparency"] = v3.Theme.IconEmphasis.Transparency,
                ["BorderSizePixel"] = 0,
            }
        )
    end

    if not a1.isFullSize then
        return React.createElement(
            ImageSetButton,
            {
                LayoutOrder = a1.layoutOrder,
                BackgroundTransparency = 1,
                Size = a1.size,
                [React.Event.Activated] = v6,
                ["Image"] = u67,
                ["ImageColor3"] = v3.Theme.IconEmphasis.Color,
                ["ImageTransparency"] = v3.Theme.IconEmphasis.Transparency,
                ["BorderSizePixel"] = 0,
            }
        )
    end

    local createElement = React.createElement
    local v7 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = a1.size,
        LayoutOrder = a1.layoutOrder,
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {isLoading = false}
    local v10 = true

    if v5 ~= NetworkStatus.Fetching then
        v10 = v1
    end

    v9.isDisabled = v10
    v9.onActivated = v6
    v9.size = a1.size
    local copied = v1 and v4.copied or v4.copyLink
    v9.text = copied
    v8.LinkButton = createElement_2(LinkButton, v9)

    return createElement("Frame", v7, v8)
end
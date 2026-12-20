-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteRewardsBanner
-- Decompile time: 7.33 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local MarketplaceService = game:GetService("MarketplaceService")
local Foundation = require(Parent.Foundation)
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local GameInviteRewardsInfoModal = require(GameInvite.Components.GameInviteRewardsInfoModal)
local GroupService = game:GetService("GroupService")
local Players = game:GetService("Players")

local function u39(a1) -- Line: 29; upvalues: GroupService (val), Players (val); types: a1: number
    local v1 = ""

    if a1 ~= nil and a1 ~= 0 then
        if game.CreatorType == Enum.CreatorType.Group then
            local success, err = pcall(function() -- Line: 35; upvalues: GroupService (upval), a1 (val)
                return GroupService:GetGroupInfoAsync(a1)
            end)

            if not success then
                v1 = ""
            end

            if err then
                return err.Name
            end

            return v1
        end

        if game.CreatorType == Enum.CreatorType.User then
            local success_2, err_2 = pcall(function() -- Line: 46; upvalues: Players (upval), a1 (val)
                return Players:GetNameFromUserIdAsync(a1)
            end)
            v1 = err_2

            if not success_2 then
                v1 = ""
            end
        end

        return v1
    end

    return ""
end

return function(a1)
    -- Line: 56
    -- upvalues: useLocalization (val), MarketplaceService (val), u39 (val), React (val)
    -- upvalues: GameInviteRewardsInfoModal (val), Foundation (val), IconButton (val), IconSize (val)
    -- types: a1: table
    local u75
    local v1 = {
        rewardsModalTitle = "Roblox.ReferralRewards.RewardBannerModalTitle",
        rewardsDetailsTitle = "Roblox.ReferralRewards.RewardBannerModalRewardDetails",
        rewardsLimitsTitle = "Roblox.ReferralRewards.AdditionalCreatorTerms",
        rewardsExpiresText = "Roblox.ReferralRewards.Expires",
        rewardsTerms = "Roblox.ReferralRewards.ReferralProgramTerms",
        rewardsHeader = {
            "Roblox.ReferralRewards.RewardBannerHeader",
            rewardName = a1.rewardMetadata and a1.rewardMetadata.name or "",
        },
    }
    v1.rewardsBody = {
        "Roblox.ReferralRewards.RewardBannerBody",
        gameName = if game.PlaceId == nil or game.PlaceId == 0 then
            ""
        else
            MarketplaceService:GetProductInfoAsync(game.PlaceId).Name,
        rewardName = a1.rewardMetadata and a1.rewardMetadata.name or "",
    }
    v1.rewardsCreatorSupportText = {
        "Roblox.ReferralRewards.RewardBannerModalCreatorSupport",
        creatorName = not (game.CreatorId == nil)
            and not (game.CreatorId == 0) and u39(game.CreatorId)
            or "",
    }
    local v2 = useLocalization(v1)
    v1, u75 = React.useState(false)
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v3 = {}
    local v4 = v1
        and a1.rewardMetadata
            and v2
                and React.createElement(
                    GameInviteRewardsInfoModal,
                    {
                        title = v2.rewardsModalTitle,
                        rewardDetailsTitle = v2.rewardsDetailsTitle,
                        rewardDetailsBody = a1.rewardMetadata.description or "",
                        rewardLimitsTitle = v2.rewardsLimitsTitle,
                        rewardLimitsBody = a1.rewardMetadata.limits or "",
                        rewardCreatorSupportText = v2.rewardsCreatorSupportText,
                        rewardsExpiresText = v2.rewardsExpiresText,
                        rewardsTerms = v2.rewardsTerms,
                        expiryUtc = a1.rewardMetadata.rewardTimeOffset.endUtc or "",
                        modalOpen = v1,
                        setModalOpen = u75,
                    }
                )
        or nil
    v3.RewardInfoModal = v4
    local createElement_3 = React.createElement
    local View = Foundation.View
    local v5 = {tag = "row padding-x-xxlarge size-full-0 auto-y items-center", layoutOrder = a1.layoutOrder}
    local v6 = {}
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    local v7 = {}
    local v8 = a1.rewardMetadata
        and a1.rewardMetadata.iconAssetId ~= nil
            and a1.rewardMetadata.iconAssetId ~= ""
                and React.createElement(
                    Foundation.Image,
                    {
                        tag = "col shrink size-1200-1200 radius-medium self-end",
                        LayoutOrder = 0,
                        Image = "rbxassetid://" .. a1.rewardMetadata.iconAssetId,
                    }
                )
        or nil
    v7.RewardIcon = v8
    v7.RewardTextContainer = React.createElement(
        Foundation.View,
        {tag = "col fill auto-xy items-start", LayoutOrder = 1},
        {
            Text = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-title-medium text-wrap text-align-x-left",
                    LayoutOrder = 0,
                    Text = v2.rewardsHeader,
                }
            ),
            Subtext = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-body-small text-wrap text-align-x-left",
                    LayoutOrder = 1,
                    Text = v2.rewardsBody,
                }
            ),
        }
    )
    v7.RewardInfoButtonView = React.createElement(
        Foundation.View,
        {tag = "col auto-xy items-end", LayoutOrder = 2},
        {
            RewardInfoButton = React.createElement(
                IconButton,
                {
                    testId = "RewardInfoButton",
                    icon = "icons/actions/info_small",
                    size = IconSize.Small,
                    onActivated = function() -- Line: 140; upvalues: u75 (val)
                        u75(true)
                    end,
                }
            ),
        }
    )
    v6.RewardBannerCard = createElement_4(
        View_2,
        {
            tag = "row size-full-0 auto-y wrap bg-surface-300 gap-medium padding-medium radius-medium align-y-top",
        },
        v7
    )
    v3.RewardBannerContainer = createElement_3(View, v5, v6)

    return createElement(Fragment, nil, v3)
end
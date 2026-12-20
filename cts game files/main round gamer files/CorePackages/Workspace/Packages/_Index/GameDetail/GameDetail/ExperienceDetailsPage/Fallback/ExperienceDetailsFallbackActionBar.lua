-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.Fallback.ExperienceDetailsFallbackActionBar
-- Decompile time: 4.51 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local GamePlayButton = require(Parent.GamePlayButton)
local useGameInfo = require(script.Parent.Parent.useGameInfo)
local PlayButton = GamePlayButton.PlayButton
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiEdpPersistentActionBarPlayButton = SharedFlags.FFlagSduiEdpPersistentActionBarPlayButton
local FFlagLuaAppLaunchWhenLoadingEdp = SharedFlags.FFlagLuaAppLaunchWhenLoadingEdp
local FFlagEnableGameJoinEarlyAccess = SharedFlags.FFlagEnableGameJoinEarlyAccess

return {
    Skeleton = React.memo(function(a1)
        -- Line: 31
        -- upvalues: useTokens (val), React (val), View (val), FFlagSduiEdpPersistentActionBarPlayButton (val)
        -- upvalues: Skeleton (val), Radius (val), PlayButton (val), ButtonSize (val), Foundation (val)
        -- upvalues: FFlagLuaAppLaunchWhenLoadingEdp (val), FFlagEnableGameJoinEarlyAccess (val)
        -- types: a1: table
        local Size_1200 = useTokens().Size.Size_1200
        local createElement = React.createElement
        local v1 = {
            IconButtonSkeleton1 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(Size_1200, Size_1200),
                    radius = Radius.Medium,
                }
            ),
        }
        v1.IconButtonSkeleton2 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.fromOffset(Size_1200, Size_1200),
                radius = Radius.Medium,
            }
        )
        v1.PlayBtnContainer = if not FFlagSduiEdpPersistentActionBarPlayButton then
            React.createElement(
                View,
                {tag = "grow auto-y", LayoutOrder = 3},
                {
                    PlayBtn = React.createElement(
                        PlayButton,
                        {
                            useUIBloxButton = true,
                            launchOnReleaseAfterUnmount = true,
                            testId = "--edp-fallback-play-button",
                            universeId = a1.universeId,
                            referralSource = a1.referralSource,
                            launchSource = a1.launchSource,
                            experienceJoinData = a1.experienceJoinData,
                            placeId = a1.placeIdOverride,
                            buttonSize = ButtonSize.Large,
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                            launchWhenLoading = if not FFlagLuaAppLaunchWhenLoadingEdp then nil else true,
                            enableEarlyAccessPlusTooltip = if not FFlagEnableGameJoinEarlyAccess then nil else true,
                            enableEarlyAccessState = if not FFlagEnableGameJoinEarlyAccess then nil else true,
                        }
                    ),
                }
            )
        else
            nil

        return createElement(
            View,
            {
                testId = "--edp-fallback-action-bar-skeleton",
                tag = if not FFlagSduiEdpPersistentActionBarPlayButton then
                    "row align-y-center gap-small size-full-0 auto-y padding-x-medium padding-top-medium bg-surface-0 stroke-default"
                else
                    "row align-y-center gap-small auto-xy",
            },
            v1
        )
    end),
    Error = React.memo(function(a1)
        -- Line: 74
        -- upvalues: useGameInfo (val), FFlagSduiEdpPersistentActionBarPlayButton (val), React (val), View (val)
        -- upvalues: PlayButton (val), ButtonSize (val), Foundation (val), FFlagLuaAppLaunchWhenLoadingEdp (val)
        -- upvalues: FFlagEnableGameJoinEarlyAccess (val)
        -- types: a1: table
        local v1 = useGameInfo(a1.universeId)
        local v2 = false

        if v1 ~= nil then
            v2 = v1.isUnavailable == true
        end

        if v2 or FFlagSduiEdpPersistentActionBarPlayButton then
            return nil
        end

        return React.createElement(
            View,
            {
                tag = "row align-y-center gap-small size-full-0 auto-y padding-x-medium padding-top-medium bg-surface-0 stroke-default",
                testId = "--edp-fallback-action-bar-error",
            },
            {
                PlayBtnContainer = React.createElement(
                    View,
                    {tag = "grow auto-y", LayoutOrder = 1},
                    {
                        PlayBtn = React.createElement(
                            PlayButton,
                            {
                                useUIBloxButton = true,
                                launchOnReleaseAfterUnmount = true,
                                testId = "--edp-fallback-play-button",
                                universeId = a1.universeId,
                                referralSource = a1.referralSource,
                                launchSource = a1.launchSource,
                                experienceJoinData = a1.experienceJoinData,
                                placeId = a1.placeIdOverride,
                                buttonSize = ButtonSize.Large,
                                fillBehavior = Foundation.Enums.FillBehavior.Fill,
                                launchWhenLoading = if not FFlagLuaAppLaunchWhenLoadingEdp then nil else true,
                                enableEarlyAccessPlusTooltip = if not FFlagEnableGameJoinEarlyAccess then nil else true,
                                enableEarlyAccessState = if not FFlagEnableGameJoinEarlyAccess then nil else true,
                            }
                        ),
                    }
                ),
            }
        )
    end),
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard
-- Decompile time: 1.45 ms

local AnalyticsConstants = require(script.Analytics.AnalyticsConstants)
local MobileGameJoinCard = require(script.Components.MobileGameJoinCard.MobileGameJoinCard)
local useJoinCardSurface = require(script.Hooks.useJoinCardSurface)
local FFlagSocialCarouselBuildPresence = require(script.Parent.SharedFlags).FFlagSocialCarouselBuildPresence

return {
    Analytics = {
        AnalyticsConstants = AnalyticsConstants,
        Constants = AnalyticsConstants,
        useGameJoinCardAnalytics = require(script.Analytics.useGameJoinCardAnalytics),
        useAgeCheckUpsellAnalytics = require(script.Analytics.useAgeCheckUpsellAnalytics),
    },
    BuildJoinCardPopover = if not FFlagSocialCarouselBuildPresence then
        nil
    else
        require(script.Components.BuildJoinCard.BuildJoinCardPopoverContainer),
    BuildJoinCardSheet = if not FFlagSocialCarouselBuildPresence then
        nil
    else
        require(script.Components.BuildJoinCard.BuildJoinCardSheetContainer),
    DesktopGameJoinCard = require(script.Components.DesktopGameJoinCard.DesktopGameJoinCard),
    DesktopGameJoinCardContainer = require(script.Components.DesktopGameJoinCard.DesktopGameJoinCardContainer),
    GamepadJoinFocusBehavior = require(script.Components.DesktopGameJoinCard.GamepadJoinFocusBehavior),
    getInExperienceGameJoinCard = function() -- Line: 25
        return require(script.Components.InExperienceGameJoinCard.InExperienceGameJoinCard)
    end,
    useGameJoinCardNavigation = require(script.Components.DesktopGameJoinCard.useGameJoinCardNavigation),
    JoinCardSurface = require(script.Enums.JoinCardSurface),
    resolveJoinCardSurface = useJoinCardSurface.resolveJoinCardSurface,
    useJoinCardSurface = useJoinCardSurface.useJoinCardSurface,
    usePlayerNameWithPlatform = require(script.Hooks.usePlayerNameWithPlatform),
    useJoinUserActions = require(script.Hooks.useJoinUserActions),
    usePrefetchInGameFriendsMedia = require(script.Hooks.usePrefetchInGameFriendsMedia),
    MobileGameJoinCard = require(script.Components.MobileGameJoinCard),
    MobileGameJoinCardView = MobileGameJoinCard,
    Telemetry = {
        GameJoinCardTelemetry = require(script.Telemetry.GameJoinCardTelemetry),
        GameJoinCardTTI = require(script.Telemetry.GameJoinCardTTI),
    },
    ["jest.config"] = script["jest.config"],
}
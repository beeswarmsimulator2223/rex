-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.registerDiscoveryActions
-- Decompile time: 23.54 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local FFlagSduiOpenSearchResultsTabAction = require(Parent.SharedFlags).FFlagSduiOpenSearchResultsTabAction
local FFlagLuaAppSduiOpenExternalLinkAction = require(Parent.SharedFlags).FFlagLuaAppSduiOpenExternalLinkAction
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local FFlagSduiActionsUpdateFiresOwnTelemetry = require(Parent.SharedFlags).FFlagSduiActionsUpdateFiresOwnTelemetry
local FFlagSduiChartsSortDetailGenreFilter = require(Parent.SharedFlags).FFlagSduiChartsSortDetailGenreFilter
local FFlagSduiSearchGuidedPills = require(Parent.SharedFlags).FFlagSduiSearchGuidedPills
local FFlagSduiAiOverviewEnabled = require(Parent.SharedFlags).FFlagSduiAiOverviewEnabled
local FFlagSduiPinShortcutAction = require(Parent.SharedFlags).FFlagSduiPinShortcutAction
local FFlagLuaAppSduiHomePageSupport = require(Parent.SharedFlags).FFlagLuaAppSduiHomePageSupport
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback
local FFlagLuaAppSupportInterestTagCatcher = require(Parent.SharedFlags).FFlagLuaAppSupportInterestTagCatcher
local FFlagLuaAppNotInterestedTileFeedbackButton = require(Parent.SharedFlags).FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagAXOwnMarketplaceTryOnAction = (require(Parent.SharedFlags)).FFlagAXOwnMarketplaceTryOnAction

return function()
    -- Line: 31
    -- upvalues: SduiActionType (val), ServerDrivenUi (val), FFlagSduiActionsUpdateFiresOwnTelemetry (val)
    -- upvalues: FFlagSduiOpenSearchResultsTabAction (val), FFlagLuaAppSduiOpenExternalLinkAction (val)
    -- upvalues: FFlagSduiAiOverviewEnabled (val), FFlagLuaAppSduiGameTileFeedback (val)
    -- upvalues: FFlagLuaAppSupportInterestTagCatcher (val), FFlagLuaAppNotInterestedTileFeedbackButton (val)
    -- upvalues: FFlagAXOwnMarketplaceTryOnAction (val), Parent (val), FFlagLuaAppSduiHomePageSupport (val)
    -- upvalues: FFlagSduiChartsSortDetailGenreFilter (val), FFlagSduiSearchGuidedPills (val)
    -- upvalues: FFlagSduiPinShortcutAction (val), getSduiActionHandlerRegistry (val)
    local v1 = {}
    v1[SduiActionType.DismissDialog] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 34; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiDismissDialogAction)
        end,
    }
    v1[SduiActionType.Link] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 40; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiLinkAction)
        end,
    }
    v1[SduiActionType.OpenFaeTrialUpsell] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 46; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenFaeTrialUpsellAction)
        end,
    }
    v1[SduiActionType.OpenAbuseReport] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 52; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenAbuseReportAction)
        end,
    }
    local OpenGameDetails = SduiActionType.OpenGameDetails
    v1[OpenGameDetails] = {
        lazyHandler = function() -- Line: 58; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenGameDetailsAction)
        end,
        skipUnifiedLogging = not not FFlagSduiActionsUpdateFiresOwnTelemetry,
    }
    v1[SduiActionType.OpenBadgeDetails] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 64; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenBadgeDetailsAction)
        end,
    }
    v1[SduiActionType.OpenBadgesSeeAll] = {
        lazyHandler = function() -- Line: 70; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenBadgesSeeAllAction)
        end,
        lazyTelemetryHandler = function() -- Line: 73; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.TelemetryHandlers.SduiGameDetailsSubpageTelemetryHandler)
        end,
    }
    v1[SduiActionType.OpenExperienceStoreSeeAll] = {
        lazyHandler = function() -- Line: 78; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenExperienceStoreSeeAllAction)
        end,
        lazyTelemetryHandler = function() -- Line: 81; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.TelemetryHandlers.SduiGameDetailsSubpageTelemetryHandler)
        end,
    }
    v1[SduiActionType.OpenProfile] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 86; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenProfileAction)
        end,
    }
    v1[SduiActionType.OpenJoinFriends] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 92; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenJoinFriendsAction)
        end,
    }
    local OpenSeeAll = SduiActionType.OpenSeeAll
    v1[OpenSeeAll] = {
        lazyHandler = function() -- Line: 98; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSeeAllAction)
        end,
        skipUnifiedLogging = not not FFlagSduiActionsUpdateFiresOwnTelemetry,
    }
    local OpenSearchResultsTab = SduiActionType.OpenSearchResultsTab
    v1[OpenSearchResultsTab] = if not FFlagSduiOpenSearchResultsTabAction then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 105; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiOpenSearchResultsTabAction)
            end,
        }
    v1[SduiActionType.OpenSearchResultsWithQuery] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 112; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSearchResultsWithQueryAction)
        end,
        lazyTelemetryHandler = function() -- Line: 115; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.TelemetryHandlers.SduiOpenSearchResultsWithQueryTelemetryHandler)
        end,
    }
    local OpenExternalLink = SduiActionType.OpenExternalLink
    v1[OpenExternalLink] = if not FFlagLuaAppSduiOpenExternalLinkAction then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 126; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiOpenExternalLinkAction)
            end,
        }
    v1[SduiActionType.OpenSocialLink] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 133; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSocialLinkAction)
        end,
        lazyTelemetryHandler = function() -- Line: 136; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.TelemetryHandlers.SduiLeavingRobloxTelemetryHandler)
        end,
    }
    v1[SduiActionType.OpenSongDetail] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 142; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSongDetailAction)
        end,
    }
    v1[SduiActionType.OpenAmpWizard] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 148; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenAmpWizardAction)
        end,
    }
    v1[SduiActionType.ToggleExperienceFavorite] = {
        lazyHandler = function() -- Line: 154; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiToggleExperienceFavoriteAction)
        end,
    }
    v1[SduiActionType.ToggleExperienceFollow] = {
        lazyHandler = function() -- Line: 159; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiToggleExperienceFollowAction)
        end,
    }
    v1[SduiActionType.ToggleExperienceVote] = {
        lazyHandler = function() -- Line: 164; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiToggleExperienceVoteAction)
        end,
    }
    v1[SduiActionType.DismissGameFeedback] = {
        lazyHandler = function() -- Line: 169; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiDismissGameFeedbackAction)
        end,
    }
    v1[SduiActionType.OpenGameFeedbackForm] = {
        lazyHandler = function() -- Line: 174; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenGameFeedbackFormAction)
        end,
    }
    local AiOverviewFeedback = SduiActionType.AiOverviewFeedback
    v1[AiOverviewFeedback] = if not FFlagSduiAiOverviewEnabled then
        nil
    else
        {
            skipUnifiedLogging = true,
            lazyHandler = function() -- Line: 180; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiAiOverviewFeedbackAction)
            end,
        }
    v1[SduiActionType.OpenSponsoredTooltip] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 187; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSponsoredTooltipAction)
        end,
    }
    local SetGameTileNotInterested = SduiActionType.SetGameTileNotInterested
    v1[SetGameTileNotInterested] = if not FFlagLuaAppSduiGameTileFeedback then
        nil
    else
        {
            skipUnifiedLogging = true,
            lazyHandler = function() -- Line: 194; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiSetGameTileNotInterestedAction)
            end,
        }
    local UndoGameTileNotInterested = SduiActionType.UndoGameTileNotInterested
    v1[UndoGameTileNotInterested] = if not FFlagLuaAppSduiGameTileFeedback then
        nil
    else
        {
            skipUnifiedLogging = true,
            lazyHandler = function() -- Line: 202; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiUndoGameTileNotInterestedAction)
            end,
        }
    local SubmitInterestTags = SduiActionType.SubmitInterestTags
    v1[SubmitInterestTags] = if not FFlagLuaAppSupportInterestTagCatcher then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 210; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiSubmitInterestTagsAction)
            end,
        }
    local OpenGameNotInterestedFeedback = SduiActionType.OpenGameNotInterestedFeedback
    v1[OpenGameNotInterestedFeedback] = if not FFlagLuaAppSduiGameTileFeedback
        or not FFlagLuaAppNotInterestedTileFeedbackButton then
        nil
    else
        {
            skipUnifiedLogging = true,
            lazyHandler = function() -- Line: 219; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiOpenGameNotInterestedFeedbackAction)
            end,
        }
    local OpenMarketplaceTryOn = SduiActionType.OpenMarketplaceTryOn
    v1[OpenMarketplaceTryOn] = if not FFlagAXOwnMarketplaceTryOnAction then
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 229; upvalues: Parent (upval)
                return require(Parent.AvatarExperienceAnalytics).getSduiOpenMarketplaceTryOnAction()
            end,
        }
    else
        nil
    local PlayButtonClick = SduiActionType.PlayButtonClick
    v1[PlayButtonClick] = {
        lazyHandler = function() -- Line: 235
            return nil
        end,
        skipUnifiedLogging = not not FFlagSduiActionsUpdateFiresOwnTelemetry,
    }
    v1[SduiActionType.OpenTooltip] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 241; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenTooltipAction)
        end,
    }
    v1[SduiActionType.RemoveBadgeFromInventory] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 247; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiRemoveBadgeFromInventoryAction)
        end,
    }
    v1[SduiActionType.RsvpToEvent] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 253; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiRsvpToEventAction)
        end,
    }
    v1[SduiActionType.OpenEventDetails] = {
        firesOwnTelemetry = false,
        lazyHandler = function() -- Line: 259; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenEventDetailsAction)
        end,
    }
    v1[SduiActionType.OpenGameInvite] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 265; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenGameInviteAction)
        end,
    }
    v1[SduiActionType.LaunchExperience] = {
        firesOwnTelemetry = false,
        lazyHandler = function() -- Line: 271; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiLaunchExperienceAction)
        end,
    }
    v1[SduiActionType.OpenChartsSortDetail] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 277; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenChartsSortDetailAction)
        end,
    }
    v1[SduiActionType.OpenPurchasePrompt] = {
        lazyHandler = function() -- Line: 283; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.OpenPurchasePrompt.SduiOpenPurchasePromptAction)
        end,
    }
    v1[SduiActionType.OpenSubscriptionPurchasePage] = {
        lazyHandler = function() -- Line: 288; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSubscriptionPurchasePageAction)
        end,
    }
    v1[SduiActionType.OpenSduiOverlay] = {
        firesOwnTelemetry = false,
        lazyHandler = function() -- Line: 293; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiOpenSduiOverlayAction)
        end,
    }
    v1[SduiActionType.ApplyChartsFilter] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 299; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiApplyChartsFilterAction)
        end,
    }
    v1[SduiActionType.RefreshGamePasses] = {
        lazyHandler = function() -- Line: 305; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiRefreshGamePassesAction)
        end,
    }
    v1[SduiActionType.RefreshPlayability] = {
        lazyHandler = function() -- Line: 310; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiRefreshPlayabilityAction)
        end,
    }
    v1[SduiActionType.EnableEventNotifications] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 315; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiEnableEventNotificationsAction)
        end,
    }
    v1[SduiActionType.DismissEventNotificationsModal] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 321; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiDismissEventNotificationsModalAction)
        end,
    }
    v1[SduiActionType.ReportSurfaceLoadTimeMilestone] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 327; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiReportSurfaceLoadTimeMilestoneAction)
        end,
    }
    v1[SduiActionType.RefreshOmniRecommendationFeedItem] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 333; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Actions.SduiRefreshOmniRecommendationFeedItemAction)
        end,
    }
    local RefreshHome = SduiActionType.RefreshHome
    v1[RefreshHome] = if not FFlagLuaAppSduiHomePageSupport then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 340; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiRefreshHomeAction)
            end,
        }
    local RefreshChartsSortDetail = SduiActionType.RefreshChartsSortDetail
    v1[RefreshChartsSortDetail] = if not FFlagSduiChartsSortDetailGenreFilter then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 348; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiRefreshChartsSortDetailAction)
            end,
        }
    local RefreshSearchResultsGuidedPill = SduiActionType.RefreshSearchResultsGuidedPill
    v1[RefreshSearchResultsGuidedPill] = if not FFlagSduiSearchGuidedPills then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 356; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiRefreshSearchResultsGuidedPillAction)
            end,
        }
    local PinExperienceShortcut = SduiActionType.PinExperienceShortcut
    v1[PinExperienceShortcut] = if not FFlagSduiPinShortcutAction then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 364; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Actions.SduiPinShortcutAction)
            end,
        }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end
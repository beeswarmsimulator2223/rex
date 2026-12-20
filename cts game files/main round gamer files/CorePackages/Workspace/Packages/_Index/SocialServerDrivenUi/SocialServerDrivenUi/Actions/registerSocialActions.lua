-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.registerSocialActions
-- Decompile time: 5.36 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local FFlagLuaAppSduiVerificationUpsellActions = require(Parent.SharedFlags).FFlagLuaAppSduiVerificationUpsellActions
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local FFlagAddSDUIEditProfileFramesAction = require(Parent.SharedFlags).FFlagAddSDUIEditProfileFramesAction
local FFlagLuaAppExperienceLeaderboardSeeAllEnabled = (require(Parent.SharedFlags)).FFlagLuaAppExperienceLeaderboardSeeAllEnabled

return function()
    -- Line: 16
    -- upvalues: SduiActionType (val), FFlagLuaAppSduiVerificationUpsellActions (val), SocialServerDrivenUi (val)
    -- upvalues: FFlagEditProfileFramesEnabled (val), FFlagAddSDUIEditProfileFramesAction (val)
    -- upvalues: FFlagLuaAppExperienceLeaderboardSeeAllEnabled (val), getSduiActionHandlerRegistry (val)
    local v1 = {}
    local OpenFacialAgeEstimation = SduiActionType.OpenFacialAgeEstimation
    v1[OpenFacialAgeEstimation] = if FFlagLuaAppSduiVerificationUpsellActions then
        nil
    else
        {
            lazyHandler = function() -- Line: 23; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Actions.SduiOpenFacialAgeEstimationAction)
            end,
        }
    v1[SduiActionType.OpenAddConnectionsPage] = {
        lazyHandler = function() -- Line: 29; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Actions.SduiOpenAddConnectionsPageAction)
        end,
    }
    v1[SduiActionType.OpenMarketplace] = {
        lazyHandler = function() -- Line: 34; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Actions.SduiOpenMarketplaceAction)
        end,
    }
    v1[SduiActionType.HideProfileCompletion] = {
        lazyHandler = function() -- Line: 39; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Actions.SduiHideProfileCompletionAction)
        end,
    }
    v1[SduiActionType.RequestFriendship] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 44; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Actions.SduiRequestFriendshipAction)
        end,
    }
    local OpenProfileFramesEditor = SduiActionType.OpenProfileFramesEditor
    v1[OpenProfileFramesEditor] = if not FFlagEditProfileFramesEnabled
        or not FFlagAddSDUIEditProfileFramesAction then
        nil
    else
        {
            lazyHandler = function() -- Line: 52; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Actions.SduiOpenProfileFramesEditorAction)
            end,
        }
    v1[SduiActionType.OpenTrustedFriendsUpsellModal] = {
        lazyHandler = function() -- Line: 58; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Actions.SduiOpenTrustedFriendsUpsellModalAction)
        end,
    }
    v1[SduiActionType.RecordPartyChatConversationUpsellAcknowledgement] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 63; upvalues: SocialServerDrivenUi (upval)
            return require(SocialServerDrivenUi.Actions.SduiRecordPartyChatConversationUpsellAcknowledgementAction)
        end,
    }
    local OpenExperienceLeaderboardSeeAll = SduiActionType.OpenExperienceLeaderboardSeeAll
    v1[OpenExperienceLeaderboardSeeAll] = if not FFlagLuaAppExperienceLeaderboardSeeAllEnabled then
        nil
    else
        {
            lazyHandler = function() -- Line: 70; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Actions.SduiOpenExperienceLeaderboardSeeAllAction)
            end,
        }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.BuildJoinCard.useBuildJoinCardViewModel
-- Decompile time: 6.00 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SocialCommon = require(Parent.SocialCommon)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local goToBuild = require(Parent.BuildExperiencePlaytestLaunch.goToBuild)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local AppGuiService = require(Parent.RoactServiceTags).AppGuiService
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local FFlagSocialCarouselBuildPresence = require(Parent.SharedFlags).FFlagSocialCarouselBuildPresence
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local AnalyticsConstants = require(GameJoinCard.Analytics.AnalyticsConstants)
local useGameJoinCardAnalytics = require(GameJoinCard.Analytics.useGameJoinCardAnalytics)

require(GameJoinCard.Components.Actions.Types)

local TextKeys = require(GameJoinCard.Components.Actions.TextKeys)
local ViewProfileLink = require(GameJoinCard.Components.Actions.ViewProfileLink)

require(script.Parent.Types)

local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local AppPage = RobloxAppEnums.AppPage
local NotificationType = RobloxAppEnums.NotificationType
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local u107 = UDim.new(1, 0)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction

local function logBuildCardButton(a1, a2)
    -- Line: 40
    -- upvalues: useGameJoinCardAnalytics (val), FFlagSocialCarouselBuildPresence (val), AnalyticsConstants (val)
    -- types: a1: number, a2: string
    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
        a1,
        {
            friendId = a2,
            cardType = if not FFlagSocialCarouselBuildPresence then nil else AnalyticsConstants.JoinCardType.Build,
        }
    )
end

local function renderViewProfileLink(a1, a2)
    -- Line: 47
    -- upvalues: React (val), ViewProfileLink (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- types: a2: number
    return React.createElement(
        ViewProfileLink,
        {
            text = a1.text,
            onActivated = a1.onActivated,
            LayoutOrder = a2,
            testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--build-join-card-action-ViewProfile",
        }
    )
end

return function(a1)
    -- Line: 56
    -- upvalues: useNavigation (val), useRoactService (val), AppGuiService (val), FFlagSocialCarouselBuildPresence (val)
    -- upvalues: useDispatch (val), useAppPolicy (val), useLocalization (val), TextKeys (val), UserCtaAction (val)
    -- upvalues: FFlagEnableSplitPane (val), ButtonVariant (val), InputSize (val), u107 (val)
    -- upvalues: GameJoinCardButtonAction (val), useGameJoinCardAnalytics (val), AnalyticsConstants (val)
    -- upvalues: goToBuild (val), EnteredChatFromEntryPoint (val), ChatEntryPointNames (val), NotificationType (val)
    -- upvalues: renderViewProfileLink (val), AppPage (val)
    local userId = a1.userId
    local u3 = useNavigation()
    local u6 = useRoactService(AppGuiService)
    local u10 = if not FFlagSocialCarouselBuildPresence then nil else useDispatch()
    local v1 = useAppPolicy(function(a1) -- Line: 61
        return a1.getCanUsePlatformChat()
    end)
    local v2 = useLocalization({
        createInBuild = "Feature.Profile.Action.CreateInBuild",
        chat = TextKeys[UserCtaAction.Chat],
        viewProfile = TextKeys[UserCtaAction.ViewProfile],
    })
    local push = if not FFlagEnableSplitPane then u3.navigate else u3.push
    local v3 = {
        keepOpenOnActivate = true,
        id = UserCtaAction.GoToBuild,
        text = v2.createInBuild,
        variant = ButtonVariant.Emphasis,
        inputSize = InputSize.Medium,
        width = u107,
        onActivated = function()
            -- Line: 79
            -- upvalues: GameJoinCardButtonAction (upval), userId (val), useGameJoinCardAnalytics (upval)
            -- upvalues: FFlagSocialCarouselBuildPresence (upval), AnalyticsConstants (upval), a1 (val)
            -- upvalues: goToBuild (upval), u3 (val)
            local CreateInBuild = GameJoinCardButtonAction.CreateInBuild
            useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                CreateInBuild,
                {
                    friendId = userId,
                    cardType = if not FFlagSocialCarouselBuildPresence then
                        nil
                    else
                        AnalyticsConstants.JoinCardType.Build,
                }
            )

            a1.onClose()
            goToBuild(false, u3)
        end,
    }
    local v4 = {
        id = UserCtaAction.Chat,
        text = v2.chat,
        variant = ButtonVariant.Standard,
        inputSize = InputSize.Medium,
        width = u107,
        keepOpenOnActivate = a1.keepsOpenOnNavigation,
        onActivated = function()
            -- Line: 92
            -- upvalues: GameJoinCardButtonAction (upval), userId (val), useGameJoinCardAnalytics (upval)
            -- upvalues: FFlagSocialCarouselBuildPresence (upval), AnalyticsConstants (upval), u10 (val)
            -- upvalues: EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval), u6 (val)
            -- upvalues: NotificationType (upval)
            local Chat = GameJoinCardButtonAction.Chat
            useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                Chat,
                {
                    friendId = userId,
                    cardType = if not FFlagSocialCarouselBuildPresence then
                        nil
                    else
                        AnalyticsConstants.JoinCardType.Build,
                }
            )

            if FFlagSocialCarouselBuildPresence then
                u10(EnteredChatFromEntryPoint(ChatEntryPointNames.BuildJoinCard))
            end

            u6:BroadcastNotification(userId, NotificationType.LAUNCH_CONVERSATION)
        end,
    }
    local v5 = {
        id = UserCtaAction.ViewProfile,
        text = v2.viewProfile,
        keepOpenOnActivate = a1.keepsOpenOnNavigation,
        render = renderViewProfileLink,
        onActivated = function()
            -- Line: 105
            -- upvalues: GameJoinCardButtonAction (upval), userId (val), useGameJoinCardAnalytics (upval)
            -- upvalues: FFlagSocialCarouselBuildPresence (upval), AnalyticsConstants (upval), push (val)
            -- upvalues: AppPage (upval)
            local OpenProfileFromViewProfile = GameJoinCardButtonAction.OpenProfileFromViewProfile
            useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                OpenProfileFromViewProfile,
                {
                    friendId = userId,
                    cardType = if not FFlagSocialCarouselBuildPresence then
                        nil
                    else
                        AnalyticsConstants.JoinCardType.Build,
                }
            )

            push(
                AppPage.ProfilePlatform,
                {detail = userId}
            )
        end,
    }
    local v6 = {v3}

    if v1 then
        table.insert(v6, v4)
    end

    table.insert(v6, v5)

    return {actions = v6}
end
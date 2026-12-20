-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.ChatAction
-- Decompile time: 2.79 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local Foundation = require(Parent.Foundation)
local SocialCommon = require(Parent.SocialCommon)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local NotificationType = RobloxAppEnums.NotificationType
local FFlagGameJoinCardChatEntryPoint = require(GameJoinCard.Flags.FFlagGameJoinCardChatEntryPoint)
local FFlagMobileGameJoinCardServerChatWithName = require(GameJoinCard.Flags.FFlagMobileGameJoinCardServerChatWithName)
local GameJoinCardButtonAction = (require(GameJoinCard.Analytics.AnalyticsConstants)).GameJoinCardButtonAction
local useGameJoinCardAnalytics = require(GameJoinCard.Analytics.useGameJoinCardAnalytics)

require(script.Parent.Types)

local getTelemetryFields = require(script.Parent.getTelemetryFields)
local v1 = {}

v1[UserCtaAction.Chat] = function(a1)
    -- Line: 24
    -- upvalues: UserCtaAction (val), ButtonVariant (val), InputSize (val)
    -- upvalues: FFlagMobileGameJoinCardServerChatWithName (val), useGameJoinCardAnalytics (val)
    -- upvalues: GameJoinCardButtonAction (val), getTelemetryFields (val), FFlagGameJoinCardChatEntryPoint (val)
    -- upvalues: EnteredChatFromEntryPoint (val), ChatEntryPointNames (val), NotificationType (val)
    local v1 = {
        id = UserCtaAction.Chat,
        variant = ButtonVariant.Standard,
        inputSize = InputSize.Medium,
        width = UDim.new(1, 0),
    }
    local chatWithName = FFlagMobileGameJoinCardServerChatWithName and a1.localized.chatWithName
        or a1.localized[UserCtaAction.Chat]
    v1.text = chatWithName

    function v1.onActivated()
        -- Line: 33
        -- upvalues: a1 (val), useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval)
        -- upvalues: getTelemetryFields (upval), FFlagGameJoinCardChatEntryPoint (upval)
        -- upvalues: EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval), NotificationType (upval)
        if a1.userId == "" then
            return
        end

        useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.Chat, getTelemetryFields(a1))

        if FFlagGameJoinCardChatEntryPoint then
            a1.dispatch(EnteredChatFromEntryPoint(ChatEntryPointNames.GameJoinCard))
        end

        a1.guiService:BroadcastNotification(a1.userId, NotificationType.LAUNCH_CONVERSATION)
    end

    return v1
end

return v1
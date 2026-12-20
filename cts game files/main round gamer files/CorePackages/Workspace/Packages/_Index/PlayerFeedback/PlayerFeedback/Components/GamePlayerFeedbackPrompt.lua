-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Components.GamePlayerFeedbackPrompt
-- Decompile time: 5.25 ms

local PlayerFeedback = script:FindFirstAncestor("PlayerFeedback")
local Parent = PlayerFeedback.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InlinePrompt = require(Parent.AppBlox).InlinePrompt
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactServiceTags = require(Parent.RoactServiceTags)
local useRoactService = RobloxAppHooks.useRoactService
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local PlayerFeedbackEvents = require(PlayerFeedback.Analytics.Events.PlayerFeedbackEvents)
local GetFFlagEdpPlayerFeedbackPromptTitleOnly = (require(Parent.SharedFlags)).GetFFlagEdpPlayerFeedbackPromptTitleOnly
local Images = UIBlox.App.ImageSet.Images
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local ButtonType = UIBlox.App.Button.Enum.ButtonType

return function(a1)
    -- Line: 26
    -- upvalues: useLocalization (val), GetFFlagEdpPlayerFeedbackPromptTitleOnly (val), useRoactService (val)
    -- upvalues: AppEventIngestService (val), React (val), PlayerFeedbackEvents (val), InlinePrompt (val), Images (val)
    -- upvalues: ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        buttonLabelKey = "PlayerFeedbacks.VoteForm.PromptBanner.GiveFeedbackButton",
        messageKey = "PlayerFeedbacks.VoteForm.PromptBanner.Message",
        titleKey = "PlayerFeedbacks.VoteForm.PromptBanner.Title",
        titleOnlyKey = if not GetFFlagEdpPlayerFeedbackPromptTitleOnly() then
            nil
        else
            "PlayerFeedbacks.VoteForm.PromptBanner.TitleOnly",
    })
    local u13 = useRoactService(AppEventIngestService)
    local useCallback = React.useCallback
    local v2 = {u13, a1.placeId, a1.onButtonClick}
    local v3 = useCallback(
        function() -- Line: 36; upvalues: PlayerFeedbackEvents (upval), u13 (val), a1 (val)
            PlayerFeedbackEvents.ClickPlayerFeedbackPromptCta(u13, a1.placeId)
            a1.onButtonClick()
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {u13, a1.placeId, a1.onDimiss}
    local v5 = useCallback_2(
        function() -- Line: 41; upvalues: PlayerFeedbackEvents (upval), u13 (val), a1 (val)
            PlayerFeedbackEvents.DismissPlayerFeedbackPrompt(u13, a1.placeId)
            a1.onDimiss()
        end,
        v4
    )
    local useEffect = React.useEffect
    local v6 = {u13, a1.placeId}

    useEffect(
        function() -- Line: 46; upvalues: PlayerFeedbackEvents (upval), u13 (val), a1 (val)
            PlayerFeedbackEvents.PlayerFeedbackPromptMounted(u13, a1.placeId)
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y}
    local v7 = if not a1.width then
        UDim2.new(1, 0, 0, 0)
    else
        UDim2.new(0, a1.width, 0, 0)
    v6.Size = v7
    v6.LayoutOrder = a1.LayoutOrder
    v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        showDismiss = true,
        iconImage = if not GetFFlagEdpPlayerFeedbackPromptTitleOnly() then Images["icons/menu/platformChatOff"] else nil,
    }
    local titleOnlyKey = if not GetFFlagEdpPlayerFeedbackPromptTitleOnly() then
        v1.titleKey
    else
        v1.titleOnlyKey
    v8.titleMessage = titleOnlyKey
    v8.sublineMessage = if not GetFFlagEdpPlayerFeedbackPromptTitleOnly() then v1.messageKey else nil
    v8.buttonProps = {
        text = v1.buttonLabelKey,
        buttonType = ButtonType.Secondary,
        standardSize = StandardButtonSize.XSmall,
        onActivated = v3,
    }
    v8.onDismiss = v5
    v8.backgroundTransparency = a1.backgroundTransparency
    v8.backgroundColor3 = a1.backgroundColor3
    v7.InlinePrompt = createElement_2(InlinePrompt, v8)

    return createElement("Frame", v6, v7)
end
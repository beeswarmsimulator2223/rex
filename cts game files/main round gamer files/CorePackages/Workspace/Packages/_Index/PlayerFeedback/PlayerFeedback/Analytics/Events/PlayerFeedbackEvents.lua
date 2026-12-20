-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Analytics.Events.PlayerFeedbackEvents
-- Decompile time: 7.46 ms

local Parent = script:FindFirstAncestor("PlayerFeedback").Parent
local Constants = require(script.Parent.Parent.Constants)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local mutedError = require(Parent.Loggers).mutedError
local u32 = t.optional(
    t.strictInterface({categoryType = t.optional(t.string), value = t.optional(t.string)})
)

local function gamePlayerFeedbackEvent(a1)
    -- Line: 12
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val)
    return function(a1_2, a2, a3)
        -- Line: 13
        -- upvalues: u32 (upval), mutedError (upval), Cryo (upval), Constants (upval), a1 (val)
        local v1, v2 = u32(a3)

        if not v1 then
            mutedError(v2)
        end

        local v3 = {placeId = a2}

        if a3 then
            v3 = Cryo.Dictionary.join(v3, a3)
        end

        a1_2:sendEventDeferred(Constants.Context.GamePlayerFeedback, a1, v3)
    end
end

local v1 = {}
local ClickPlayerFeedbackPromptCta = Constants.EventNames.ClickPlayerFeedbackPromptCta

function v1.ClickPlayerFeedbackPromptCta(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), ClickPlayerFeedbackPromptCta (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, ClickPlayerFeedbackPromptCta, v3)
end

local PlayerFeedbackPromptMounted = Constants.EventNames.PlayerFeedbackPromptMounted

function v1.PlayerFeedbackPromptMounted(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), PlayerFeedbackPromptMounted (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, PlayerFeedbackPromptMounted, v3)
end

local DismissPlayerFeedbackPrompt = Constants.EventNames.DismissPlayerFeedbackPrompt

function v1.DismissPlayerFeedbackPrompt(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), DismissPlayerFeedbackPrompt (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, DismissPlayerFeedbackPrompt, v3)
end

local PlayerFeedbackFormModalMounted = Constants.EventNames.PlayerFeedbackFormModalMounted

function v1.PlayerFeedbackFormModalMounted(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), PlayerFeedbackFormModalMounted (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, PlayerFeedbackFormModalMounted, v3)
end

local DismissPlayerFeedbackFormModal = Constants.EventNames.DismissPlayerFeedbackFormModal

function v1.DismissPlayerFeedbackFormModal(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), DismissPlayerFeedbackFormModal (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, DismissPlayerFeedbackFormModal, v3)
end

local ClickPlayerFeedbackFormModalDisclaimer = Constants.EventNames.ClickPlayerFeedbackFormModalDisclaimer

function v1.ClickPlayerFeedbackFormModalDisclaimer(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), ClickPlayerFeedbackFormModalDisclaimer (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, ClickPlayerFeedbackFormModalDisclaimer, v3)
end

local ClickPlayerFeedbackFormAbuseReportPrompt = Constants.EventNames.ClickPlayerFeedbackFormAbuseReportPrompt

function v1.ClickPlayerFeedbackFormAbuseReportPrompt(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val)
    -- upvalues: ClickPlayerFeedbackFormAbuseReportPrompt (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, ClickPlayerFeedbackFormAbuseReportPrompt, v3)
end

local TogglePlayerFeedbackFormModalReason = Constants.EventNames.TogglePlayerFeedbackFormModalReason

function v1.TogglePlayerFeedbackFormModalReason(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), TogglePlayerFeedbackFormModalReason (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, TogglePlayerFeedbackFormModalReason, v3)
end

local FocusPlayerFeedbackFormModalComment = Constants.EventNames.FocusPlayerFeedbackFormModalComment

function v1.FocusPlayerFeedbackFormModalComment(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), FocusPlayerFeedbackFormModalComment (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, FocusPlayerFeedbackFormModalComment, v3)
end

local ClickPlayerFeedbackFormModalSubmit = Constants.EventNames.ClickPlayerFeedbackFormModalSubmit

function v1.ClickPlayerFeedbackFormModalSubmit(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val), ClickPlayerFeedbackFormModalSubmit (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, ClickPlayerFeedbackFormModalSubmit, v3)
end

local SubmitPlayerFeedbackFailCommentValidation = Constants.EventNames.SubmitPlayerFeedbackFailCommentValidation

function v1.SubmitPlayerFeedbackFailCommentValidation(a1, a2, a3)
    -- Line: 13
    -- upvalues: u32 (val), mutedError (val), Cryo (val), Constants (val)
    -- upvalues: SubmitPlayerFeedbackFailCommentValidation (val)
    local v1, v2 = u32(a3)

    if not v1 then
        mutedError(v2)
    end

    local v3 = {placeId = a2}

    if a3 then
        v3 = Cryo.Dictionary.join(v3, a3)
    end

    a1:sendEventDeferred(Constants.Context.GamePlayerFeedback, SubmitPlayerFeedbackFailCommentValidation, v3)
end

return v1
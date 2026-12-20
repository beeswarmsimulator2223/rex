-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Composer.useCommentsComposerViewModel
-- Decompile time: 16.36 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useEventCallback = require(Parent.ReactUtils).useEventCallback
local FIntMomentsCommentMaxLength = require(Moments.Flags.FIntMomentsCommentMaxLength)
local GetCommentCollectionStore = require(Moments.Components.Comments.GetCommentCollectionStore)
local getCommentsListCoordinator = require(Moments.Components.Comments.List.getCommentsListCoordinator)

require(script.Parent.CommentsComposerView)

local normalizeCommentText = require(script.Parent.normalizeCommentText)
local truncateToMaxLength = require(script.Parent.truncateToMaxLength)
local useLocalization = Localization.Hooks.useLocalization
local u51 = {
    textFilterRejected = "Feature.Moments.Label.CommentRejectedByFilter",
    rateLimited = "Feature.Moments.Label.CommentRateLimited",
    submissionFailed = "Feature.Moments.Label.CommentPostFailed",
    outcomeUnknown = "Feature.Moments.Label.CommentPostOutcomeUnknown",
    commentsDisabled = "Feature.Moments.Label.CommentsTurnedOff",
    writeNotAllowed = "Feature.Moments.Label.CommentNotAllowed",
    momentUnavailable = "Feature.Moments.Label.MomentNoLongerAvailable",
    signInRequired = "Feature.Moments.Label.CommentSignInRequired",
    commentsOff = "Feature.Moments.Label.CommentingUnavailable",
}
local u52 = {
    TextFilterRejected = "textFilterRejected",
    RateLimited = "rateLimited",
    CommentsDisabledByCreator = "commentsDisabled",
    ViewerNotEligibleToWrite = "writeNotAllowed",
    ViewerNotEligibleToRead = "momentUnavailable",
    MomentUnavailable = "momentUnavailable",
    AuthenticationRequired = "signInRequired",
    CommentsEndpointDisabled = "commentsOff",
    CommentsEndpointNotImplemented = "commentsOff",
    SubmissionOutcomeUnknown = "outcomeUnknown",
}

local function getSubmissionErrorMessageName(a1) -- Line: 54; upvalues: u52 (val); types: a1: string
    return u52[a1] or "submissionFailed"
end

local function isBlank(a1) -- Line: 58; upvalues: normalizeCommentText (val); types: a1: string
    return normalizeCommentText(a1) == ""
end

return function(a1)
    -- Line: 62
    -- upvalues: React (val), useLocalization (val), u51 (val), GetCommentCollectionStore (val), SignalsReact (val)
    -- upvalues: getCommentsListCoordinator (val), u52 (val), normalizeCommentText (val)
    -- upvalues: FIntMomentsCommentMaxLength (val), truncateToMaxLength (val), useEventCallback (val)
    -- types: a1: table
    local u24, v1
    local u4, u5 = React.useState("")
    local v2, u10 = React.useBinding("")
    local v3 = {u10}
    local u16 = React.useCallback(
        function(a1) -- Line: 67; upvalues: u5 (val), u10 (val); types: a1: string
            u5(a1)
            u10(a1)
        end,
        v3
    )
    local v4 = useLocalization(u51)
    v3, u24 = React.useState(nil)
    local u27 = GetCommentCollectionStore(false)
    local useMemo = React.useMemo
    local v5 = {u27, a1.feedItemId}
    local v6 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 74; upvalues: u27 (val), a1 (val)
                return u27.getState(a1.feedItemId)
            end,
            v5
        ))
    )
    local u41 = getCommentsListCoordinator(false)
    local submissionError = v6.submissionError
    local v7 = SignalsReact.useSignalState(u41.getPostCooldownUntilMs)
    local v8 = DateTime.now().UnixTimestampMillis < v7
    local useEffect = React.useEffect
    local v9 = {}
    local feedItemId = a1.feedItemId
    local errorCode = if submissionError == nil then nil else submissionError.errorCode
    local text = if submissionError == nil then nil else submissionError.text
    v9[1] = u27
    v9[2] = feedItemId
    v9[3] = u16
    v9[4] = errorCode
    v9[5] = text

    useEffect(
        function()
            -- Line: 84
            -- upvalues: submissionError (val), u16 (val), u24 (val), u52 (upval), u27 (val), a1 (val)
            if submissionError == nil then
                return
            end

            u16(submissionError.text)

            local errorCode = submissionError.errorCode
            u24(u52[errorCode] or "submissionFailed")
            u27.clearSubmissionError(a1.feedItemId)
        end,
        v9
    )

    local u103 = not (v6.pendingSubmission ~= nil)

    if u103 then
        u103 = not (normalizeCommentText(u4) == "")
    end

    if v8 then
        u103 = false
    end

    local v10 = {u16}
    v9 = React.useCallback(
        function(a1)
            -- Line: 106
            -- upvalues: u16 (val), FIntMomentsCommentMaxLength (upval), truncateToMaxLength (upval), u24 (val)
            -- types: a1: string
            u16(if not (FIntMomentsCommentMaxLength > 0) then a1 else truncateToMaxLength(a1, FIntMomentsCommentMaxLength))
            u24(nil)
        end,
        v10
    )
    local v11 = useEventCallback(function()
        -- Line: 113
        -- upvalues: u103 (ref), u41 (val), a1 (val), normalizeCommentText (upval), u4 (val), u16 (val), u24 (val)
        if not u103 then
            return
        end

        if u41.submitComment(a1.feedItemId, a1.sessionId, normalizeCommentText(u4)) then
            u16("")
            u24(nil)
        end
    end)
    v10 = if not v8 then v3 else if v3 ~= nil then v3 else "rateLimited"

    return {
        text = v2,
        isInputDisabled = v1,
        isSubmitEnabled = u103,
        errorMessage = if v10 == nil then nil else v4[v10],
        onTextChanged = v9,
        onSubmit = v11,
    }
end
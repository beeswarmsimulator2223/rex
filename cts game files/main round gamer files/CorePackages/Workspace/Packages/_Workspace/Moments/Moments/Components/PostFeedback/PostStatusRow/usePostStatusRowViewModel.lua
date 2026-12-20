-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusRow.usePostStatusRowViewModel
-- Decompile time: 1.47 ms

local Moments = script:FindFirstAncestor("Moments")
require(script.Parent.PostStatusRowView)

local usePendingMomentRecord = require(Moments.Components.PostFeedback.usePendingMomentRecord)
local usePostingProgress = require(Moments.Components.PostFeedback.usePostingProgress)
local usePostFeedbackStrings = require(Moments.Components.PostFeedback.usePostFeedbackStrings)

return function(a1)
    -- Line: 18
    -- upvalues: usePendingMomentRecord (val), usePostFeedbackStrings (val), usePostingProgress (val)
    -- types: a1: table
    local v1 = usePendingMomentRecord(a1.momentId)
    local v2 = if v1 == nil then nil else v1.status or "Posting"
    local v3 = usePostFeedbackStrings()
    local v4 = usePostingProgress(if v1 == nil then nil else v1.startedAtClock)

    if v2 == "Moderated" then
        return {
            variant = "moderated",
            title = v3.moderatedTitle,
            body = v3.moderatedBody,
            LayoutOrder = a1.LayoutOrder,
        }
    end

    if v2 == "Posting" then
        return {
            variant = "posting",
            title = v3.postingTitle,
            body = v3.postingBody,
            progress = v4,
            LayoutOrder = a1.LayoutOrder,
        }
    end

    return nil
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusBadge.usePostStatusBadgeViewModel
-- Decompile time: 1.78 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)

require(script.Parent.PostStatusBadgeView)

local usePendingMomentRecord = require(Moments.Components.PostFeedback.usePendingMomentRecord)
local usePostFeedbackStrings = require(Moments.Components.PostFeedback.usePostFeedbackStrings)

return function(a1)
    -- Line: 19
    -- upvalues: usePendingMomentRecord (val), usePostFeedbackStrings (val), BuilderIcons (val)
    -- types: a1: table
    local v1 = usePendingMomentRecord(a1.momentId)
    local v2 = if v1 == nil then nil else v1.status or "Posting"
    local v3 = usePostFeedbackStrings()

    if v2 == "Moderated" then
        return {
            label = v3.moderatedBadge,
            icon = BuilderIcons.Icon.TriangleExclamation,
            ZIndex = a1.ZIndex,
        }
    end

    if v2 == "Posting" then
        return {label = v3.postingBadge, ZIndex = a1.ZIndex}
    end

    return nil
end
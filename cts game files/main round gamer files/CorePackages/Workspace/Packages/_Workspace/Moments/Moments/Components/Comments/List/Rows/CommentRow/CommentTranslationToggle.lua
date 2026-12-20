-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentTranslationToggle
-- Decompile time: 2.61 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local u21 = {
    seeTranslation = "Feature.Moments.Action.CommentSeeTranslation",
    seeOriginal = "Feature.Moments.Action.CommentSeeOriginal",
}

local function nonEmpty(a1) -- Line: 20; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: useLocalization (val), u21 (val), React (val), Foundation (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization(u21)

    if not a1.isShowingTranslation then
        local seeTranslation = v2.seeTranslation
        v1 = (if seeTranslation == nil then nil else if seeTranslation == "" then nil else seeTranslation)
            or "See translation"
    else
        local seeOriginal = v2.seeOriginal
        v1 = (if seeOriginal == nil then nil else if seeOriginal == "" then nil else seeOriginal)
            or "See original"
    end

    local onToggle = a1.onToggle
    local commentId = a1.commentId

    return React.createElement(
        Foundation.Button,
        {
            text = v1,
            size = InputSize.XSmall,
            variant = ButtonVariant.Utility,
            onActivated = React.useCallback(
                function() -- Line: 40; upvalues: onToggle (val), commentId (val)
                    onToggle(commentId)
                end,
                {onToggle, commentId}
            ),
            LayoutOrder = a1.LayoutOrder,
            testId = ("moments-comment-translation-toggle-%*"):format(commentId),
        }
    )
end)
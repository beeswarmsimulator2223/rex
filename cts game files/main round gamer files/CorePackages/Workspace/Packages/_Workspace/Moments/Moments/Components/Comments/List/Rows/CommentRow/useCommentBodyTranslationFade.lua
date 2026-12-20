-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentBodyTranslationFade
-- Decompile time: 2.90 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.Foundation)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FFlagMomentsCommentTranslation = require(Moments.Flags.FFlagMomentsCommentTranslation)

require(script.Parent.Parent.CommentRowTypes)

local u25 = {duration = 0.15, easingStyle = Enum.EasingStyle.Quad}

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: FFlagMomentsCommentTranslation (val), React (val), ReactOtter (val), u25 (val)
    -- types: a1: string
    if not FFlagMomentsCommentTranslation then
        return a3
    end

    local u7 = React.useRef(nil)
    local v1 = React.useCallback(
        function(a1) -- Line: 40; upvalues: u7 (val), ReactOtter (upval), u25 (upval); types: a1: number
            local current = u7.current

            if a1 >= 1 and current ~= nil then
                current((ReactOtter.ease(0, u25)))
            end
        end,
        {}
    )
    local u17, u18 = ReactOtter.useAnimatedBinding(0, v1)
    u7.current = u18
    local u22 = React.useRef({commentId = a1, translationState = a2})
    local v2 = {a1, a2}

    React.useLayoutEffect(
        function() -- Line: 50; upvalues: u22 (val), a1 (val), a2 (val), u18 (val), ReactOtter (upval)
            local current = u22.current
            u22.current = {commentId = a1, translationState = a2}

            if current.commentId ~= a1 then
                u18((ReactOtter.instant(0)))
                return
            end

            if current.translationState ~= nil and a2 ~= nil and current.translationState ~= a2 then
                u18((ReactOtter.instant(1)))
            end
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 64; upvalues: React (upval), a3 (val), u17 (val)
            return React.joinBindings({style = a3, fade = u17}):map(function(a1) -- Line: 65
                local style = a1.style
                local v1 = style.Transparency or 0

                return {Color3 = style.Color3, Transparency = v1 + (1 - v1) * a1.fade}
            end)
        end,
        {a3, u17}
    )
end
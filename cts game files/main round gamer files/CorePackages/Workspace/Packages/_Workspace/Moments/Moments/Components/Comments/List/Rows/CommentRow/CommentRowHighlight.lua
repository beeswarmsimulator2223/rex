-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentRowHighlight
-- Decompile time: 6.01 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local CommentLongPressTiming = require(script.Parent.CommentLongPressTiming)
local useTokens = Foundation.Hooks.useTokens
local u26 = {duration = 0.08, easingStyle = Enum.EasingStyle.Quad}
local u28 = {duration = 0.15, easingStyle = Enum.EasingStyle.Quad}

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), ReactOtter (val), React (val), CommentLongPressTiming (val), u26 (val), u28 (val)
    -- upvalues: FFlagMomentsEngagementToasts (val), Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = ReactOtter.useAnimatedBinding(0)
    local useEffect = React.useEffect
    local v3 = {a1.phase}

    useEffect(
        function()
            -- Line: 34
            -- upvalues: a1 (val), CommentLongPressTiming (upval), u7 (val), ReactOtter (upval), u26 (upval)
            -- upvalues: u28 (upval)
            if a1.phase == "Charging" then
                local u6 = task.delay(
                    CommentLongPressTiming.CHARGE_DELAY_SECONDS,
                    function() -- Line: 37; upvalues: u7 (upval), ReactOtter (upval), CommentLongPressTiming (upval)
                        u7(
                            ReactOtter.ease(
                                1,
                                {
                                    duration = CommentLongPressTiming.HOLD_SECONDS
                                        - CommentLongPressTiming.CHARGE_DELAY_SECONDS,
                                    easingStyle = Enum.EasingStyle.Sine,
                                }
                            )
                        )
                    end
                )
                return function() -- Line: 43; upvalues: u6 (val)
                    task.cancel(u6)
                end
            end

            u7(ReactOtter.ease(if a1.phase ~= "Active" then 0 else 1, if a1.phase ~= "Active" then u28 else u26))

            return nil
        end,
        v3
    )

    local Shift_200 = v1.Color.Shift.Shift_200
    local v4 = v2:map(function(a1) -- Line: 57; upvalues: Shift_200 (val); types: a1: number
        return {
            Color3 = Shift_200.Color3,
            Transparency = math.lerp(1, Shift_200.Transparency, a1),
        }
    end)
    local restStyle = if not FFlagMomentsEngagementToasts then nil else a1.restStyle

    if restStyle ~= nil then
        local Color3 = restStyle.Color3

        if not Color3 then
            Color3 = Shift_200.Color3
        end

        local u30 = restStyle.Transparency or 1
        v4 = v2:map(function(a1) -- Line: 67; upvalues: Color3 (val), Shift_200 (val), u30 (val); types: a1: number
            return {
                Color3 = Color3:Lerp(Shift_200.Color3, a1),
                Transparency = math.lerp(u30, Shift_200.Transparency, a1),
            }
        end)
    end

    return React.createElement(
        Foundation.View,
        {
            ZIndex = 0,
            tag = {["size-full radius-medium"] = true, ["shadow-raised-100"] = a1.phase == "Active"},
            backgroundStyle = v4,
            testId = ("moments-comment-highlight-%*"):format(a1.commentId),
        }
    )
end)
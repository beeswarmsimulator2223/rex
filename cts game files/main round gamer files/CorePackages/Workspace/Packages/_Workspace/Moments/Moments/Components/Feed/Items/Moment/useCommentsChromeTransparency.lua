-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.useCommentsChromeTransparency
-- Decompile time: 3.04 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local u29 = {
    duration = (require(script.Parent.MomentContext)).SCRUB_FADE_SECONDS,
    easingStyle = Enum.EasingStyle.Quad,
}

return function(a1)
    -- Line: 26
    -- upvalues: React (val), getCommentsSheetStore (val), Signals (val), SignalsReact (val), ReactOtter (val)
    -- upvalues: u29 (val)
    -- types: a1: string?
    local u15
    local v1 = {a1 or false}
    local u10 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 27; upvalues: getCommentsSheetStore (upval), Signals (upval), a1 (val)
                local u2 = getCommentsSheetStore(false)
                return Signals.createComputed(function(a1_2) -- Line: 29; upvalues: a1 (upval), u2 (val)
                    local v1 = false

                    if a1 ~= nil then
                        v1 = u2.getIsOpen(a1_2) and (u2.getFeedItemId(a1_2)) == a1
                    end

                    return v1
                end)
            end,
            v1
        ))
    )
    v1, u15 = React.useState(u10)
    local v2 = React.useCallback(
        function(a1) -- Line: 37; upvalues: u15 (val); types: a1: number
            if a1 <= 0 then
                u15(false)
            end
        end,
        {}
    )
    local v3 = if not u10 then 0 else 1
    local v4, u30 = ReactOtter.useAnimatedBinding(v3, v2)
    local v5 = {u10}

    React.useEffect(
        function() -- Line: 44; upvalues: u10 (val), u15 (val), u30 (val), ReactOtter (upval), u29 (upval)
            if u10 then
                u15(true)
            end

            local v1 = if not u10 then 0 else 1
            u30(ReactOtter.ease(v1, u29))
        end,
        v5
    )

    if not u10 and not v1 then
        return nil
    end

    return v4
end
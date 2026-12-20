-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.useIsSettledActiveMoment
-- Decompile time: 1.77 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local VerticalPager = require(Moments.Components.VerticalPager)
local useFeedOptional = (require(Moments.Components.Feed.FeedContext)).useFeedOptional

return function()
    -- Line: 12
    -- upvalues: VerticalPager (val), useFeedOptional (val), React (val), Signals (val), SignalsReact (val)
    local u2 = VerticalPager.useVerticalPager()
    local item = VerticalPager.usePagerItem().item
    local v1 = useFeedOptional()
    local v2 = {u2, item}
    local isActiveFeed = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 17; upvalues: Signals (upval), item (val), u2 (val)
                return Signals.createComputed(function(a1) -- Line: 18; upvalues: item (upval), u2 (upval)
                    local v1 = false

                    if item ~= nil then
                        v1 = (u2.store.getCurrentItem(a1)) == item
                    end

                    return v1
                end)
            end,
            v2
        ))
    )

    if isActiveFeed then
        isActiveFeed = false

        if v1 ~= nil then
            isActiveFeed = v1.isActiveFeed
        end
    end

    return isActiveFeed
end
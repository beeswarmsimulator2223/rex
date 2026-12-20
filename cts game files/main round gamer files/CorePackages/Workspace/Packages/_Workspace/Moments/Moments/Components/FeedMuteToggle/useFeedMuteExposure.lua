-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.useFeedMuteExposure
-- Decompile time: 1.20 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local FStringMomentsFeedMuteIxpLayer = require(Moments.Flags.FStringMomentsFeedMuteIxpLayer)
local useIsSettledActiveMoment = require(script.Parent.useIsSettledActiveMoment)

return function()
    -- Line: 11
    -- upvalues: useIsSettledActiveMoment (val), React (val), MomentsCommon (val), FStringMomentsFeedMuteIxpLayer (val)
    local u1 = useIsSettledActiveMoment()
    local u5 = React.useRef(false)
    local v1 = {u1}

    React.useEffect(
        function()
            -- Line: 15
            -- upvalues: u5 (val), u1 (val), MomentsCommon (upval), FStringMomentsFeedMuteIxpLayer (upval)
            local current = u5.current
            u5.current = u1

            if u1 and not current then
                MomentsCommon.Utils.logMomentsLayerExposure(FStringMomentsFeedMuteIxpLayer)
            end
        end,
        v1
    )
end
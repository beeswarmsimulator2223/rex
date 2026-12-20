-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.useSocialCarouselLoadTimer
-- Decompile time: 1.16 ms

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useLoadingTimers = require(Parent.SocialLuaAnalytics).Analytics.Timing.useLoadingTimers

return function(a1) -- Line: 10; upvalues: useLoadingTimers (val), React (val), Cryo (val); types: a1: function
    local u3 = useLoadingTimers({})
    local u7 = React.useRef({})
    local v1 = React.useCallback(
        function(a1_2) -- Line: 16; upvalues: u7 (val), Cryo (upval), u3 (val), a1 (val); types: a1_2: string
            if u7.current[a1_2] then
                return
            end

            u7.current = Cryo.Dictionary.join(
                u7.current,
                {[a1_2] = true}
            )
            a1(a1_2, (u3.getTime("carouselLoadingTime")))
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 29; upvalues: u3 (val)
            u3.start("carouselLoadingTime")
        end,
        {}
    )

    return {onSuccessfulRender = v1}
end
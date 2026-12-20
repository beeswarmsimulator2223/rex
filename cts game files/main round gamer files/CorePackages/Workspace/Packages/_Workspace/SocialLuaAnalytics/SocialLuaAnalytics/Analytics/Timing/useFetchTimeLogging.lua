-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Timing.useFetchTimeLogging
-- Decompile time: 1.60 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local React = require(Parent.React)
local useLoadingTimers = require(script.Parent.useLoadingTimers)

return function(a1) -- Line: 26; upvalues: useLoadingTimers (val), React (val); types: a1: table
    local u3 = useLoadingTimers({})
    local u7 = React.useRef("")
    local loading = a1.loading
    local error = a1.error
    local useEffect = React.useEffect
    local v1 = {a1.timerKey, loading, error}

    useEffect(
        function() -- Line: 33; upvalues: loading (val), u7 (val), u3 (val), a1 (val), error (val)
            if loading then
                u7.current = u3.start(a1.timerKey)
            end

            if not loading and u7.current == a1.timerKey then
                local v1 = u3.stop(a1.timerKey)
                u7.current = ""

                if error then
                    a1.onError(v1, a1.timerKey)
                    return
                end

                a1.onSuccess(v1, a1.timerKey)
            end
        end,
        v1
    )
end
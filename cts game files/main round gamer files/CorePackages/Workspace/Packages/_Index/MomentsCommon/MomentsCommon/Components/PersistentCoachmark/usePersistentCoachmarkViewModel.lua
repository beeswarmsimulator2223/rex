-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.PersistentCoachmark.usePersistentCoachmarkViewModel
-- Decompile time: 2.47 ms

local Parent = script.Parent.Parent.Parent
require(Parent.Utils.createCoachmarkImpressionCache)

local Parent_2 = Parent.Parent
local React = require(Parent_2.React)

return function(a1) -- Line: 42; upvalues: React (val); types: a1: table
    local impressionCache = a1.impressionCache
    local onSessionHandled = a1.onSessionHandled
    local autoDismissSeconds = a1.autoDismissSeconds
    local u8 = React.useMemo(
        function() -- Line: 49; upvalues: a1 (val), impressionCache (val)
            if a1.isSessionHandled then
                return false
            end

            local v1 = impressionCache.getValue()
            local v2 = false

            if v1 >= 0 then
                v2 = v1 < a1.maxImpressions
            end

            return v2
        end,
        {}
    )
    local u12, u13 = React.useState(u8)
    local u17 = React.useRef(false)
    local u21 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 63; upvalues: u8 (val), u17 (val), impressionCache (val), onSessionHandled (val), a1 (val)
            if u8 and not u17.current then
                u17.current = true
                impressionCache.incrementValue()
                onSessionHandled()

                if a1.onImpression ~= nil then
                    a1.onImpression()
                end
            end
        end,
        {}
    )

    local v1 = {u12, autoDismissSeconds}
    React.useEffect(
        function() -- Line: 74; upvalues: u12 (val), autoDismissSeconds (val), u21 (val), u13 (val)
            if u12 and autoDismissSeconds ~= nil then
                u21.current = task.delay(
                    autoDismissSeconds,
                    function() -- Line: 79; upvalues: u13 (upval)
                        u13(false)
                    end
                )
                return function() -- Line: 83; upvalues: u21 (upval)
                    if u21.current ~= nil then
                        task.cancel(u21.current)

                        u21.current = nil
                    end
                end
            end
        end,
        v1
    )

    return {
        isOpen = u12,
        onClose = React.useCallback(
            function() -- Line: 92; upvalues: impressionCache (val), a1 (val), u13 (val)
                impressionCache.dismissValue()

                if a1.onDismissed ~= nil then
                    a1.onDismissed()
                end

                u13(false)
            end,
            {}
        ),
    }
end
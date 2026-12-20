-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.useDeeplinkTapListener
-- Decompile time: 1.35 ms

local NotificationsCommon = script:FindFirstAncestor("NotificationsCommon")
local Parent = NotificationsCommon.Parent
local React = require(Parent.React)
local DeeplinkTapListeners = require(NotificationsCommon.DeeplinkTapListeners)

return function(a1) -- Line: 9; upvalues: React (val), DeeplinkTapListeners (val)
    local u4 = React.useRef(a1)
    local v1 = {a1}

    React.useLayoutEffect(
        function() -- Line: 13; upvalues: u4 (val), a1 (val)
            u4.current = a1
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 17; upvalues: DeeplinkTapListeners (upval), u4 (val)
            return DeeplinkTapListeners.connect(function(a1) -- Line: 18; upvalues: u4 (upval)
                u4.current(a1)
            end)
        end,
        {}
    )
end
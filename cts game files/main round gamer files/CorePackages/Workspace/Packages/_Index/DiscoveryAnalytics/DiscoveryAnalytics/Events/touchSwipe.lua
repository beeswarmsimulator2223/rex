-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.touchSwipe
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("DiscoveryAnalytics")).Parent
local ArgCheck = require(Parent.ArgCheck)
local u9 = {
    [Enum.SwipeDirection.Up] = "up",
    [Enum.SwipeDirection.Right] = "right",
    [Enum.SwipeDirection.Down] = "down",
    [Enum.SwipeDirection.Left] = "left",
}

return function(a1, a2, a3, a4, a5) -- Line: 17; upvalues: ArgCheck (val), u9 (val)
    ArgCheck.isType(a2, "string", "eventContext")
    ArgCheck.isType(a3, "string", "elementName")

    local v1 = {elt = a3, dir = u9[a4]}

    if a5 ~= nil then
        ArgCheck.isType(a5, "string", "extraData")

        v1.cstm = a5
    end

    a1:setRBXEventStream(a2, "touchSwipe", v1)
end
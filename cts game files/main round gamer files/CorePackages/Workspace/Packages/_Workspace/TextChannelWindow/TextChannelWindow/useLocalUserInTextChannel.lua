-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useLocalUserInTextChannel
-- Decompile time: 2.59 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local isLocalUserInTextChannel = require(script.Parent.isLocalUserInTextChannel)

return function(a1, a2)
    -- Line: 12
    -- upvalues: React (val), isLocalUserInTextChannel (val), useEventConnection (val)
    -- types: a1: userdata?, a2: string
    local v1, u6 = React.useState(function()
        -- Line: 13
        -- upvalues: isLocalUserInTextChannel (upval), a1 (val), a2 (val)
        return isLocalUserInTextChannel(a1, a2)
    end)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 18; upvalues: u6 (val), isLocalUserInTextChannel (upval), a1 (val), a2 (val)
            u6(isLocalUserInTextChannel(a1, a2))
        end,
        v2
    )

    local function onMembershipChanged()
        -- Line: 22
        -- upvalues: u6 (val), isLocalUserInTextChannel (upval), a1 (val), a2 (val)
        u6(isLocalUserInTextChannel(a1, a2))
    end

    useEventConnection(
        if not a1 then nil else a1.ChildAdded,
        onMembershipChanged,
        {a1, a2}
    )

    useEventConnection(
        if not a1 then nil else a1.ChildRemoved,
        onMembershipChanged,
        {a1, a2}
    )

    return v1
end
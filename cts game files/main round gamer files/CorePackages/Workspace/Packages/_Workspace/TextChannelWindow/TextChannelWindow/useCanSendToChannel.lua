-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useCanSendToChannel
-- Decompile time: 4.14 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local findLocalTextSource = require(script.Parent.findLocalTextSource)

return {
    useCanSendToChannel = function(a1, a2)
        -- Line: 8
        -- upvalues: React (val), findLocalTextSource (val), useEventConnection (val)
        -- types: a1: userdata?, a2: string?
        local u51
        local u5, u6 = React.useState(function() -- Line: 9; upvalues: findLocalTextSource (upval), a1 (val), a2 (val)
            return findLocalTextSource(a1, a2)
        end)
        local v1 = {a1, a2}
        local v2 = React.useCallback(
            function() -- Line: 13; upvalues: u6 (val), findLocalTextSource (upval), a1 (val), a2 (val)
                u6(findLocalTextSource(a1, a2))
            end,
            v1
        )

        React.useEffect(
            v2,
            {v2}
        )

        useEventConnection(
            if not a1 then nil else a1.ChildAdded,
            v2,
            {v2}
        )

        useEventConnection(
            if not a1 then nil else a1.ChildRemoved,
            v2,
            {v2}
        )

        v1, u51 = React.useState(function() -- Line: 23; upvalues: a1 (val), a2 (val), u5 (val)
            if a1 ~= nil and a2 ~= nil then
                local CanSend = false

                if u5 ~= nil then
                    CanSend = u5.CanSend
                end

                return CanSend
            end

            return true
        end)
        local v3 = {a1, a2, u5}

        React.useEffect(
            function() -- Line: 32; upvalues: u51 (val), a1 (val), a2 (val), u5 (val)
                local CanSend

                if a1 == nil then
                    CanSend = true
                elseif a2 ~= nil then
                    CanSend = false

                    if u5 ~= nil then
                        CanSend = u5.CanSend
                    end
                else
                    CanSend = true
                end

                u51(CanSend)
            end,
            v3
        )

        local v4 = {a1, a2, u5}
        useEventConnection(
            if not u5 then nil else u5:GetPropertyChangedSignal("CanSend"),
            function() -- Line: 36; upvalues: u51 (val), a1 (val), a2 (val), u5 (val)
                local CanSend

                if a1 == nil then
                    CanSend = true
                elseif a2 ~= nil then
                    CanSend = false

                    if u5 ~= nil then
                        CanSend = u5.CanSend
                    end
                else
                    CanSend = true
                end

                u51(CanSend)
            end,
            v4
        )

        return v1
    end,
}
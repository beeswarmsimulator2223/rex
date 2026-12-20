-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.useLatestUsername
-- Decompile time: 2.91 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1, a2, a3) -- Line: 37; upvalues: React (val), Signals (val); types: a3: function?
    local u6 = React.useRef(nil)
    local u10 = React.useRef(false)
    local u14 = React.useRef(a3)
    u14.current = a3
    local v1 = {a1, a2}

    React.useEffect(
        function() -- Line: 48; upvalues: a2 (val), a1 (val), u10 (val), u14 (val), u6 (val), Signals (upval)
            if a2 == nil then
                return nil
            end

            local u6_2 = Signals.createEffect(function(a1_2)
                -- Line: 52
                -- upvalues: a1 (upval), a2 (upval), u10 (upval), u14 (upval), u6 (upval)
                local v1 = a1(a1_2)
                local v2 = false

                if v1 ~= nil then
                    v2 = v1 == a2(a1_2)
                end

                local current = u10.current
                u10.current = v2
                local current_2 = u14.current

                if current_2 == nil then
                    return
                end

                if v2 and not current then
                    current_2(u6.current)
                end
            end)

            return function() -- Line: 69; upvalues: u6_2 (val), u10 (upval), u14 (upval)
                u6_2()

                if u10.current then
                    u10.current = false
                    local current = u14.current

                    if current ~= nil then
                        current(nil)
                    end
                end
            end
        end,
        v1
    )

    local u25 = React.useRef(a3)
    local v2 = {a3}

    React.useEffect(
        function() -- Line: 86; upvalues: u25 (val), a3 (val), u10 (val), u6 (val)
            local current = u25.current
            u25.current = a3

            if current ~= a3 and u10.current then
                if current ~= nil then
                    current(nil)
                end

                if a3 ~= nil then
                    a3(u6.current)
                end
            end
        end,
        v2
    )

    return (React.useCallback(
        function(a1) -- Line: 100; upvalues: u6 (val), u14 (val), u10 (val); types: a1: userdata?
            u6.current = a1
            local current = u14.current

            if u10.current and current ~= nil then
                current(a1)
            end
        end,
        {}
    ))
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useThrottledCallback
-- Decompile time: 2.93 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)

return function(a1, a2) -- Line: 20; upvalues: React (val), Promise (val); types: a1: function, a2: number
    local u5 = React.useRef(a1)
    local u9 = React.useRef(a2)
    u5.current = a1
    u9.current = a2
    local u13 = React.useRef(nil)
    local u17 = React.useRef(0)
    local v1 = React.useCallback(function()
        -- Line: 30
        -- upvalues: u13 (val), u9 (val), u17 (val), u5 (val), Promise (upval)
        if u13.current then
            return
        end

        local current = u9.current
        local v1 = u17.current + (current or 0) - tick()

        if v1 > 0 then
            u13.current = Promise.delay(v1):andThen(function()
                -- Line: 39
                -- upvalues: u5 (upval), u17 (upval), u13 (upval)
                u5.current()

                u17.current = tick()
                u13.current = nil
            end)
            return
        end

        u5.current()

        u17.current = tick()
        u13.current = nil
    end)

    React.useEffect(
        function() -- Line: 53; upvalues: u13 (val), u5 (val)
            return function() -- Line: 54; upvalues: u13 (upval), u5 (upval)
                local current = u13.current

                if current then
                    current:cancel()
                    u5.current()
                end
            end
        end,
        {}
    )

    return v1
end
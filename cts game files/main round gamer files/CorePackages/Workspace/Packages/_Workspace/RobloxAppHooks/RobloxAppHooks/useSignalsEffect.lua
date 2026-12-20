-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useSignalsEffect
-- Decompile time: 6.00 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: React (val), Signals (val)
    -- types: a1: function, a2: function, a3: function?
    local u6 = React.useRef(a2)
    u6.current = a2
    local u10 = React.useRef(a3)
    u10.current = a3
    local u14 = React.useRef(nil)
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 19; upvalues: a1 (val), u14 (val), u10 (val), Signals (upval), u6 (val)
            local function readChange(a1_2) -- Line: 20; upvalues: a1 (upval), u14 (upval), u10 (upval)
                local v1 = a1(a1_2)
                local current = u14.current
                local current_2 = u10.current
                local v2 = v1
                local v3 = false

                if current ~= nil then
                    if current_2 then
                        return v2, (current_2(current.value, v1))
                    end

                    v3 = current.value == v1
                end

                return v2, v3
            end

            return Signals.createEffect(function(a1) -- Line: 27; upvalues: readChange (val), u14 (upval), u6 (upval)
                local success, result, v1 = xpcall(readChange, debug.traceback, a1)

                if not success then
                    task.spawn(error, result, 0)
                    return
                end

                if v1 then
                    return
                end

                u14.current = {value = result}
                local current = u6.current

                task.spawn(function() -- Line: 39; upvalues: current (val), result (val)
                    current(result)
                end)
            end)
        end,
        v1
    )
end
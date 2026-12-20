-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Hooks.useTimer
-- Decompile time: 2.49 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local useEffect = require(Songbird.Parent.React).useEffect

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: useEffect (val), Cryo (val)
    -- types: a1: number, a2: function, a3: table?
    local v1 = {a1, a2}
    local v2 = a3 or {}

    useEffect(
        function() -- Line: 9; upvalues: a1 (val), a2 (val)
            local u0 = true
            task.spawn(function() -- Line: 12; upvalues: u0 (ref), a1 (upval), a2 (upval)
                while u0 do
                    task.wait(a1)

                    if not u0 then
                        break
                    end

                    a2()
                end
            end)

            return function() -- Line: 24; upvalues: u0 (ref)
                u0 = false
            end
        end,
        Cryo.Dictionary.join(v1, v2)
    )
end
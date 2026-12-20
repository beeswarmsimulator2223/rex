-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useTimedLoop
-- Decompile time: 0.93 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local useEffect = require(ReactSceneUnderstanding.Parent.React).useEffect

return function(a1, a2) -- Line: 7; upvalues: useEffect (val); types: a1: number, a2: function
    local v1 = {a1, a2}
    useEffect(
        function() -- Line: 8; upvalues: a1 (val), a2 (val)
            local u0 = true
            task.spawn(function() -- Line: 11; upvalues: u0 (ref), a1 (upval), a2 (upval)
                while u0 do
                    task.wait(a1)

                    if not u0 then
                        break
                    end

                    a2()
                end
            end)

            return function() -- Line: 23; upvalues: u0 (ref)
                u0 = false
            end
        end,
        v1
    )
end
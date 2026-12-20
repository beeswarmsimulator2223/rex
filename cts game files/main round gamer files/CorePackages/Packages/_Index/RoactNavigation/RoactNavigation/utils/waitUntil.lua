-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.waitUntil
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent.Parent
local ReactRoblox = require(Parent.Dev.ReactRoblox)

return function(a1, a2) -- Line: 6; upvalues: ReactRoblox (val)
    local u3 = 0

    while u3 < (a2 or 1) do
        if a1() then
            break
        end

        ReactRoblox.act(function() -- Line: 10; upvalues: u3 (ref)
            u3 = u3 + task.wait()
        end)
    end
end
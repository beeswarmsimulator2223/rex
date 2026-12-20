-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.waitForEvents
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local ReactRoblox = require(Parent.ReactRoblox)

return (setmetatable(
    {
        act = function() -- Line: 13; upvalues: ReactRoblox (val)
            ReactRoblox.act(function() -- Line: 14
                task.wait(0)
            end)
        end,
    },
    {
        __call = function() -- Line: 6
            task.wait(0)
        end,
    }
))
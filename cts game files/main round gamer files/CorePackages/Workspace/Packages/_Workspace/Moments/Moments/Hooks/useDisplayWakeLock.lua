-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useDisplayWakeLock
-- Decompile time: 1.15 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local getDeviceDisplayService = require(Moments.Utils.getDeviceDisplayService)
local isDisplayWakeLockSupported = require(Moments.Utils.isDisplayWakeLockSupported)

return function(a1)
    -- Line: 10
    -- upvalues: React (val), isDisplayWakeLockSupported (val), getDeviceDisplayService (val)
    -- types: a1: boolean
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 11
            -- upvalues: a1 (val), isDisplayWakeLockSupported (upval), getDeviceDisplayService (upval)
            if a1 and isDisplayWakeLockSupported() then
                local u8 = getDeviceDisplayService():AcquireWakeLock("Moments.WatchFeed")
                return function() -- Line: 18; upvalues: u8 (val)
                    u8:Destroy()
                end
            end
        end,
        v1
    )
end
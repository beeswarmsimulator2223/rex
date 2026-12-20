-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ScreenTime.ScreenTime.Utils
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("ScreenTime").Parent
local ArgCheck = require(Parent.ArgCheck)
local Logging = (require(Parent.AppCommonLib)).Logging

return {
    new = function(a1, a2) -- Line: 30; upvalues: ArgCheck (val)
        ArgCheck.isType(a2.globalGetter, "function", "globalGetter")
        ArgCheck.isType(a2.globalSetter, "function", "globalSetter")

        local v1 = {globalGetter = a2.globalGetter, globalSetter = a2.globalSetter}
        setmetatable(v1, a1)

        a1.__index = a1

        return v1
    end,
    isLockedOut = function(a1) -- Line: 45; upvalues: ArgCheck (val)
        ArgCheck.isType(a1.globalGetter, "function", "globalGetter")
        return a1.globalGetter("ScreenTime.lockedOut") == "true"
    end,
    setLockedOut = function(a1) -- Line: 54; upvalues: Logging (val), ArgCheck (val)
        Logging.warn("Utils setLockedOut")
        ArgCheck.isType(a1.globalSetter, "function", "globalSetter")
        a1.globalSetter("ScreenTime.lockedOut", "true")
    end,
}
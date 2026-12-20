-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat.oneChild
-- Decompile time: 0.93 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local ReactGlobals = require(Parent.ReactGlobals)
local warnOnce = require(script.Parent.warnOnce)

return function(a1) -- Line: 22; upvalues: ReactGlobals (val), warnOnce (val), React (val)
    if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
        warnOnce("oneChild", "You likely don't need this at all! If you were assigning children via `React.oneChild(someChildren)`, you can simply use `someChildren` directly.")
    end

    if not a1 then
        return nil
    end

    local v1, v2 = next(a1)

    if not v2 then
        return nil
    end

    if next(a1, v1) then
        error("Expected at most one child, had more than one child.", 2)
    end

    return React.Children.only(v2)
end
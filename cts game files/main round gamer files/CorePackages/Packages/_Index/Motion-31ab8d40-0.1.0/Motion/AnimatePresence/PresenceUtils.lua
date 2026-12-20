-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.AnimatePresence.PresenceUtils
-- Decompile time: 0.96 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local PresenceContext = require(script.Parent.PresenceContext)

return {
    useIsPresent = function() -- Line: 39; upvalues: React (val), PresenceContext (val)
        local v1 = React.useContext(PresenceContext)

        if v1 == nil then
            return true
        end

        return v1.isPresent
    end,
    isPresent = function(a1) -- Line: 27
        if a1 == nil then
            return true
        end

        return a1.isPresent
    end,
}
-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.AnimatePresence.usePresence
-- Decompile time: 1.52 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local PresenceContext = require(script.Parent.PresenceContext)
local isPresent = (require(script.Parent.PresenceUtils)).isPresent

return function() -- Line: 37; upvalues: React (val), PresenceContext (val), isPresent (val)
    local v1 = React.useContext(PresenceContext)
    local id = v1.id
    local isPresent_2 = v1.isPresent
    local onExitComplete = v1.onExitComplete
    local passThroughData = v1.passThroughData
    local v2 = {onExitComplete, id}
    local v3 = React.useCallback(
        function() -- Line: 49; upvalues: onExitComplete (val), id (val)
            if onExitComplete then
                onExitComplete(id)
            end
        end,
        v2
    )

    return {
        isPresent = isPresent(v1),
        id = id,
        onExitComplete = v3,
        passThroughData = passThroughData,
    }
end
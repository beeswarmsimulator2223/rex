-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.EnhancedVideo.EnhancedVideo.interactivity.AdLabel
-- Decompile time: 1.14 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent.Parent
local React = require(Parent_2.React)
local AdLabel = require(Parent_2.AdLabel).AdLabel
local EnhancedVideoStore = require(Parent.Parent.EnhancedVideoStore)
local useSignalState = (require(Parent_2.SignalsReact)).useSignalState

return React.memo(function(a1)
    -- Line: 13
    -- upvalues: EnhancedVideoStore (val), useSignalState (val), React (val), AdLabel (val)
    -- types: a1: table
    local v1 = EnhancedVideoStore(false)
    return React.createElement(
        AdLabel,
        {
            sendPauseEvent = a1.sendPauseEvent,
            adDisclosureText = useSignalState(v1.getAdDisclosureText),
            showAdPreferencesUrl = useSignalState(v1.getShowAdPreferencesUrl),
        }
    )
end)
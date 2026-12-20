-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarChromeFade
-- Decompile time: 1.67 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetInspectAvatarHeroStore = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)

return function(a1)
    -- Line: 11
    -- upvalues: React (val), Signals (val), GetInspectAvatarHeroStore (val), useSignalState (val)
    -- types: a1: string
    return useSignalState(
        (React.useMemo(
            function() -- Line: 12; upvalues: Signals (upval), GetInspectAvatarHeroStore (upval), a1 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 13
                    -- upvalues: GetInspectAvatarHeroStore (upval), a1 (upval)
                    return (GetInspectAvatarHeroStore(a1_2).getChromeFades(a1_2))[a1]
                end)
            end,
            {a1}
        ))
    )
end
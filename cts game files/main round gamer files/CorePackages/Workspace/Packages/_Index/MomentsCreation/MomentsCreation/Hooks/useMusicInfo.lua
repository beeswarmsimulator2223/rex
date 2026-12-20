-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useMusicInfo
-- Decompile time: 1.39 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetMusicStore = require(MomentsCreation.Stores.GetMusicStore)

require(MomentsCreation.Types.Music)

return function(a1) -- Line: 18; upvalues: GetMusicStore (val), React (val), Signals (val); types: a1: number?
    local u2 = GetMusicStore()
    local v1, u9 = React.useState(u2.getInfoMap(false))
    local v2 = {u2}

    React.useEffect(
        function() -- Line: 22; upvalues: Signals (upval), u9 (val), u2 (val)
            return Signals.createEffect(function(a1) -- Line: 23; upvalues: u9 (upval), u2 (upval)
                u9(u2.getInfoMap(a1))
            end)
        end,
        v2
    )

    local u17 = if a1 == nil then nil else v1[a1]
    local v3 = {a1, u17, u2}

    React.useEffect(
        function() -- Line: 29; upvalues: a1 (val), u17 (val), u2 (val)
            if a1 ~= nil and u17 == nil then
                u2.fetchInfo(a1)
            end
        end,
        v3
    )

    return u17
end
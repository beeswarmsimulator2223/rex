-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Hooks.useGetPresenceByUserId
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local u18 = (require(Parent.DataHydration)).Presence.PresenceStore.get()
local u19 = {skipFetch = true}

return function(a1, a2)
    -- Line: 18
    -- upvalues: React (val), u19 (val), u18 (val), SignalsReact (val)
    -- types: a1: string?
    local u5 = if not a1 then "" else tostring(a1)
    local v1 = {u5, a2}
    local v2 = React.useMemo(
        function() -- Line: 24; upvalues: u5 (val), u19 (upval), a2 (val), u18 (upval)
            return u18.GetPresenceByUserId(u5, if u5 ~= "" then a2 else u19)
        end,
        v1
    )
    local u18_2 = false

    if a2 ~= nil then
        u18_2 = a2.forceFetch == true
    end

    local v3 = {u5, u18_2}
    React.useEffect(
        function() -- Line: 29; upvalues: u5 (val), u18_2 (val), u18 (upval)
            if u5 ~= "" and u18_2 then
                u18.RefreshPresenceByUserId(u5)
            end
        end,
        v3
    )

    return (SignalsReact.useSignalState(v2.data)), (SignalsReact.useSignalState(v2.status))
end
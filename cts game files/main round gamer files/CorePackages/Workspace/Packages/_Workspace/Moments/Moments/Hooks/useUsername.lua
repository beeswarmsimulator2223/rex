-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useUsername
-- Decompile time: 2.39 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetUsersStore = require(Moments.Stores.GetUsersStore)
local Players = game:GetService("Players")
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 18
    -- upvalues: GetUsersStore (val), useSignalState (val), React (val), Players (val)
    -- types: a1: number
    local u3 = GetUsersStore(false)
    local username = useSignalState(u3.getUserProfile((tostring(a1)))).username
    local useEffect = React.useEffect
    local v1 = {a1, username, u3.updateUsername}

    useEffect(
        function() -- Line: 23; upvalues: username (val), Players (upval), a1 (val), u3 (val)
            if username ~= nil then
                return
            end

            local u1 = false
            task.spawn(function() -- Line: 30; upvalues: Players (upval), a1 (upval), u1 (ref), u3 (upval)
                local success, err = pcall(function() -- Line: 31; upvalues: Players (upval), a1 (upval)
                    return Players:GetNameFromUserIdAsync(a1)
                end)

                if success and not u1 then
                    u3.updateUsername(a1, err)
                end
            end)

            return function() -- Line: 39; upvalues: u1 (ref)
                u1 = true
            end
        end,
        v1
    )

    return username
end
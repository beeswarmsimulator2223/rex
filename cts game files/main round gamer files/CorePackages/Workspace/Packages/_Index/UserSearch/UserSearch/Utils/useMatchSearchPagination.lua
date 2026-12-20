-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Utils.useMatchSearchPagination
-- Decompile time: 2.44 ms

local Parent = script:FindFirstAncestor("UserSearch").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)

local function u12(a1, a2) -- Line: 13; upvalues: Dash (val); types: a1: table, a2: number
    return Dash.slice(a1, a2 + 1)
end

return function(a1) -- Line: 18; upvalues: React (val), u12 (val); types: a1: table
    local users = a1.users

    if not users then
        users = {}
    end

    local u6, u7 = React.useState(0)
    local v1, u13 = React.useState(users)
    local useEffect = React.useEffect
    local v2 = {#users}

    useEffect(
        function() -- Line: 23; upvalues: u13 (val), u12 (upval), users (val), u6 (val), u7 (val)
            u13(u12(users, u6))
            u7(#users)
        end,
        v2
    )

    return v1
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useFriendsList
-- Decompile time: 9.02 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local FindFriendsFromUserId = (require(SocialTabsPage.Networking.NetworkingFriends)).FindFriendsFromUserId
local usePageSize = require(SocialTabsPage.Hooks.usePageSize)

local function mapPageItemsToFriends(a1) -- Line: 33; upvalues: Dash (val)
    local v1
    local v2 = {}

    for i, j in (Dash.map(
        a1,
        function(a1) -- Line: 34
            return {id = tostring(a1.id), hasVerifiedBadge = a1.hasVerifiedBadge or false}
        end
    )) do
        v1 = tonumber(j.id)

        if v1 ~= nil and v1 > 0 then
            table.insert(v2, j)
        end
    end

    return v2
end

return function(a1)
    -- Line: 55
    -- upvalues: useDispatch (val), usePageSize (val), React (val), FindFriendsFromUserId (val)
    -- upvalues: mapPageItemsToFriends (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = usePageSize()
    local u11 = true

    if a1.skip ~= true then
        u11 = not a1.targetUserId

        if not u11 then
            u11 = a1.targetUserId == ""
        end
    end

    local v1, u16 = React.useState({})
    local v2, u22 = React.useState(not u11)
    local v3, u27 = React.useState(nil)
    local u31, u32 = React.useState(nil)
    local u36 = React.useRef(0)
    local u40 = React.useRef(false)
    local u44 = React.useRef(true)

    React.useEffect(
        function() -- Line: 68; upvalues: u44 (val)
            return function() -- Line: 69; upvalues: u44 (upval)
                u44.current = false
            end
        end,
        {}
    )

    local v4 = {u2, u4}
    local u58 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 74
            -- upvalues: u22 (val), u40 (val), u27 (val), u2 (val), FindFriendsFromUserId (upval), u4 (val), u36 (val)
            -- upvalues: u44 (val), u32 (val), mapPageItemsToFriends (upval), u16 (val)
            -- types: a1: string, a2: string?, a3: number
            local u5 = not a2

            if not u5 then
                u5 = a2 == ""
            end

            if u5 then
                u22(true)
            end

            u40.current = true
            u27(nil)

            local API = FindFriendsFromUserId.API
            local v1 = {limit = u4}
            v1.cursor = if not a2 then nil else if a2 == "" then nil else a2

            ;((u2((API(a1, v1)))):andThen(function(a1)
                -- Line: 87
                -- upvalues: u36 (upval), a3 (val), u44 (upval), u40 (upval), u32 (upval), mapPageItemsToFriends (upval)
                -- upvalues: u5 (val), u16 (upval), u22 (upval)
                if u36.current == a3 and u44.current then
                    local responseBody = if not a1 then nil else a1.responseBody
                    local PageItems = if not responseBody then nil else responseBody.PageItems
                    local NextCursor = if not responseBody then
                        nil
                    else
                        if not responseBody.NextCursor then
                            nil
                        else
                            if responseBody.NextCursor == "" then nil else responseBody.NextCursor

                    u32(NextCursor)

                    if PageItems then
                        local u25 = mapPageItemsToFriends(PageItems)

                        if not u5 then
                            u16(function(a1) -- Line: 108; upvalues: u25 (val); types: a1: table
                                local v1 = table.clone(a1)

                                for i, j in u25 do
                                    table.insert(v1, j)
                                end

                                return v1
                            end)
                        else
                            u16(u25)
                        end
                    elseif u5 then
                        u16({})
                    end

                    if u5 then
                        u22(false)
                    end

                    u40.current = false

                    return
                end

                u40.current = false
            end)):catch(function(a1)
                -- Line: 125
                -- upvalues: u36 (upval), a3 (val), u44 (upval), u40 (upval), u27 (upval), u5 (val), u22 (upval)
                if u36.current == a3 and u44.current then
                    u27(a1)

                    if u5 then
                        u22(false)
                    end

                    u40.current = false

                    return
                end

                u40.current = false
            end)
        end,
        v4
    )
    local useEffect_2 = React.useEffect
    local v5 = {u11, a1.targetUserId, u58}

    useEffect_2(
        function() -- Line: 138; upvalues: u11 (val), u36 (val), u32 (val), u16 (val), u58 (val), a1 (val)
            if u11 then
                return nil
            end

            u36.current = u36.current + 1
            local current = u36.current

            u32(nil)
            u16({})
            u58(a1.targetUserId, nil, current)

            return nil
        end,
        v5
    )

    local v6 = u31 ~= nil
    local useCallback_2 = React.useCallback
    local v7 = {u31, u58, a1.targetUserId}
    v4 = useCallback_2(
        function() -- Line: 154; upvalues: u40 (val), u31 (val), u58 (val), a1 (val), u36 (val)
            if not u40.current and u31 then
                u58(a1.targetUserId, u31, u36.current)
            end
        end,
        v7
    )
    local useCallback_3 = React.useCallback
    local v8 = {u58, a1.targetUserId}

    return {
        friends = v1,
        loading = v2,
        hasMore = v6,
        fetchMore = v4,
        refresh = useCallback_3(
            function() -- Line: 161; upvalues: u36 (val), u32 (val), u16 (val), u58 (val), a1 (val)
                u36.current = u36.current + 1
                local current = u36.current

                u32(nil)
                u16({})
                u58(a1.targetUserId, nil, current)
            end,
            v8
        ),
        error = v3,
    }
end
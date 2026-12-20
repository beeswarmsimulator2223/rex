-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.Utils.useDebouncedUserSearch
-- Decompile time: 4.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.Models.ConversationChannels)

local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local List = require(Parent.Cryo).List
local NetworkingFriends = require(AppChat.Http.NetworkingFriends)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local LuauPolyfill = require(Parent.LuauPolyfill)
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local isUserInConversation = require(script.Parent.isUserInConversation)
local Logger = require(script.Parent.Parent.Logger)

return function(a1)
    -- Line: 22
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), setTimeout (val), NetworkingFriends (val)
    -- upvalues: List (val), Cryo (val), isUserInConversation (val), Logger (val), clearTimeout (val)
    local u2 = useDispatch()
    local u4 = useLocalUserId()
    local u11 = React.useRef(
        setTimeout(
            function() -- Line: 25
            end,
            250
        )
    )
    local u15 = React.useRef("")
    local v1, u20 = React.useState({})
    local v2 = {u2, u4, a1}
    local u28 = React.useCallback(
        function(a1_2)
            -- Line: 29
            -- upvalues: u2 (val), NetworkingFriends (upval), u4 (val), List (upval), a1 (val), u20 (val), Cryo (upval)
            -- upvalues: isUserInConversation (upval), Logger (upval)
            ((u2(
                (NetworkingFriends.SearchFriendsByQuery.API(
                    u4,
                    {limit = 20, query = a1_2}
                ))
            )):andThen(function(a1_2)
                -- Line: 34
                -- upvalues: List (upval), a1 (upval), u20 (upval), Cryo (upval), isUserInConversation (upval)
                local v1 = List.map(
                    a1_2.responseBody.PageItems,
                    function(a1) -- Line: 35
                        return (tostring(a1.id))
                    end
                )
                local u8 = a1

                if not u8 then
                    u8 = {participants = {}}
                end

                u20(
                    Cryo.List.filter(
                        v1,
                        function(a1) -- Line: 39; upvalues: isUserInConversation (upval), u8 (val)
                            return not isUserInConversation(a1, u8)
                        end
                    )
                )
            end)):catch(function(a1) -- Line: 43; upvalues: Logger (upval), u20 (upval)
                Logger:error("Error searching friends:", a1)
                u20({})
            end)
        end,
        v2
    )
    local v3 = {u28}
    local v4 = React.useCallback(
        function(a1)
            -- Line: 49
            -- upvalues: clearTimeout (upval), u11 (val), u15 (val), setTimeout (upval), u28 (val), u20 (val)
            -- types: a1: string
            clearTimeout(u11.current)

            u15.current = a1
            u11.current = setTimeout(
                function() -- Line: 52; upvalues: a1 (val), u28 (upval), u20 (upval)
                    if a1 ~= "" then
                        u28(a1)
                        return
                    end

                    u20({})
                end,
                250
            )
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 62; upvalues: clearTimeout (upval), u11 (val)
            return function() -- Line: 63; upvalues: clearTimeout (upval), u11 (upval)
                clearTimeout(u11.current)
            end
        end,
        {}
    )

    return v1, v4, u15.current
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.SquadCard.SquadCard
-- Decompile time: 7.43 ms

local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Http = require(Parent.Http)
local LuauPolyfill = require(Parent.LuauPolyfill)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local useCurrentSquadSelector = require(Parent.RoduxSquads).Hooks.useCurrentSquadSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local NetworkingSquads = require(Parent.SquadsCore.Http).NetworkingSquads
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local SquadViewFlags = SquadExternalContractProvider.SquadViewFlags
local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval
local SquadStartedCard = require(SocialCards.Components.SquadCard.SquadStartedCard)
local SquadEndedCard = require(SocialCards.Components.SquadCard.SquadEndedCard)

return function(a1)
    -- Line: 35
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadSelector (val), Cryo (val), useNavigationFocus (val), SquadViewFlags (val)
    -- upvalues: NetworkingSquads (val), Http (val), setInterval (val), clearInterval (val), SquadStartedCard (val)
    -- upvalues: SquadEndedCard (val), Foundation (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useLocalUserId()
    local u8 = React.useContext(SquadExternalContractContext)
    local u10 = useCurrentSquadSelector()
    local u14 = if not u10 then false else u10.squadId == a1.group_up_id
    local v1 = {u14, u10, u4}
    local u29 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u14 (val), u10 (val), Cryo (upval), u4 (val); types: a1: table
            if not u14 then
                return Cryo.List.filter(
                    a1,
                    function(a1) -- Line: 56; upvalues: u4 (upval); types: a1: number
                        return (tostring(a1)) ~= u4
                    end
                )
            end

            local v1 = {}

            for i, v in ipairs(u10.members) do
                table.insert(v1, v.userId)
            end

            return v1
        end,
        v1
    )
    local u35, u36 = React.useState(a1.is_alive)
    local u42, u43 = React.useState(u29(a1.participant_user_ids))
    local v2 = useNavigationFocus()
    local u46 = u14 and v2
    local useEffect = React.useEffect
    local v3 = {u8.updateSquadViewFlags, u46}

    useEffect(
        function() -- Line: 68; upvalues: u46 (val), u8 (val), SquadViewFlags (upval)
            if u46 then
                u8.updateSquadViewFlags(SquadViewFlags.SquadSystemMessage, true)
            end

            return function() -- Line: 72; upvalues: u46 (upval), u8 (upval), SquadViewFlags (upval)
                if u46 then
                    u8.updateSquadViewFlags(SquadViewFlags.SquadSystemMessage, false)
                end
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {u43, a1.participant_user_ids, u29}

    useEffect_2(
        function() -- Line: 79; upvalues: u43 (val), u29 (val), a1 (val)
            u43(u29(a1.participant_user_ids))
        end,
        v3
    )

    v3 = {u2}
    local u71 = React.useCallback(
        function(a1)
            -- Line: 84
            -- upvalues: u2 (val), NetworkingSquads (upval), u43 (val), Http (upval), u36 (val)
            -- types: a1: string
            ((u2(
                (NetworkingSquads.GetSquadFromSquadId.API({squadId = a1}))
            )):andThen(function(a1) -- Line: 86; upvalues: u43 (upval)
                if a1
                    and a1.responseBody
                    and a1.responseBody.groupUp
                    and a1.responseBody.groupUp.members then
                    local v1 = {}

                    for i, v in ipairs(a1.responseBody.groupUp.members) do
                        table.insert(v1, v.userId)
                    end

                    u43(v1)
                end
            end)):catch(function(a1) -- Line: 100; upvalues: Http (upval), u36 (upval)
                if a1.StatusCode == Http.StatusCodes.NOT_FOUND then
                    u36(false)
                    return
                end

                warn("Unsupported error type")
            end)
        end,
        v3
    )
    local useEffect_3 = React.useEffect
    local v4 = {u71, u35, u14, a1.group_up_id}

    useEffect_3(
        function()
            -- Line: 109
            -- upvalues: u35 (val), u14 (val), setInterval (upval), u71 (val), a1 (val), clearInterval (upval)
            local u7 = nil

            if u35 and not u14 then
                u7 = setInterval(
                    function() -- Line: 113; upvalues: u71 (upval), a1 (upval)
                        u71(a1.group_up_id)
                    end,
                    10000
                )
            end

            return function() -- Line: 118; upvalues: u7 (ref), clearInterval (upval)
                if u7 then
                    clearInterval(u7)
                end
            end
        end,
        v4
    )

    return React.createElement(
        Foundation.View,
        {AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(0, 280, 0, 0)},
        (React.useMemo(
            function()
                -- Line: 125
                -- upvalues: u35 (val), React (upval), SquadStartedCard (upval), a1 (val), u42 (val)
                -- upvalues: SquadEndedCard (upval)
                if u35 then
                    return (React.createElement(
                        SquadStartedCard,
                        {
                            conversationId = a1.conversation_id,
                            participantUserIds = u42,
                            squadLocation = a1.moduleLocation,
                        }
                    ))
                end

                return (React.createElement(
                    SquadEndedCard,
                    {
                        conversationId = a1.conversation_id,
                        squadLocation = a1.moduleLocation,
                    }
                ))
            end,
            {u35, u42, a1.conversation_id, a1.group_up_id}
        ))
    )
end
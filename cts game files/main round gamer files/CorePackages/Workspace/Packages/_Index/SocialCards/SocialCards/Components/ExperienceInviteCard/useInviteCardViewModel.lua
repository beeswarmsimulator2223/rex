-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.useInviteCardViewModel
-- Decompile time: 10.62 ms

local Parent = script.Parent
local SocialCards = Parent:FindFirstAncestor("SocialCards")
local Parent_2 = SocialCards.Parent
local React = require(Parent_2.React)
local Signals = require(Parent_2.Signals)
local SignalsReact = require(Parent_2.SignalsReact)
local DataHydrationUtils = require(Parent_2.DataHydration.DataHydrationUtils)
local GameGetGameInfoStore = require(Parent_2.DataHydration.GameGetGameInfoStore)
local GameGetPlayabilityStore = require(Parent_2.DataHydration.GameGetPlayabilityStore)
local Localization = require(Parent_2.Localization)
local trim = require(Parent_2.LuauPolyfill).String.trim
local FFlagExperienceInviteCardFollowInviter = require(SocialCards.Flags.FFlagExperienceInviteCardFollowInviter)
local InviteTypes = require(Parent.InviteTypes)
local withFollowInviterParams = require(Parent.withFollowInviterParams)
local joinInvite = require(Parent.joinInvite)
local resolveInviteLink = require(Parent.resolveInviteLink)
local InviteCardStatus = InviteTypes.InviteCardStatus
local useLocalization = Localization.Hooks.useLocalization
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState

local function getFirstLine(a1) -- Line: 59; upvalues: trim (val); types: a1: string?
    if a1 == nil then
        return ""
    end

    return trim(string.match(trim(a1), "^[^\r\n]*") or "")
end

local function isSameExperience(a1, a2) -- Line: 66; types: a1: table, a2: table
    local v1 = false

    if a1.status == a2.status then
        v1 = false

        if a1.name == a2.name then
            v1 = false

            if a1.description == a2.description then
                v1 = a1.rootPlaceId == a2.rootPlaceId
            end
        end
    end

    return v1
end

local function isSamePlayability(a1, a2) -- Line: 73; types: a1: table, a2: table
    local v1 = false

    if a1.isPlayable == a2.isPlayable then
        v1 = a1.isLoading == a2.isLoading
    end

    return v1
end

local function isPartialEntry(a1) -- Line: 79; types: a1: table?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.rootPlaceId == nil then
            v1 = not a1.isUnavailable
        end
    end

    return v1
end

local function createGetters(a1)
    -- Line: 83
    -- upvalues: Signals (val), GameGetGameInfoStore (val), InviteCardStatus (val), trim (val), isSameExperience (val)
    -- upvalues: GameGetPlayabilityStore (val), isSamePlayability (val)
    local u4 = Signals.createComputed(function(a1_2) -- Line: 85; upvalues: a1 (val)
        return a1(a1_2).universeId
    end)
    local u5 = {}
    local u10 = Signals.createComputed(
        function(a1)
            -- Line: 90
            -- upvalues: u4 (val), GameGetGameInfoStore (upval), u5 (val), InviteCardStatus (upval), trim (upval)
            local v1, v2
            local u3 = u4(a1)
            local v3 = (GameGetGameInfoStore(a1)).getAndFetchGameInfo(
                u3,
                function(a1) -- Line: 92; upvalues: u5 (upval), u3 (val); types: a1: table?
                    local v1 = false

                    if a1 ~= nil then
                        v1 = false

                        if a1.rootPlaceId == nil then
                            v1 = not a1.isUnavailable
                        end
                    end

                    if v1 and not u5[u3] then
                        u5[u3] = true
                        return true
                    end

                    return false
                end
            )
            local v4 = v3.data(a1)

            if v4 and not v4.isUnavailable and v4.rootPlaceId then
                v1 = {status = InviteCardStatus.Ready, name = v4.name or ""}
                local description = v4.description
                v1.description = if description ~= nil then
                    trim(string.match(trim(description), "^[^\r\n]*") or "")
                else
                    ""
                v1.rootPlaceId = v4.rootPlaceId

                return v1
            end

            v1 = v3.status(a1)

            if v4 ~= nil then
                v2 = false

                if v4 ~= nil then
                    v2 = false

                    if v4.rootPlaceId == nil then
                        v2 = not v4.isUnavailable
                    end
                end

                if v2 then
                    v2 = v1 ~= "Failed"
                end
            else
                v2 = v1 == "NotReady"
            end

            local v5 = {name = "", description = ""}
            local Loading = if not v2 then InviteCardStatus.Unavailable else InviteCardStatus.Loading
            v5.status = Loading

            return v5
        end,
        isSameExperience
    )
    local u15 = Signals.createComputed(
        function(a1) -- Line: 118; upvalues: GameGetPlayabilityStore (upval), u4 (val)
            local v1 = GameGetPlayabilityStore(a1).getAndFetchPlayability(u4(a1))
            local v2 = v1.data(a1)
            local v3 = {}
            local isPlayable = false

            if v2 ~= nil then
                isPlayable = v2.isPlayable
            end

            v3.isPlayable = isPlayable
            local v4 = false

            if v2 == nil then
                v4 = v1.status(a1) == "NotReady"
            end

            v3.isLoading = v4

            return v3
        end,
        isSamePlayability
    )

    return {
        universeId = u4,
        experience = u10,
        status = Signals.createComputed(function(a1) -- Line: 130; upvalues: u10 (val), u15 (val), InviteCardStatus (upval)
            local v1 = u10(a1)
            local isLoading = (u15(a1)).isLoading

            if v1.status == InviteCardStatus.Ready and isLoading then
                return InviteCardStatus.Loading
            end

            return v1.status
        end),
        canJoin = Signals.createComputed(function(a1) -- Line: 135; upvalues: u15 (val)
            return u15(a1).isPlayable
        end),
    }
end

return function(a1, a2)
    -- Line: 141
    -- upvalues: useLocalization (val), React (val), createGetters (val), Signals (val), InviteCardStatus (val)
    -- upvalues: useSignalState (val), useSignalBinding (val), FFlagExperienceInviteCardFollowInviter (val)
    -- upvalues: DataHydrationUtils (val), withFollowInviterParams (val), joinInvite (val), resolveInviteLink (val)
    -- types: a2: string?
    local u4 = useLocalization({unavailable = "Feature.Chat.Label.Unavailable", join = "Common.VisitGame.Label.Play"})
    local v1 = {a1}
    local u10 = React.useMemo(
        function() -- Line: 149; upvalues: createGetters (upval), a1 (val)
            return (createGetters(a1))
        end,
        v1
    )
    local u14 = React.useRef(false)
    local useMemo_2 = React.useMemo
    local v2 = {u10, u4.unavailable}
    v1 = useMemo_2(
        function() -- Line: 154; upvalues: Signals (upval), u10 (val), InviteCardStatus (upval), u4 (val)
            return {
                thumbnail = Signals.createComputed(function(a1) -- Line: 156; upvalues: u10 (upval)
                    return string.format("rbxthumb://type=GameIcon&id=%s&w=512&h=512", u10.universeId(a1))
                end),
                title = Signals.createComputed(function(a1)
                    -- Line: 159
                    -- upvalues: u10 (upval), InviteCardStatus (upval), u4 (upval)
                    local v1 = u10.experience(a1)

                    if v1.status == InviteCardStatus.Unavailable then
                        return u4.unavailable
                    end

                    return v1.name
                end),
                description = Signals.createComputed(function(a1) -- Line: 163; upvalues: u10 (upval)
                    return u10.experience(a1).description
                end),
            }
        end,
        v2
    )
    local v3 = useSignalState(u10.status)
    v2 = useSignalState(u10.canJoin)
    local v4 = useSignalBinding(v1.thumbnail)
    local v5 = useSignalBinding(v1.title)
    local v6 = useSignalBinding(v1.description)
    local v7 = {a1, u10, a2}
    local v8 = React.useCallback(
        function()
            -- Line: 177
            -- upvalues: u10 (val), u14 (val), a1 (val), a2 (val), FFlagExperienceInviteCardFollowInviter (upval)
            -- upvalues: DataHydrationUtils (upval), withFollowInviterParams (upval), joinInvite (upval)
            -- upvalues: resolveInviteLink (upval)
            local rootPlaceId = u10.experience(false).rootPlaceId

            if rootPlaceId ~= nil and not u14.current then
                local v1
                local u9 = a1(false)
                local u10_2 = {universeId = u9.universeId, rootPlaceId = rootPlaceId, conversationId = a2}

                local function join(a1)
                    -- Line: 188
                    -- upvalues: FFlagExperienceInviteCardFollowInviter (upval), DataHydrationUtils (upval)
                    -- upvalues: withFollowInviterParams (upval), u9 (val), joinInvite (upval), u10_2 (val)
                    if FFlagExperienceInviteCardFollowInviter then
                        local v1 = DataHydrationUtils.getLocalPlayerUserId()
                        a1 = withFollowInviterParams(a1, u9.actorId, if not v1 then nil else tostring(v1))
                    end

                    joinInvite(a1, u10_2)
                end

                if u9.shareLinkId ~= nil then
                    u14.current = true
                    v1 = {universeId = u9.universeId, rootPlaceId = rootPlaceId}

                    ;(resolveInviteLink(u9.shareLinkId, v1)):andThen(function(a1)
                        -- Line: 202
                        -- upvalues: u14 (upval), rootPlaceId (val), FFlagExperienceInviteCardFollowInviter (upval)
                        -- upvalues: DataHydrationUtils (upval), withFollowInviterParams (upval), u9 (val)
                        -- upvalues: joinInvite (upval), u10_2 (val)
                        u14.current = false
                        local v1 = a1 or {placeId = rootPlaceId}

                        if FFlagExperienceInviteCardFollowInviter then
                            local v2 = DataHydrationUtils.getLocalPlayerUserId()
                            v1 = withFollowInviterParams(v1, u9.actorId, if not v2 then nil else tostring(v2))
                        end

                        joinInvite(v1, u10_2)
                    end)

                    return
                end

                v1 = {placeId = rootPlaceId}

                if FFlagExperienceInviteCardFollowInviter then
                    local v2 = DataHydrationUtils.getLocalPlayerUserId()
                    v1 = withFollowInviterParams(v1, u9.actorId, if not v2 then nil else tostring(v2))
                end

                joinInvite(v1, u10_2)
            end
        end,
        v7
    )

    return {
        status = v3,
        thumbnail = v4,
        title = v5,
        description = v6,
        joinText = u4.join,
        onJoin = if not v2 then nil else v8,
    }
end
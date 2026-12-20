-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsVoteChip
-- Decompile time: 10.96 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Players = game:GetService("Players")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local RoactUtils = require(Parent.RoactUtils)
local Game = require(Parent.DataHydration).Game
local VotesUtils = Game.VotesUtils
local SduiSharedContent = require(Parent.SduiSharedContent)
local ToastRodux = require(Parent.ToastRodux)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local SharedFlags = require(Parent.SharedFlags)
local IconVariant = Foundation.Enums.IconVariant
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SduiDualActionChip = SduiSharedContent.SduiDualActionChip
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local gameVote = DiscoveryAnalytics.Events.gameVote
local useOptimisticUpdateStatus = require(script.Parent.Hooks.useOptimisticUpdateStatus)
local GetFFlagEdpPlayerFeedbackEnabled = SharedFlags.GetFFlagEdpPlayerFeedbackEnabled
local FFlagLuaAppAddUniverseIdToEngagementEvents = SharedFlags.FFlagLuaAppAddUniverseIdToEngagementEvents

local function convertBooleanToVoteForAnalytics(a1) -- Line: 38; types: a1: boolean?
    if a1 == true then
        return "UpVoted"
    end

    if a1 == false then
        return "DownVoted"
    end

    return "NotVoted"
end

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: useDispatch (val), SignalsReact (val), Game (val), React (val), SetCurrentToastMessage (val)
    -- upvalues: ToastType (val), GetFFlagEdpPlayerFeedbackEnabled (val), useOptimisticUpdateStatus (val), Players (val)
    -- upvalues: gameVote (val), FFlagLuaAppAddUniverseIdToEngagementEvents (val), VotesUtils (val), IconVariant (val)
    -- upvalues: useAppPolicy (val), SduiDualActionChip (val), Foundation (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local u4 = useDispatch()
    local u15 = SignalsReact.useSignalState(Game.getVotesStore(false).getAndFetchVote(universeId).data)
    local u26 = SignalsReact.useSignalState(Game.getVotesStore(false).getAndFetchUserVote(universeId).data)
    local v1 = SignalsReact.useSignalState((Game.getGameInfoStore(false)).getAndFetchGameInfo(universeId).data)
    local rootPlaceId = v1

    if rootPlaceId then
        rootPlaceId = v1.rootPlaceId
    end

    local v2 = {universeId}
    local v3 = {rootPlaceId, u4}
    local u59 = useOptimisticUpdateStatus(
        React.useCallback(
            function(a1) -- Line: 60; upvalues: Game (upval), universeId (val); types: a1: boolean?
                return Game.getVotesStore(false).updateUserVote(universeId, a1)
            end,
            v2
        ),
        (React.useCallback(
            function(a1)
                -- Line: 65
                -- upvalues: u4 (val), SetCurrentToastMessage (upval), ToastType (upval)
                -- upvalues: GetFFlagEdpPlayerFeedbackEnabled (upval), rootPlaceId (val), Game (upval)
                if a1 == nil then
                    return
                end

                if a1.type ~= "error" then
                    if a1.type == "success" then
                        local userVote = a1.userVote

                        if GetFFlagEdpPlayerFeedbackEnabled() and userVote ~= nil and rootPlaceId then
                            Game.getUserVoteFeedbackMetadataStore(false).getAndFetchUserVoteFeedbackMetadata(rootPlaceId)
                        end
                    end

                    return
                end

                local v1 = "Feature.Toast.VoteError.Default"
                local reasonForNotVoteable = a1.reasonForNotVoteable

                if reasonForNotVoteable == "PlayGame" then
                    v1 = "Feature.Toast.VoteError.PlayGame"
                elseif reasonForNotVoteable == "FloodCheckThresholdMet" then
                    v1 = "Feature.Toast.VoteError.FloodCheckThresholdMet"
                elseif reasonForNotVoteable == "AssetNotVoteable" then
                    v1 = "Feature.Toast.VoteError.AssetNotVoteable"
                end

                u4(
                    SetCurrentToastMessage({toastType = ToastType.NetworkingError, toastMessage = v1})
                )
            end,
            v3
        ))
    )
    local v4 = {universeId, u26, rootPlaceId, u59, u4}
    local u70 = React.useCallback(
        function(a1)
            -- Line: 99
            -- upvalues: u26 (val), rootPlaceId (val), Players (upval), gameVote (upval)
            -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (upval), universeId (val)
            -- upvalues: GetFFlagEdpPlayerFeedbackEnabled (upval), Game (upval), u59 (val)
            -- types: a1: boolean?
            local userVote = u26 and u26.userVote
            local v1 = a1

            if userVote == a1 then
                v1 = nil
            end

            if rootPlaceId then
                gameVote(
                    {
                        uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                        placeId = rootPlaceId,
                        vote = if v1 ~= true then if v1 ~= false then "NotVoted" else "DownVoted" else "UpVoted",
                        prevVote = if userVote ~= true then
                            if userVote ~= false then "NotVoted" else "DownVoted"
                        else
                            "UpVoted",
                        targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else universeId,
                    },
                    "ExperienceDetailsVoteChip"
                )
            end

            if GetFFlagEdpPlayerFeedbackEnabled() and rootPlaceId then
                Game.getUserVoteFeedbackMetadataStore(false).clearItem(rootPlaceId)
            end

            u59(v1)
        end,
        v4
    )
    local v5 = {u70}
    local v6 = React.useCallback(
        function() -- Line: 139; upvalues: u70 (val)
            u70(true)
        end,
        v5
    )
    local v7 = {u70}
    v4 = React.useCallback(
        function() -- Line: 143; upvalues: u70 (val)
            u70(false)
        end,
        v7
    )
    local v8 = {u15}
    v5 = React.useMemo(
        function() -- Line: 147; upvalues: VotesUtils (upval), u15 (val)
            return VotesUtils.getRatingDisplayText(u15)
        end,
        v8
    )
    local v9 = {u26}
    v7 = React.useMemo(
        function() -- Line: 151; upvalues: u26 (val), IconVariant (upval)
            if u26 and u26.userVote == true then
                return IconVariant.Filled
            end

            return IconVariant.Regular
        end,
        v9
    )
    local v10 = {u26}
    v8 = React.useMemo(
        function() -- Line: 158; upvalues: u26 (val), IconVariant (upval)
            if u26 and u26.userVote == false then
                return IconVariant.Filled
            end

            return IconVariant.Regular
        end,
        v10
    )

    if not useAppPolicy(function(a1) -- Line: 165
        return a1.getGamePlaysAndRatings()
    end) then
        return nil
    end

    return React.createElement(
        SduiDualActionChip,
        {
            text = v5,
            leadingIconName = Foundation.Enums.IconName.ThumbUp,
            leadingIconVariant = v7,
            leadingOnActivated = v6,
            trailingIconName = Foundation.Enums.IconName.ThumbDown,
            trailingIconVariant = v8,
            trailingOnActivated = v4,
            layoutOrder = layoutOrder,
        }
    )
end)
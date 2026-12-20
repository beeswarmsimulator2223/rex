-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceAssociatedItemsRow
-- Decompile time: 7.98 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local RoactUtils = require(Parent.RoactUtils)
local Cryo = require(Parent.Cryo)
local Game = (require(Parent.DataHydration)).Game

require(Parent.SduiCoreSystem)

local PlayerFeedback = require(Parent.PlayerFeedback)
local CentralOverlay = require(Parent.CentralOverlay)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local useTokens = Foundation.Hooks.useTokens
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local GamePlayerFeedbackPrompt = PlayerFeedback.GamePlayerFeedbackPrompt
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SduiAssociatedItemsRow = require(ServerDrivenUi.Content.SduiAssociatedItemsRow)
local GetFFlagEdpPlayerFeedbackEnabled = SharedFlags.GetFFlagEdpPlayerFeedbackEnabled

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: useTokens (val), useDispatch (val), Game (val), SignalsReact (val), React (val)
    -- upvalues: GetFFlagEdpPlayerFeedbackEnabled (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: SduiAssociatedItemsRow (val), Cryo (val), GamePlayerFeedbackPrompt (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local v1 = useTokens()
    local u5 = useDispatch()
    local universeId = a1.universeId
    local v2 = SignalsReact.useSignalState((Game.getGameInfoStore(false)).getAndFetchGameInfo(universeId).data)
    local rootPlaceId = v2

    if rootPlaceId then
        rootPlaceId = v2.rootPlaceId
    end

    local u31 = SignalsReact.useSignalState((Game.getVotesStore(false)).getAndFetchUserVote(universeId).data)
    local v3 = {rootPlaceId}
    local u42 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 49; upvalues: rootPlaceId (val), Game (upval)
                if not rootPlaceId then
                    return nil
                end

                return Game.getUserVoteFeedbackMetadataStore(a1).getUserVoteFeedbackMetadata(rootPlaceId).data(a1)
            end,
            v3
        ))
    )
    local canSubmitReview = GetFFlagEdpPlayerFeedbackEnabled() and u42 and u42.canSubmitReview
    local v4 = {rootPlaceId}
    local u53 = React.useCallback(
        function() -- Line: 66; upvalues: rootPlaceId (val), Game (upval)
            if rootPlaceId then
                Game.getUserVoteFeedbackMetadataStore(false).clearItem(rootPlaceId)
            end
        end,
        v4
    )
    local v5 = {u42, universeId, u5, u31, u53}
    local v6 = React.useCallback(
        function()
            -- Line: 74
            -- upvalues: u42 (val), u31 (val), u5 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            -- upvalues: universeId (val), u53 (val)
            if u42 and u42.canSubmitReview and u31 then
                local v1, v2, v3

                if u31.userVote == true then
                    v1 = {[true] = "Upvote", [false] = "Downvote"}
                    v2 = nil

                    for i, j in u42.categories do
                        if j.type == v1[u31.userVote] then
                            v2 = j
                            break
                        end
                    end

                    v3 = {
                        rootPlaceId = u42.rootPlaceId,
                        canSubmitReview = u42.canSubmitReview,
                        canSubmitComment = u42.canSubmitComment,
                        categoryType = v1[u31.userVote],
                        category = v2,
                        comment = u42.comment,
                        metadata = u42.metadata,
                    }
                    u5(
                        SetCentralOverlay(
                            CentralOverlayType.GamePlayerFeedbackForm,
                            {
                                universeId = universeId,
                                playerFeedbackMetadata = v3,
                                onSubmitted = u53,
                            }
                        )
                    )
                elseif u31.userVote == false then
                    v1 = {[true] = "Upvote", [false] = "Downvote"}
                    v2 = nil

                    for k, n in u42.categories do
                        if n.type == v1[u31.userVote] then
                            v2 = n
                            break
                        end
                    end

                    v3 = {
                        rootPlaceId = u42.rootPlaceId,
                        canSubmitReview = u42.canSubmitReview,
                        canSubmitComment = u42.canSubmitComment,
                        categoryType = v1[u31.userVote],
                        category = v2,
                        comment = u42.comment,
                        metadata = u42.metadata,
                    }
                    u5(
                        SetCentralOverlay(
                            CentralOverlayType.GamePlayerFeedbackForm,
                            {
                                universeId = universeId,
                                playerFeedbackMetadata = v3,
                                onSubmitted = u53,
                            }
                        )
                    )
                end
            end
        end,
        v5
    )
    local createElement = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = layoutOrder,
    }
    local v8 = {
        MinHeightConstraint = React.createElement(
            "UISizeConstraint",
            {MinSize = Vector2.new(0, v1.Size.Size_700)}
        ),
    }
    v8.Layout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v1.Padding.Small),
        }
    )
    v8.ChipsRow = React.createElement(
        SduiAssociatedItemsRow,
        Cryo.Dictionary.join(
            a1,
            {layoutOrder = 1}
        )
    )
    v8.FeedbackPrompt = if not canSubmitReview or not rootPlaceId then
        nil
    else
        React.createElement(
            GamePlayerFeedbackPrompt,
            {LayoutOrder = 2, placeId = rootPlaceId, onButtonClick = v6, onDimiss = u53}
        )

    return createElement("Frame", v7, v8)
end)
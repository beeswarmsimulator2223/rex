-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.ReactionButton.usePickerReactions
-- Decompile time: 2.03 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsCommon)

local SignalsReact = require(Parent.SignalsReact)
local reactionTypesFromEmojis_2 = require(Moments.Utils.reactionTypesFromEmojis)
local FFlagMomentsEmojiSetsApi = require(Moments.Flags.FFlagMomentsEmojiSetsApi)
local useSignalState = SignalsReact.useSignalState
local MomentsGetMomentsReactionsStore = if not FFlagMomentsEmojiSetsApi then
    nil
else
    require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local PICKER_REACTION_ORDER = reactionTypesFromEmojis_2.PICKER_REACTION_ORDER
local reactionTypesFromEmojis = reactionTypesFromEmojis_2.reactionTypesFromEmojis
local u32 = if not FFlagMomentsEmojiSetsApi then
    nil
else
    function(a1) -- Line: 24; upvalues: MomentsGetMomentsReactionsStore (val), reactionTypesFromEmojis (val)
        assert(MomentsGetMomentsReactionsStore ~= nil, "expected Moments reactions store when FFlagMomentsEmojiSetsApi is on")

        local getEmojis = MomentsGetMomentsReactionsStore(false).getEmojis
        assert(getEmojis ~= nil, "expected getEmojis when FFlagMomentsEmojiSetsApi is on")

        return reactionTypesFromEmojis(getEmojis(a1))
    end

return function()
    -- Line: 33
    -- upvalues: PICKER_REACTION_ORDER (val), FFlagMomentsEmojiSetsApi (val), useSignalState (val), u32 (val)
    local v1 = PICKER_REACTION_ORDER

    if FFlagMomentsEmojiSetsApi then
        v1 = useSignalState(u32)
    end

    return v1
end
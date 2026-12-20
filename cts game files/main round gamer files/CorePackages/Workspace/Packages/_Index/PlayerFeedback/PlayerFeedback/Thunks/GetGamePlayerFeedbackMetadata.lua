-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Thunks.GetGamePlayerFeedbackMetadata
-- Decompile time: 3.88 ms

local PlayerFeedback = script:FindFirstAncestor("PlayerFeedback")
local Parent = PlayerFeedback.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local GameGetPlayerFeedbackMetadata = require(PlayerFeedback.Utils.GameGetPlayerFeedbackMetadata)
local FeedbackChannel = require(PlayerFeedback.Enums.FeedbackChannel)
local VoteStatus = require(Parent.GameVotesRodux).Enums.VoteStatus
local t = require(Parent.t)
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError

require(PlayerFeedback.Types)

local function fetchKeymapper(a1) -- Line: 14
    return "luaapp.asset-review-api.channels" .. a1
end

local u37 = {[VoteStatus.VotedUp] = "Upvote", [VoteStatus.VotedDown] = "Downvote"}

local function findCategoryByType(a1, a2) -- Line: 23
    for i, v in ipairs(a1) do
        if v.type == a2 then
            return v
        end
    end

    return nil
end

local v1 = {}
local u80 = t.interface({
    capabilities = t.interface({
        can_submit_review = t.boolean,
        can_submit_category_options = t.boolean,
        can_submit_comment = t.boolean,
    }),
    categories = t.array(
        t.interface({
            type = t.string,
            label = t.string,
            allows_multiple_selections = t.boolean,
            options = t.array(
                t.interface({id = t.string, label = t.string})
            ),
        })
    ),
    comment = t.interface({
        label = t.string,
        placeholder_text = t.string,
        minimum_length = t.number,
        maximum_length = t.number,
    }),
    metadata = t.interface({
        disclaimer_label = t.string,
        submit_button_label = t.string,
        form_title_label = t.string,
    }),
})

function v1.Get(a1, a2, a3, a4)
    -- Line: 62
    -- upvalues: PerformFetch (val), GameGetPlayerFeedbackMetadata (val), FeedbackChannel (val), u80 (val)
    -- upvalues: flaggedMutedError (val), Promise (val), u37 (val)
    -- types: a2: string, a3: string, a4: string
    return PerformFetch.Single(
        "luaapp.asset-review-api.channels" .. a3,
        function(a1_2)
            -- Line: 63
            -- upvalues: GameGetPlayerFeedbackMetadata (upval), a1 (val), FeedbackChannel (upval), a3 (val), u80 (upval)
            -- upvalues: flaggedMutedError (upval), Promise (upval), u37 (upval), a4 (val)
            return (GameGetPlayerFeedbackMetadata(a1, FeedbackChannel.ExperienceDiscoveryPage, a3)):andThen(
                function(a1)
                    -- Line: 65
                    -- upvalues: u80 (upval), flaggedMutedError (upval), Promise (upval), u37 (upval), a4 (upval)
                    -- upvalues: a3 (upval)
                    local v1
                    local responseBody = a1 and a1.responseBody
                    local v2, v3 = u80(responseBody)

                    if not v2 then
                        flaggedMutedError("PlayerFeedbackMetadata", v3)
                        return Promise.reject({HttpError = Enum.HttpError.OK})
                    end

                    local v4 = u37[a4]

                    for i, v in ipairs(responseBody.categories) do
                        if v.type == v4 then
                            v1 = v

                            if v1 ~= nil then
                                return Promise.resolve({
                                    rootPlaceId = a3,
                                    canSubmitReview = responseBody.capabilities.can_submit_review,
                                    canSubmitComment = responseBody.capabilities.can_submit_comment,
                                    categoryType = v4,
                                    category = v1,
                                    comment = responseBody.comment,
                                    metadata = responseBody.metadata,
                                })
                            end

                            flaggedMutedError("PlayerFeedbackMetadata", string.format("Invalid category from player feedback metadata response: %s", v4))

                            return Promise.reject({HttpError = Enum.HttpError.OK})
                        end
                    end

                    v1 = nil

                    if v1 ~= nil then
                        return Promise.resolve({
                            rootPlaceId = a3,
                            canSubmitReview = responseBody.capabilities.can_submit_review,
                            canSubmitComment = responseBody.capabilities.can_submit_comment,
                            categoryType = v4,
                            category = v1,
                            comment = responseBody.comment,
                            metadata = responseBody.metadata,
                        })
                    end

                    flaggedMutedError("PlayerFeedbackMetadata", string.format("Invalid category from player feedback metadata response: %s", v4))

                    return Promise.reject({HttpError = Enum.HttpError.OK})
                end,
                function(a1) -- Line: 94; upvalues: Promise (upval)
                    return Promise.reject(a1)
                end
            )
        end
    )
end

function v1.GetFetchingStatus(a1, a2) -- Line: 100; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.asset-review-api.channels" .. a2)
end

return v1
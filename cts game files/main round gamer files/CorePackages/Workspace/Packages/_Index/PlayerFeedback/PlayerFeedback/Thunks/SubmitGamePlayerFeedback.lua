-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Thunks.SubmitGamePlayerFeedback
-- Decompile time: 1.00 ms

local PlayerFeedback = script:FindFirstAncestor("PlayerFeedback")
local Parent = PlayerFeedback.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local PostGamePlayerFeedback = require(PlayerFeedback.Utils.PostGamePlayerFeedback)
local FeedbackChannel = require(PlayerFeedback.Enums.FeedbackChannel)

local function fetchKeymapper(a1) -- Line: 8
    return "luaapp.asset-review-api.channels.reviews" .. a1
end

return {
    Post = function(a1, a2, a3, a4, a5)
        -- Line: 14
        -- upvalues: PerformFetch (val), PostGamePlayerFeedback (val), FeedbackChannel (val), Promise (val)
        -- types: a2: string, a3: string, a4: table, a5: string
        return PerformFetch.Single(
            "luaapp.asset-review-api.channels.reviews" .. a2,
            function(a1_2)
                -- Line: 21
                -- upvalues: PostGamePlayerFeedback (upval), a1 (val), FeedbackChannel (upval), a2 (val), a3 (val)
                -- upvalues: a4 (val), a5 (val), Promise (upval)
                return (PostGamePlayerFeedback(a1, FeedbackChannel.ExperienceDiscoveryPage, a2, a3, a4, a5)):andThen(
                    function(a1) -- Line: 29; upvalues: Promise (upval)
                        return Promise.resolve(a1)
                    end,
                    function(a1) -- Line: 31; upvalues: Promise (upval)
                        return Promise.reject(a1)
                    end
                )
            end
        )
    end,
    GetPostingStatus = function(a1, a2) -- Line: 36; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.asset-review-api.channels.reviews" .. a2)
    end,
}
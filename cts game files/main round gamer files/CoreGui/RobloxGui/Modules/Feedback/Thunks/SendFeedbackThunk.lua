-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Thunks.SendFeedbackThunk
-- Decompile time: 1.64 ms

local CorePackages = game:GetService("CorePackages")
local Promise = (require(CorePackages.Packages.InGameMenuDependencies)).Promise
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local PostFeedback = require(Parent.Network.PostFeedback)
local IncrementFeedbackSubmissionAttempts = require(Parent.Actions.IncrementFeedbackSubmissionAttempts)

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 17
    -- upvalues: PerformFetch (val), PostFeedback (val), IncrementFeedbackSubmissionAttempts (val), Promise (val)
    return PerformFetch.Single(
        "PostFeedbackRequest",
        function(a1_2)
            -- Line: 28
            -- upvalues: PostFeedback (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val)
            -- upvalues: IncrementFeedbackSubmissionAttempts (upval), a8 (val), Promise (upval)
            return (PostFeedback(a1, a2, a3, a4, a5, a6, a7)):andThen(
                function(a1)
                    -- Line: 37
                    -- upvalues: a1_2 (val), IncrementFeedbackSubmissionAttempts (upval), a8 (upval), Promise (upval)
                    a1_2:dispatch((IncrementFeedbackSubmissionAttempts(a8)))
                    return Promise.resolve(a1)
                end,
                function(a1) -- Line: 40; upvalues: Promise (upval)
                    return Promise.reject(a1)
                end
            )
        end
    )
end
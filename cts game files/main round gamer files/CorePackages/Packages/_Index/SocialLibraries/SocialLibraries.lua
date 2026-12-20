-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries
-- Decompile time: 0.56 ms

local UIBlox = require(script.Parent.UIBlox)
return {
    config = function(a1) -- Line: 5; upvalues: UIBlox (val)
        if a1.UIBloxConfig then
            UIBlox.init(a1.UIBloxConfig)
        end

        return {
            Analytics = require(script.Analytics),
            Components = require(script.Components),
            Conversation = require(script.Conversation),
            Dictionary = require(script.Dictionary),
            User = require(script.User),
            Utils = require(script.Utils),
            RoactLayout = require(script.RoactLayout),
            RoactPaginator = require(script.RoactPaginator),
            RoduxTools = require(script.RoduxTools),
            populate = require(script.populate),
            TestingAnalytics = require(script.TestingAnalytics),
            ReleaseHelpers = require(script.ReleaseHelpers),
            Flags = require(script.Flags),
            StoryMiddleware = require(script.StoryMiddleware),
            Context = require(script.Context),
        }
    end,
}
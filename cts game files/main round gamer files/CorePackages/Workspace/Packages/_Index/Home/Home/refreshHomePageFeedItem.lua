-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.refreshHomePageFeedItem
-- Decompile time: 1.55 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Promise = require(Parent.Promise)

require(Parent.SduiCoreSystem)

local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local fetchHomePage = require(Home.fetchHomePage)
local FFlagSduiRefreshFeedItemIsOmissionExpected = (require(Parent.SharedFlags)).FFlagSduiRefreshFeedItemIsOmissionExpected

return function(a1, a2, a3, a4, a5)
    -- Line: 17
    -- upvalues: SduiLoadTimer (val), AppPage (val), fetchHomePage (val)
    -- upvalues: FFlagSduiRefreshFeedItemIsOmissionExpected (val), Promise (val)
    -- types: a1: string, a2: string, a3: string, a4: function, a5: table
    local u9 = SduiLoadTimer.createLoadTimer(AppPage.Home)
    u9.start("feed-item-refresh")

    return (fetchHomePage(
        u9,
        {
            requestIntent = a3,
            contextualFeatures = a5.contextFeatures,
            focusedRefresh = {
                topicId = a1,
                feedItemKey = a2,
                reportError = a4,
                isOmissionExpected = if not FFlagSduiRefreshFeedItemIsOmissionExpected then nil else a5.isOmissionExpected,
            },
        }
    )):andThen(
        function(a1) -- Line: 37; upvalues: u9 (val)
            u9.logRefreshComplete()
            return a1
        end,
        function(a1) -- Line: 40; upvalues: u9 (val), Promise (upval)
            u9.logRefreshComplete()
            return Promise.reject(a1)
        end
    )
end
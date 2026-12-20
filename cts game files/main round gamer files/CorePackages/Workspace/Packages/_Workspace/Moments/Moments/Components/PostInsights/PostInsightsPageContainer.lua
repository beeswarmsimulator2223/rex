-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.PostInsightsPageContainer
-- Decompile time: 2.21 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState

require(script.Parent.createPostInsightsPageStore)

local getPostInsightsPageStore = require(script.Parent.getPostInsightsPageStore)
local PostInsightsPageView = require(script.Parent.PostInsightsPageView)
local usePostInsightsPageViewModel = require(script.Parent.usePostInsightsPageViewModel)

local function PostInsightsPage(a1)
    -- Line: 22
    -- upvalues: usePostInsightsPageViewModel (val), React (val), PostInsightsPageView (val)
    -- types: a1: table
    return React.createElement(PostInsightsPageView, (usePostInsightsPageViewModel(a1.context, a1.onBack)))
end

return React.memo(function()
    -- Line: 27
    -- upvalues: getPostInsightsPageStore (val), useSignalState (val), React (val), PostInsightsPage (val)
    local v1 = getPostInsightsPageStore(false)
    local v2 = useSignalState(v1.getIsOpen)
    local v3 = useSignalState(v1.getContext)

    if v2 and v3 ~= nil then
        return React.createElement(
            PostInsightsPage,
            {key = v3.moment.momentId, context = v3, onBack = v1.close}
        )
    end

    return nil
end)
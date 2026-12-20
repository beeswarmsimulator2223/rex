-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.EndState.MomentsEndStateItem
-- Decompile time: 1.27 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useFeed = require(Moments.Components.Feed.FeedContext).useFeed
local MomentsEndStateView = require(script.Parent.MomentsEndStateView)
local u28 = Signals.createSignal(true)

return function(a1)
    -- Line: 26
    -- upvalues: useFeed (val), SignalsReact (val), u28 (val), React (val), MomentsEndStateView (val)
    -- types: a1: table
    local v1 = useFeed()
    local v2 = SignalsReact.useSignalState(v1.getCanLoadMoreBeyondLimit or u28)
    local loadMoreBeyondLimit = v1.loadMoreBeyondLimit

    return React.createElement(
        MomentsEndStateView,
        {
            LayoutOrder = a1.LayoutOrder,
            onLoadMore = React.useCallback(
                function() -- Line: 32; upvalues: loadMoreBeyondLimit (val)
                    if loadMoreBeyondLimit ~= nil then
                        loadMoreBeyondLimit()
                    end
                end,
                {loadMoreBeyondLimit}
            ),
            showLoadMore = v2,
        }
    )
end
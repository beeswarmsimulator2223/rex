-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.FeedNavigationBar
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.FeedTypes)

local NavigationBar = require(script.Parent.NavigationBar)

return function(a1) -- Line: 35; upvalues: SignalsReact (val), React (val), NavigationBar (val); types: a1: table
    local v1
    local v2 = SignalsReact.useSignalState(a1.pager.getItems)
    local v3 = SignalsReact.useSignalState(a1.pager.getCurrentIndex)
    local v4 = #v2
    local v5 = v2[v4]

    return React.createElement(
        NavigationBar,
        {
            active = a1.active,
            currentIndex = math.min(v3, (math.max(if v5 == nil then v4 else if v5.kind ~= "skeleton" then v4 else v4 - 1, 1))),
            numItems = v1,
            onScrollToNext = a1.onScrollToNext,
            onScrollToPrevious = a1.onScrollToPrevious,
            zIndex = a1.zIndex,
        }
    )
end
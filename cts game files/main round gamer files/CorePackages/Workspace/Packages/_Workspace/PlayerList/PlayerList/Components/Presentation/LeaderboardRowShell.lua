-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LeaderboardRowShell
-- Decompile time: 3.03 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local Constants = require(Parent_2.Common.Constants)
local usePreferredBackgroundStyle = require(Parent_2.Hooks.usePreferredBackgroundStyle)

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), usePreferredBackgroundStyle (val), Constants (val), React (val), View (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local v1 = usePreferredBackgroundStyle(useTokens().Color.OverMedia.OverMedia_100)
    local flexTag = a1.flexTag or Constants.ROW_FLEX_TAG
    local v2 = {
        RowContent = React.createElement(
            View,
            {tag = ("size-full %*"):format(flexTag)},
            a1.children
        ),
    }

    if a1.isHighlighted then
        v2.Highlight = React.createElement(
            View,
            {tag = "size-full", ZIndex = 0, backgroundStyle = v1}
        )
    end

    if a1.showDivider then
        v2.Divider = React.createElement(
            Foundation.Divider,
            {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1)}
        )
    end

    local selection = a1.selection

    if selection == nil then
        selection = if not a1.onActivated then
            Constants.NOT_SELECTABLE
        else
            Constants.SELECTABLE
    end

    return React.createElement(
        View,
        {
            testId = "leaderboard-row-shell",
            Size = UDim2.new(1, 0, 0, a1.rowHeight),
            LayoutOrder = a1.layoutOrder,
            onActivated = a1.onActivated,
            ref = a1.rowRef,
            selection = selection,
        },
        v2
    )
end)
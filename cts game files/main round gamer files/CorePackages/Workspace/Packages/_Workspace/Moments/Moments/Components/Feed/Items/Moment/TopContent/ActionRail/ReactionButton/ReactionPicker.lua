-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.ReactionButton.ReactionPicker
-- Decompile time: 2.68 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)

require(Parent.MomentsCommon)

local React = require(Parent.React)
local MomentContext = require(script.Parent.Parent.Parent.Parent.MomentContext)
local useReactionCommit = require(script.Parent.Parent.Parent.Parent.Reactions.useReactionCommit)
local PickerItem = require(script.Parent.PickerItem)
local usePickerReactions = require(script.Parent.usePickerReactions)
local View = Foundation.View

return React.memo(function()
    -- Line: 17
    -- upvalues: MomentContext (val), useReactionCommit (val), usePickerReactions (val), React (val), PickerItem (val)
    -- upvalues: View (val)
    local v1
    local store = MomentContext.useMoment().store
    local u5 = useReactionCommit()
    local v2 = usePickerReactions()
    local useCallback = React.useCallback
    local v3 = {store.setReactionPickerOpen, u5}
    local v4 = useCallback(
        function(a1, a2) -- Line: 24; upvalues: u5 (val), store (val); types: a2: userdata?
            u5("pickerSelect", a2, a1)
            store.setReactionPickerOpen(false)
        end,
        v3
    )
    local v5 = {}

    for i, j in v2 do
        v1 = ("reaction_%*"):format(j)
        v5[v1] = (React.createElement(
            PickerItem,
            {reaction = j, index = i, onSelect = v4}
        ))
    end

    return React.createElement(
        View,
        {tag = "row align-x-center align-y-center gap-medium size-0-1400 auto-x padding-x-large"},
        v5
    )
end)
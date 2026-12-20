-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidateRow.TrustedFriendCandidateRow
-- Decompile time: 2.43 ms

local Parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.UserList)

local useImpressionsTagger = require(Parent.Impressions).useImpressionsTagger
local useTrustedFriendCandidateRowViewModel = require(script.Parent.useTrustedFriendCandidateRowViewModel)
local View = Foundation.View

return function(a1)
    -- Line: 21
    -- upvalues: useTrustedFriendCandidateRowViewModel (val), React (val), useImpressionsTagger (val), View (val)
    local v1 = useTrustedFriendCandidateRowViewModel(a1)
    local v2 = React.useRef(nil)

    useImpressionsTagger(v2, a1.impressionsTag, a1.absolutePosition)

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", ref = v2},
        {Row = a1.createRow(v1)}
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidatesSection.TrustedFriendCandidatesSectionContainer
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("TrustedFriendCandidates")).Parent
local React = require(Parent.React)
local TrustedFriendCandidatesSectionView = require(script.Parent.TrustedFriendCandidatesSectionView)
local useTrustedFriendCandidatesSectionViewModel = require(script.Parent.useTrustedFriendCandidatesSectionViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useTrustedFriendCandidatesSectionViewModel (val), React (val), TrustedFriendCandidatesSectionView (val)
    return React.createElement(TrustedFriendCandidatesSectionView, (useTrustedFriendCandidatesSectionViewModel(a1)))
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.TrustedFriendCandidatesHost.useTrustedFriendCandidatesExposureLogging
-- Decompile time: 0.75 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local React = require(Parent.React)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local FStringTrustedFriendCandidatesSectionIxpLayer = require(FriendsLanding.Flags.FStringTrustedFriendCandidatesSectionIxpLayer)

return function(a1)
    -- Line: 12
    -- upvalues: React (val), IXPServiceWrapper (val), FStringTrustedFriendCandidatesSectionIxpLayer (val)
    -- types: a1: boolean?
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 13
            -- upvalues: a1 (val), IXPServiceWrapper (upval), FStringTrustedFriendCandidatesSectionIxpLayer (upval)
            if a1 then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringTrustedFriendCandidatesSectionIxpLayer)
            end
        end,
        v1
    )
end
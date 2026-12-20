-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.GroupHeader
-- Decompile time: 0.82 ms

local Groups = script:FindFirstAncestor("Groups")
return table.freeze({
    FrameContext = require(Groups.Contexts.GroupPageFrameContext),
    aboutStore = require(Groups.Stores.createGroupAboutStore)(),
    EventNames = require(Groups.Analytics.EventNames),
    contentMaxWidth = (require(Groups.Common.constants)).COMMUNITY_CONTENT_MAX_WIDTH,
    getEntryIdentifier = require(Groups.Common.getHeaderEntryIdentifier),
    verificationModalRoute = (require(Groups.Navigation.GroupsRoutes)).CommunityVerificationModal,
})
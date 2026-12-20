-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.fetchShareLink
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentsGetMomentsShareLinkStore = require(Parent.DataHydration.MomentsGetMomentsShareLinkStore)

return function(a1) -- Line: 15; upvalues: MomentsGetMomentsShareLinkStore (val); types: a1: table
    local v1 = MomentsGetMomentsShareLinkStore(false).getAndFetchShareLink(a1.momentId, a1.description, a1.title, a1.feedItemId)

    while v1.status(false) == "NotReady" do
        task.wait()
    end

    if v1.status(false) == "Ready" then
        return v1.data(false)
    end

    return nil
end
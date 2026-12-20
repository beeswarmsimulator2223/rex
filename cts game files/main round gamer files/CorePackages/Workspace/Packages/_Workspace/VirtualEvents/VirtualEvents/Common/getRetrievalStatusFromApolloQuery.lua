-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getRetrievalStatusFromApolloQuery
-- Decompile time: 3.70 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.ApolloClient)

local RetrievalStatus = require(VirtualEvents.Parent.Http).Enum.RetrievalStatus

return function(a1) -- Line: 16; upvalues: RetrievalStatus (val)
    if a1.loading then
        return RetrievalStatus.Fetching
    end

    if a1.data then
        return RetrievalStatus.Done
    end

    if a1.error then
        return RetrievalStatus.Failed
    end

    return RetrievalStatus.NotStarted
end
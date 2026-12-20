-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.useCommentCapabilities
-- Decompile time: 1.14 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommon = require(Parent.MomentsCommon)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlags.FFlagMomentsCommentsIxpEnabled
local u21 = table.freeze({canRead = true, canWrite = true, canReact = true})

if not FFlagMomentsComments and not FFlagMomentsCommentsIxpEnabled then
    return function() -- Line: 33; upvalues: u21 (val)
        return u21
    end
end

return function() -- Line: 25; upvalues: GetMomentsCapabilities (val), SignalsReact (val)
    local v1 = GetMomentsCapabilities(false)
    return {
        canRead = SignalsReact.useSignalState(v1.getCanReadComments),
        canWrite = SignalsReact.useSignalState(v1.getCanWriteComments),
        canReact = SignalsReact.useSignalState(v1.getCanReactToComments),
    }
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Comments.resolveCommentsNetwork
-- Decompile time: 2.24 ms

local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local SharedFlags = require(Parent.SharedFlags)

require(DataHydration.Moments.MomentsStoreTypes)

local FFlagMomentsCommentsUseMockNetwork = SharedFlags.FFlagMomentsCommentsUseMockNetwork
local v1 = game:DefineFastFlag("MomentsCommentsMockLatency", false)
local v2 = game:DefineFastFlag("MomentsCommentsMockPostedViewer", false)
local u67 = nil

if FFlagMomentsCommentsUseMockNetwork then
    local createCommentsMockNetwork = require(script.Parent.createCommentsMockNetwork)
    local LocalPlayer = Players.LocalPlayer
    local v3 = {fetchLatencySeconds = if not v1 then nil else 0.2}
    v3.postLatencySeconds = if not v1 then nil else 2
    v3.postAuthorUserId = if not v2 or LocalPlayer == nil or not (0 < LocalPlayer.UserId) then
        nil
    else
        tostring(LocalPlayer.UserId)
    u67 = createCommentsMockNetwork(v3)
end

return function(a1) -- Line: 32; upvalues: FFlagMomentsCommentsUseMockNetwork (val), u67 (ref)
    if FFlagMomentsCommentsUseMockNetwork then
        return u67
    end

    if a1 == nil then
        return nil
    end

    return a1.network
end
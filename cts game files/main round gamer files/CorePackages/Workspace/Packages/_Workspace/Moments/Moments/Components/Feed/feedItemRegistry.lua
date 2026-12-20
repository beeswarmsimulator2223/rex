-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.feedItemRegistry
-- Decompile time: 2.10 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(script.Parent.FeedTypes)

local Moment = require(script.Parent.Items.Moment)
local EndState = require(script.Parent.Items.EndState)
local CaughtUp = require(script.Parent.Items.CaughtUp)
local UnavailableMoment = require(script.Parent.Items.UnavailableMoment)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local u39 = {}

local function register(a1) -- Line: 24; upvalues: u39 (val); types: a1: table
    for i, j in a1 do
        u39[j.kind] = j
    end
end

for i, j in Moment do
    u39[j.kind] = j
end

for k, n in EndState do
    u39[n.kind] = n
end

for m, i5 in CaughtUp do
    u39[i5.kind] = i5
end

for i6, i7 in UnavailableMoment do
    u39[i7.kind] = i7
end

if FFlagMomentsRenderAvatarPostsInFeed then
    for i8, i9 in (require(script.Parent.Items.AvatarMoment)) do
        u39[i9.kind] = i9
    end
end

return u39
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Thunks.FetchUserFriends
-- Decompile time: 1.41 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local RetrievalStatus = require(CorePackages.Workspace.Packages.Http).Enum.RetrievalStatus
local ApiFetchUsersFriends = require(ShareGame.Thunks.ApiFetchUsersFriends)
local Constants = require(ShareGame.Constants)
local UserSorts = require(RobloxGui.Modules.Settings.Enum.UserSorts)
local GetFFlagInviteListRerank = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagInviteListRerank

return function(a1, a2)
    -- Line: 15
    -- upvalues: RetrievalStatus (val), ApiFetchUsersFriends (val), Constants (val), GetFFlagInviteListRerank (val)
    -- upvalues: UserSorts (val)
    return function(a1_2)
        -- Line: 16
        -- upvalues: a2 (val), RetrievalStatus (upval), ApiFetchUsersFriends (upval), a1 (val), Constants (upval)
        -- upvalues: GetFFlagInviteListRerank (upval), UserSorts (upval)
        if a1_2:getState().Friends.retrievalStatus[a2] ~= RetrievalStatus.Fetching then
            a1_2:dispatch((ApiFetchUsersFriends(a1, a2, Constants.ThumbnailRequest.InviteToGame, if not GetFFlagInviteListRerank() then nil else UserSorts.StatusFrequents)))
        end
    end
end
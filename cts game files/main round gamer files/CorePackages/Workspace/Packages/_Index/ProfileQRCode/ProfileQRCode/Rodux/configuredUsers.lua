-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Rodux.configuredUsers
-- Decompile time: 0.82 ms

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local convertActions = require(Parent.SocialReducerAdaptors).convertActions
local usersActionAdaptor = require(Parent.SocialReducerAdaptors).usersActionAdaptor
local RoduxUsers = require(script.Parent.RoduxUsers)
local u19 = {byUserId = {}, byUsername = {}}
local u23 = RoduxUsers.installReducer()

return function()
    -- Line: 14
    -- upvalues: convertActions (val), u23 (val), usersActionAdaptor (val), RoduxUsers (val), u19 (val)
    return convertActions(u23, usersActionAdaptor(RoduxUsers), u19)
end
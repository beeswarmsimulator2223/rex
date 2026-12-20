-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSignals.UserSignals
-- Decompile time: 1.11 ms

local Parent = script.Parent
local FFlagLuaAppSupportInterestTagCatcher = (require(Parent.SharedFlags)).FFlagLuaAppSupportInterestTagCatcher
local UserSignalTypes = require(script.UserSignalTypes)
local PostSendUserSignals = require(script.PostSendUserSignals)

return {
    PostSendUserSignal = require(script.PostSendUserSignal),
    PostSendUserSignals = if not FFlagLuaAppSupportInterestTagCatcher then nil else PostSendUserSignals,
    UserSignalTypes = UserSignalTypes,
    ["jest.config"] = script["jest.config"],
}
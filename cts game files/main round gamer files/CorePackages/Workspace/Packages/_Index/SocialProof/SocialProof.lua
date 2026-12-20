-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof
-- Decompile time: 0.81 ms

local installReducer = require(script.Rodux.installReducer)
local Chips = require(script.Containers.Chips)
local UserLists = require(script.Containers.UserLists)

return {
    ["jest.config"] = script["jest.config"],
    RoduxKey = require(script.Common.Constants).RODUX_KEY,
    installReducer = installReducer,
    Chips = Chips,
    UserLists = UserLists,
}
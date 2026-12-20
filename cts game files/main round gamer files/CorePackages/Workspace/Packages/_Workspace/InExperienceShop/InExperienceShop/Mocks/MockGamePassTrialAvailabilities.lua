-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Mocks.MockGamePassTrialAvailabilities
-- Decompile time: 1.62 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)

require(InExperienceShop.Types)

local u12 = {}
local u13 = {}
local u14 = {}

return {
    fetchGamePassTrialAvailabilities = function(a1) -- Line: 13; upvalues: u12 (val), u13 (val), u14 (val), Promise (val); types: a1: number
        local v1 = {available = {}, active = {}, redeemed = {}}

        for i, j in u12 do
            v1.available[j] = true
        end

        for k, n in u13 do
            v1.active[n] = true
        end

        for m, i5 in u14 do
            v1.redeemed[i5.gamePassId] = {gamePassId = i5.gamePassId, endTime = i5.endTime}
        end

        return Promise.resolve(v1)
    end,
}
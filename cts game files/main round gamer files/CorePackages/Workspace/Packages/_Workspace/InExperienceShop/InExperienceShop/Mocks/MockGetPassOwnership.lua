-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Mocks.MockGetPassOwnership
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local Promise = require(Parent.Promise)

return {
    getPassOwnership = function(a1, a2) -- Line: 8; upvalues: Promise (val); types: a1: userdata, a2: number
        return Promise.resolve(false)
    end,
}
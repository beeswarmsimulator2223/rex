-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.Users
-- Decompile time: 1.07 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local RoduxUsers = dependencies.RoduxUsers
local convertActions = dependencies.convertActions
local llama = dependencies.llama
local usersActionAdaptor = dependencies.usersActionAdaptor
local usersOmniActionAdaptor = require(script.Parent.usersOmniActionAdaptor)
local u17 = {byUserId = {}, byUsername = {}}
local u21 = RoduxUsers.installReducer()

local function v1(a1)
    -- Line: 17
    -- upvalues: llama (val), usersActionAdaptor (val), RoduxUsers (val), usersOmniActionAdaptor (val)
    return llama.Dictionary.join(usersActionAdaptor(RoduxUsers), usersOmniActionAdaptor(a1))
end

return function(a1)
    -- Line: 21
    -- upvalues: convertActions (val), u21 (val), llama (val), usersActionAdaptor (val), RoduxUsers (val)
    -- upvalues: usersOmniActionAdaptor (val), u17 (val)
    return convertActions(u21, llama.Dictionary.join(usersActionAdaptor(RoduxUsers), usersOmniActionAdaptor(a1)), u17)
end
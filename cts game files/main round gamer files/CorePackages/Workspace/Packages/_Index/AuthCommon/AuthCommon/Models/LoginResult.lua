-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Models.LoginResult
-- Decompile time: 3.03 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local ArgCheck = require(Parent.ArgCheck)
local t = require(Parent.t)
local FFlagEnableLuaAccountSwitch = require(Parent.SharedFlags).FFlagEnableLuaAccountSwitch
local u16 = {}
local u17 = {}
u16[u17] = true
local u43 = t.interface({
    user = t.interface({id = t.number, name = t.string}),
    twoStepVerificationData = t.optional(
        t.interface({mediaType = t.string, ticket = t.string})
    ),
    twoStepVerificationDataV2 = t.optional(
        t.interface({mediaType = t.string, ticket = t.string})
    ),
    accountBlob = t.optional(t.string),
})

function u16.new(a1) -- Line: 66; upvalues: FFlagEnableLuaAccountSwitch (val), u16 (val); types: a1: table?
    local v1 = {user = {id = "0", name = ""}}

    if a1 and type(a1) == "table" then
        if a1.user then
            local user = v1.user
            local id_2 = tostring(a1.user.id) or v1.user.id
            user.id = id_2
            local user_3 = v1.user
            local name = a1.user.name or v1.user.name
            user_3.name = name
        end

        if a1.twoStepVerificationData then
            v1.twoStepVerificationData = {
                mediaType = a1.twoStepVerificationData.mediaType or "",
                ticket = a1.twoStepVerificationData.ticket or "",
            }
        end

        if FFlagEnableLuaAccountSwitch and a1.accountBlob then
            v1.accountBlob = a1.accountBlob
        end
    end

    setmetatable(v1, u16)

    return v1
end

function u16.mock() -- Line: 95; upvalues: u16 (val)
    local v1 = u16.new()
    v1.user = {id = "1", name = "ROBLOX"}
    v1.twoStepVerificationData = {mediaType = "Email", ticket = "00000000-0000-0000-0000-000000000000"}

    return v1
end

function u16.fromJsonData(a1)
    -- Line: 111
    -- upvalues: u16 (val), u43 (val), FFlagEnableLuaAccountSwitch (val), ArgCheck (val)
    local v1 = u16.new()
    local v2, v3 = u43(a1)

    if not v2 then
        ArgCheck.assert(false, v3)
        return v1
    end

    v1.user = {id = tostring(a1.user.id), name = a1.user.name}

    if a1.twoStepVerificationData then
        v1.twoStepVerificationData = {
            mediaType = a1.twoStepVerificationData.mediaType,
            ticket = a1.twoStepVerificationData.ticket,
        }
    end

    if FFlagEnableLuaAccountSwitch and a1.accountBlob then
        v1.accountBlob = a1.accountBlob
        return v1
    end

    return v1
end

function u16.is(a1) -- Line: 142; upvalues: u17 (val)
    if type(a1) ~= "table" then
        return false
    end

    return a1[u17] == true
end

function u16.hasTwoStepData(a1) -- Line: 150; upvalues: u16 (val)
    return u16.is(a1) and type(a1.twoStepVerificationData) == "table"
end

u16.__index = u16

return u16
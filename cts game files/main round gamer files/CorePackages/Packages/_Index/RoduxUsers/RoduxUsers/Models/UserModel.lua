-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers.Models.UserModel
-- Decompile time: 2.80 ms

game:DefineFastFlag("EnableHasVerifiedBadgeUserModelValidation", false)

local MockId = require(script.Parent.MockId)
local u11 = {}

function u11.new(a1) -- Line: 7; upvalues: u11 (val)
    assert((u11.isValid(a1)))

    u11.__index = u11
    setmetatable(a1, u11)

    return a1
end

function u11.mock(a1) -- Line: 19; upvalues: u11 (val), MockId (val)
    local v1 = a1 or {}
    local new = u11.new
    local v2 = {}
    local id = v1.id or MockId()
    v2.id = id
    local username = v1.username or "UN_" .. tostring((math.random(100000, 99999999)))
    v2.username = username
    local displayName = v1.displayName or "DN_" .. tostring((math.random(100000, 99999999)))
    v2.displayName = displayName
    v2.hasVerifiedBadge = v1.hasVerifiedBadge or false
    v2.created = v1.created or ""

    return (new(v2))
end

function u11.isValid(a1) -- Line: 33
    if not a1 then
        return false, "Expected user information to be given"
    end

    if not a1.id then
        return false, "Expected user's id to be given"
    end

    if a1.id ~= "0" and not a1.username then
        return false, "Expected user's username to be given"
    end

    if not a1.displayName then
        return false, "Expected user's displayName to be given"
    end

    if game:GetFastFlag("EnableHasVerifiedBadgeUserModelValidation") and a1.hasVerifiedBadge == nil then
        return false, "Expected user's hasVerifiedBadge to be given"
    end

    return true, "Valid UserModel"
end

function u11.isEqual(a1, a2) -- Line: 52
    local v1

    if not game:GetFastFlag("EnableHasVerifiedBadgeUserModelValidation") then
        v1 = false

        if a1.id == a2.id then
            v1 = false

            if a1.username == a2.username then
                v1 = a1.displayName == a2.displayName
            end
        end

        return v1
    end

    v1 = false

    if a1.id == a2.id then
        v1 = false

        if a1.username == a2.username then
            v1 = false

            if a1.displayName == a2.displayName then
                v1 = a1.hasVerifiedBadge == a2.hasVerifiedBadge
            end
        end
    end

    return v1
end

return u11
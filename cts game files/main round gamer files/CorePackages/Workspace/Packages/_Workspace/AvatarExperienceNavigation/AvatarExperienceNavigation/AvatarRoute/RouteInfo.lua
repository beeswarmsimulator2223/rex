-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.AvatarRoute.RouteInfo
-- Decompile time: 7.28 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local tutils = require(Parent.tutils)
local t = require(Parent.t)
local AvatarScreen = require(AvatarExperienceNavigation.Enums.AvatarScreen)

require(script.Parent.Types)

local u21 = {}
u21.__index = u21
u21.Interface = t.strictInterface({name = t.string, key = t.string, params = t.table})

function u21.new(a1, a2, a3) -- Line: 20; upvalues: u21 (val); types: a1: string, a2: string
    local v1 = {name = a1, key = a2, params = a3 or {}}
    setmetatable(v1, u21)

    return v1
end

u21.EMPTY = u21.new(AvatarScreen.None, AvatarScreen.None)

function u21.__tostring(a1) -- Line: 32
    return string.format("%s(key=%s)", a1.name, (tostring(a1.key)))
end

function u21.__eq(a1, a2) -- Line: 36; upvalues: tutils (val)
    if rawequal(a1, a2) then
        return true
    end

    local v1 = false

    if a1.key == a2.key then
        v1 = false

        if a1.name == a2.name then
            v1 = tutils.shallowEqual(a1.params, a2.params, nil)
        end
    end

    return v1
end

return u21
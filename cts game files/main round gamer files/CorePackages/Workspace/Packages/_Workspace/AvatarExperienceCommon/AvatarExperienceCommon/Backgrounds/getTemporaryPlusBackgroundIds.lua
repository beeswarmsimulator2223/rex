-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.getTemporaryPlusBackgroundIds
-- Decompile time: 3.30 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local FStringAXPlusExclusiveBackgroundIds = require(Parent.AvatarExperienceFlags).FStringAXPlusExclusiveBackgroundIds
local u10 = nil
local u13 = table.freeze({})
local u14 = false

local function isNumericId(a1) -- Line: 9; types: a1: string
    return string.match(a1, "^%d+$") ~= nil
end

return function() -- Line: 13; upvalues: FStringAXPlusExclusiveBackgroundIds (val), u10 (ref), u13 (ref), u14 (ref)
    local v1
    local v2 = FStringAXPlusExclusiveBackgroundIds()

    if v2 == u10 then
        return u13, u14
    end

    u10 = v2

    if string.gsub(v2, "^%s*(.-)%s*$", "%1") == "" then
        u14 = false
        u13 = table.freeze({})

        return u13, u14
    end

    if string.find(v2, "[;|]") ~= nil then
        u14 = true
        u13 = table.freeze({})

        return u13, u14
    end

    local v3 = {}

    for i, j in string.split(v2, ",") do
        v1 = string.gsub(j, "^%s*(.-)%s*$", "%1")

        if v1 ~= "" then
            if not (string.match(v1, "^%d+$") ~= nil) then
                u14 = true
                u13 = table.freeze({})

                return u13, u14
            end

            v3[v1] = true
        end
    end

    u14 = false
    u13 = table.freeze(v3)

    return u13, u14
end
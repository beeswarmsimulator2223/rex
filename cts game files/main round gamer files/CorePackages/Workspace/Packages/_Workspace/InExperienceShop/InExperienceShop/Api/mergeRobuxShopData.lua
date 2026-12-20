-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.mergeRobuxShopData
-- Decompile time: 4.53 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local ROBUX_CATEGORY_NAME = Constants.ROBUX_CATEGORY_NAME

local function isRobuxNamed(a1) -- Line: 12; upvalues: ROBUX_CATEGORY_NAME (val); types: a1: table
    return a1.name == ROBUX_CATEGORY_NAME
end

local function findRobux(a1) -- Line: 16; upvalues: ROBUX_CATEGORY_NAME (val); types: a1: table
    for i, v in ipairs(a1) do
        if v.name == ROBUX_CATEGORY_NAME then
            return v
        end
    end

    return nil
end

local function replaceOrRemoveRobux(a1, a2) -- Line: 28; upvalues: ROBUX_CATEGORY_NAME (val); types: a1: table
    local v1 = table.create(#a1)
    local v2 = false
    local v3 = a2

    for i, v in ipairs(a1) do
        if not (v.name == ROBUX_CATEGORY_NAME) then
            table.insert(v1, v)
        else
            if v3 ~= nil then
                table.insert(v1, v3)
            end

            v2 = true
        end
    end

    if not v2 and v3 ~= nil then
        table.insert(v1, v3)
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 51
    -- upvalues: ROBUX_CATEGORY_NAME (val), replaceOrRemoveRobux (val)
    -- types: a1: table, a2: table
    local v1
    local sections = a3.sections
    local v2, v3, v4 = a3, a1, a2

    for i, v in ipairs(sections) do
        if v.name == ROBUX_CATEGORY_NAME then
            v1 = v

            if v1 ~= nil then
                for i2, i3 in ipairs(v2.categories) do
                    if i3.name == ROBUX_CATEGORY_NAME then
                        return (replaceOrRemoveRobux(v3, i3)), (replaceOrRemoveRobux(v4, v1))
                    end
                end
            end

            return (replaceOrRemoveRobux(v3, nil)), (replaceOrRemoveRobux(v4, v1))
        end
    end

    v1 = nil

    if v1 ~= nil then
        for i4, j in ipairs(v2.categories) do
            if j.name == ROBUX_CATEGORY_NAME then
                return (replaceOrRemoveRobux(v3, j)), (replaceOrRemoveRobux(v4, v1))
            end
        end
    end

    return (replaceOrRemoveRobux(v3, nil)), (replaceOrRemoveRobux(v4, v1))
end
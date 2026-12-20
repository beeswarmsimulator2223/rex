-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.GetConformedHumanoidDescription
-- Decompile time: 2.92 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local u14 = nil
local u15 = nil

local function removeDefaultClothing(a1, a2, a3) -- Line: 14; upvalues: AvatarEditorService (val)
    local AvatarRulesAsync = AvatarEditorService:GetAvatarRulesAsync()

    if not AvatarRulesAsync.DefaultClothingAssetLists then
        a3("No default clothing in avatar rules")
        return
    end

    local DefaultShirtAssetIds = AvatarRulesAsync.DefaultClothingAssetLists.DefaultShirtAssetIds
    local DefaultPantAssetIds = AvatarRulesAsync.DefaultClothingAssetLists.DefaultPantAssetIds

    if DefaultShirtAssetIds and DefaultPantAssetIds then
        local v1 = nil
        local v2, v3 = a1, a2

        for i, v in ipairs(DefaultShirtAssetIds) do
            if v == v2.Shirt then
                v1 = v1 or v2:Clone()
                v1.Shirt = 0
            end
        end

        for i2, i3 in ipairs(DefaultPantAssetIds) do
            if i3 == v2.Pants then
                v1 = v1 or v2:Clone()
                v1.Pants = 0
            end
        end

        v3(v1 or v2)

        return
    end

    a3("No default clothing ids in avatar rules")
end

return function(a1, a2)
    -- Line: 48
    -- upvalues: u14 (ref), Promise (val), u15 (ref), removeDefaultClothing (val), AvatarEditorService (val)
    if a1 ~= u14 then
        return Promise.new(function(a1_2, a2_2)
            -- Line: 59
            -- upvalues: AvatarEditorService (upval), a1 (val), u14 (upval), u15 (upval), a2 (val)
            -- upvalues: removeDefaultClothing (upval)
            coroutine.wrap(function()
                -- Line: 60
                -- upvalues: AvatarEditorService (upval), a1 (upval), u14 (upval), u15 (upval), a2 (upval), a1_2 (val)
                -- upvalues: removeDefaultClothing (upval), a2_2 (val)
                local success, err = pcall(function() -- Line: 61; upvalues: AvatarEditorService (upval), a1 (upval)
                    return AvatarEditorService:ConformToAvatarRulesAsync(a1)
                end)

                if not success then
                    a2_2(err)
                    return
                end

                u14 = a1
                u15 = err

                if a2 then
                    a1_2(err)
                    return
                end

                removeDefaultClothing(err, a1_2, a2_2)
            end)()
        end)
    end

    if a2 then
        return Promise.resolve(u15)
    end

    return Promise.new(function(a1, a2) -- Line: 53; upvalues: removeDefaultClothing (upval), u15 (upval)
        removeDefaultClothing(u15, a1, a2)
    end)
end
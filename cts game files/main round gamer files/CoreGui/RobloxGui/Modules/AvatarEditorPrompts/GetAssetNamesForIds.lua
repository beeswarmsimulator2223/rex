-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.GetAssetNamesForIds
-- Decompile time: 1.78 ms

local CorePackages = game:GetService("CorePackages")
local AvatarEditorService = game:GetService("AvatarEditorService")
local Promise = require(CorePackages.Packages.Promise)

return function(a1) -- Line: 6; upvalues: Promise (val), AvatarEditorService (val)
    return Promise.new(function(a1_2, a2) -- Line: 7; upvalues: AvatarEditorService (upval), a1 (val)
        local success, err = pcall(function() -- Line: 8; upvalues: AvatarEditorService (upval), a1 (upval)
            return AvatarEditorService:GetBatchItemDetailsAsync(a1, Enum.AvatarItemType.Asset)
        end)

        if not success then
            a2()
            return
        end

        local v1 = {}

        for i, v in ipairs(err) do
            v1[v.Id] = v.Name
        end

        a1_2(v1)
    end)
end
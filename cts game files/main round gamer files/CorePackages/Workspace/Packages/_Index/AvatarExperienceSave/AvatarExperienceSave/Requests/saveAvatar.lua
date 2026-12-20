-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Requests.saveAvatar
-- Decompile time: 0.84 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script:FindFirstAncestor("AvatarExperienceSave").Parent
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

return function(a1, a2, a3, a4)
    -- Line: 28
    -- upvalues: Promise (val), AvatarEditorService (val)
    -- types: a1: userdata, a3: table, a4: number?
    return Promise.new(function(a1_2, a2_2)
        -- Line: 34
        -- upvalues: AvatarEditorService (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        local v1 = AvatarEditorService:NoPromptSaveAvatar(a1, a2, a3, a4)

        while not v1 do
            AvatarEditorService.PromptSaveAvatarCompleted:Wait()

            v1 = AvatarEditorService:NoPromptSaveAvatar(a1, a2, a3, a4)
        end

        local v2, v3 = AvatarEditorService.PromptSaveAvatarCompleted:Wait()

        if v2 == Enum.AvatarPromptResult.Success then
            a1_2({avatarPromptResult = v2, humanoidDescriptionWithValidAssets = v3})
            return
        end

        a2_2({avatarPromptResult = v2})
    end)
end
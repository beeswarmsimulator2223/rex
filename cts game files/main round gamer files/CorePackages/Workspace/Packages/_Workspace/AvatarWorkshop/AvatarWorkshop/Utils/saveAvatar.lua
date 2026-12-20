-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.saveAvatar
-- Decompile time: 2.17 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Stores.AvatarStateTypes)

local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local u20 = table.freeze({
    BodyColors = true,
    AvatarType = true,
    Scales = true,
    Assets = true,
    Emotes = true,
})

return function(a1) -- Line: 25; upvalues: AvatarEditorService (val), u20 (val), FFlagAvatarWorkshopTelemetry (val)
    local success, err, v1 = pcall(function()
        -- Line: 27
        -- upvalues: AvatarEditorService (upval), a1 (val), u20 (upval)
        local function startSave() -- Line: 28; upvalues: AvatarEditorService (upval), a1 (upval), u20 (upval)
            return AvatarEditorService:NoPromptSaveAvatar(a1.humanoidDescription, a1.rigType, u20, a1.gearId)
        end

        while true do
            if AvatarEditorService:NoPromptSaveAvatar(a1.humanoidDescription, a1.rigType, u20, a1.gearId) then
                break
            end

            AvatarEditorService.PromptSaveAvatarCompleted:Wait()
        end

        return AvatarEditorService.PromptSaveAvatarCompleted:Wait()
    end)

    if not success then
        warn("AvatarWorkshop: couldn't save the avatar:", err)

        if FFlagAvatarWorkshopTelemetry then
            return false, nil, "Error"
        end

        return false, nil
    end

    if err == Enum.AvatarPromptResult.Success then
        return true, v1
    end

    warn("AvatarWorkshop: the avatar wasn't saved:", err)

    if not FFlagAvatarWorkshopTelemetry then
        return false, v1
    end

    local v2 = false
    local v3 = v1

    if err then
        return v2, v3, err.Name
    end

    return v2, v3, "Error"
end
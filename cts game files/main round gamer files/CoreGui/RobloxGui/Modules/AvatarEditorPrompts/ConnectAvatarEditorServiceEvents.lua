-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.ConnectAvatarEditorServiceEvents
-- Decompile time: 4.51 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local PromptType = require(Parent.PromptType)
local OpenSetFavoritePrompt = require(Parent.Thunks.OpenSetFavoritePrompt)
local OpenSaveAvatarPrompt = require(Parent.Thunks.OpenSaveAvatarPrompt)
local OpenDeleteOutfitPrompt = require(Parent.Thunks.OpenDeleteOutfitPrompt)
local OpenRenameOutfitPrompt = require(Parent.Thunks.OpenRenameOutfitPrompt)
local OpenUpdateOutfitPrompt = require(Parent.Thunks.OpenUpdateOutfitPrompt)
local AvatarExperienceCommon = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local showSaveAvatarTimeoutFeatureRestriction = require(Parent.showSaveAvatarTimeoutFeatureRestriction)
local FFlagAXUseUFRForTimeoutPromptInExperience = (require(CorePackages.Workspace.Packages.AvatarExperienceFlags)).FFlagAXUseUFRForTimeoutPromptInExperience

return function(a1)
    -- Line: 21
    -- upvalues: AvatarEditorService (val), AvatarExperienceCommon (val)
    -- upvalues: FFlagAXUseUFRForTimeoutPromptInExperience (val), showSaveAvatarTimeoutFeatureRestriction (val)
    -- upvalues: OpenPrompt (val), PromptType (val), OpenSaveAvatarPrompt (val), OpenSetFavoritePrompt (val)
    -- upvalues: OpenDeleteOutfitPrompt (val), OpenRenameOutfitPrompt (val), OpenUpdateOutfitPrompt (val)
    local v1 = {}
    table.insert(
        v1,
        (AvatarEditorService.OpenPromptSaveAvatar:Connect(function(a1_2, a2)
            -- Line: 26
            -- upvalues: AvatarExperienceCommon (upval), FFlagAXUseUFRForTimeoutPromptInExperience (upval)
            -- upvalues: showSaveAvatarTimeoutFeatureRestriction (upval), a1 (val), OpenPrompt (upval)
            -- upvalues: PromptType (upval), OpenSaveAvatarPrompt (upval)
            ((AvatarExperienceCommon.Stores.getTimeoutStatusStore()).fetchStatusAsync()):andThen(function(a1_3)
                -- Line: 28
                -- upvalues: FFlagAXUseUFRForTimeoutPromptInExperience (upval)
                -- upvalues: showSaveAvatarTimeoutFeatureRestriction (upval), a1 (upval), OpenPrompt (upval)
                -- upvalues: PromptType (upval), OpenSaveAvatarPrompt (upval), a1_2 (val), a2 (val)
                if not a1_3.isTimedOut then
                    a1:dispatch((OpenSaveAvatarPrompt(a1_2, a2)))
                    return
                end

                if FFlagAXUseUFRForTimeoutPromptInExperience then
                    showSaveAvatarTimeoutFeatureRestriction()
                    return
                end

                a1:dispatch(
                    (OpenPrompt(
                        PromptType.SaveAvatarTimeout,
                        {}
                    ))
                )
            end)
        end))
    )

    table.insert(
        v1,
        (AvatarEditorService.OpenAllowInventoryReadAccess:Connect(function()
            -- Line: 44
            -- upvalues: a1 (val), OpenPrompt (upval), PromptType (upval)
            a1:dispatch(
                (OpenPrompt(
                    PromptType.AllowInventoryReadAccess,
                    {}
                ))
            )
        end))
    )

    table.insert(
        v1,
        (AvatarEditorService.OpenPromptCreateOufit:Connect(function(a1_2, a2)
            -- Line: 51
            -- upvalues: a1 (val), OpenPrompt (upval), PromptType (upval)
            a1:dispatch(
                (OpenPrompt(
                    PromptType.CreateOutfit,
                    {humanoidDescription = a1_2, rigType = a2}
                ))
            )
        end))
    )

    table.insert(
        v1,
        (AvatarEditorService.OpenPromptSetFavorite:Connect(function(a1_2, a2, a3)
            -- Line: 61
            -- upvalues: a1 (val), OpenSetFavoritePrompt (upval)
            a1:dispatch((OpenSetFavoritePrompt(a1_2, a2, a3)))
        end))
    )

    table.insert(
        v1,
        (AvatarEditorService.OpenPromptDeleteOutfit:Connect(function(a1_2)
            -- Line: 68
            -- upvalues: a1 (val), OpenDeleteOutfitPrompt (upval)
            a1:dispatch((OpenDeleteOutfitPrompt(a1_2)))
        end))
    )

    table.insert(
        v1,
        (AvatarEditorService.OpenPromptRenameOutfit:Connect(function(a1_2)
            -- Line: 75
            -- upvalues: a1 (val), OpenRenameOutfitPrompt (upval)
            a1:dispatch((OpenRenameOutfitPrompt(a1_2)))
        end))
    )

    table.insert(
        v1,
        (AvatarEditorService.OpenPromptUpdateOutfit:Connect(function(a1_2, a2, a3)
            -- Line: 82
            -- upvalues: a1 (val), OpenUpdateOutfitPrompt (upval)
            a1:dispatch((OpenUpdateOutfitPrompt(a1_2, a2, a3)))
        end))
    )

    return v1
end
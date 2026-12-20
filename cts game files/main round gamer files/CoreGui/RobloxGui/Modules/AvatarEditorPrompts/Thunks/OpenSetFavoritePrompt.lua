-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.OpenSetFavoritePrompt
-- Decompile time: 2.04 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local CorePackages = game:GetService("CorePackages")
local MarketplaceService = game:GetService("MarketplaceService")
local Promise = require(CorePackages.Packages.Promise)
local Parent = script.Parent.Parent
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local PromptType = require(Parent.PromptType)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: Promise (val), MarketplaceService (val), OpenPrompt (val), PromptType (val), AvatarEditorService (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: Promise (upval), a2 (val), MarketplaceService (upval), a1 (val), OpenPrompt (upval)
        -- upvalues: PromptType (upval), a3 (val), AvatarEditorService (upval)
        return Promise.new(function(a1_3, a2_2)
            -- Line: 14
            -- upvalues: a2 (upval), MarketplaceService (upval), a1 (upval), a1_2 (val), OpenPrompt (upval)
            -- upvalues: PromptType (upval), a3 (upval), AvatarEditorService (upval)
            local Asset = if a2 ~= Enum.AvatarItemType.Asset then
                Enum.InfoType.Bundle
            else
                Enum.InfoType.Asset
            local success, err = pcall(function()
                -- Line: 22
                -- upvalues: MarketplaceService (upval), a1 (upval), Asset (ref)
                return MarketplaceService:GetProductInfoAsync(a1, Asset)
            end)

            if not success then
                AvatarEditorService:SignalSetFavoriteFailed()
                a2_2()
            else
                a1_2:dispatch(
                    (OpenPrompt(
                        PromptType.SetFavorite,
                        {
                            itemId = a1,
                            itemName = err.Name,
                            itemType = a2,
                            shouldFavorite = a3,
                        }
                    ))
                )

                a1_3()
            end
        end)
    end
end
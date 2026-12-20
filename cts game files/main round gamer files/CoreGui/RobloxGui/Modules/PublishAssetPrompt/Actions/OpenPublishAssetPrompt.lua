-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Actions.OpenPublishAssetPrompt
-- Decompile time: 0.76 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5) -- Line: 25; types: a1: string, a4: string
        return {
            promptInfo = {
                promptType = a1,
                assetInstance = a2,
                assetType = a3,
                guid = a4,
                scopes = a5,
            },
        }
    end
)
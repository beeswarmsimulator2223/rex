-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Actions.OpenPublishAvatarAssetPrompt
-- Decompile time: 0.42 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 24; types: a1: string, a3: string
        return {promptInfo = {promptType = a1, accessoryType = a2, guid = a3, scopes = a4}}
    end
)
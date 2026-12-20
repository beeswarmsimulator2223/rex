-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Actions.OpenPublishMakeupLookPrompt
-- Decompile time: 0.58 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 22; types: a1: string, a2: string
        return {promptInfo = {promptType = a1, guid = a2, scopes = a3, makeupEntries = a4}}
    end
)
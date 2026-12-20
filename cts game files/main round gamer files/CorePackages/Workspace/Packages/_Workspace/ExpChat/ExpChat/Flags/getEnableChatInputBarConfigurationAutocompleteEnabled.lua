-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled
-- Decompile time: 0.42 ms

return function() -- Line: 1
    return game:GetEngineFeature("EnableChatInputBarConfigurationAutocompleteEnabled")
        and not game:GetService("UserInputService").TouchEnabled
end
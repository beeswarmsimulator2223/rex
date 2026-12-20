-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.expressionCatalogStore
-- Decompile time: 0.78 ms

local TextChatService = game:GetService("TextChatService")
return require((script:FindFirstAncestor("ChatUIPrimitives")).createExpressionCatalogStore)(function()
    -- Line: 18
    -- upvalues: TextChatService (val)
    local success, err = pcall(function() -- Line: 19; upvalues: TextChatService (upval)
        return TextChatService:GetPresetsAsync()
    end)

    if not success then
        return nil
    end

    return err
end)
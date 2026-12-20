-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.expressionKey
-- Decompile time: 0.45 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
require(ChatUIPrimitives.UniversalMessage.Types)

return {
    expressionKey = function(a1) -- Line: 11
        if a1.kind == "preset" then
            return "preset:" .. a1.presetId
        end

        if a1.kind == "emoji" then
            return "emoji:" .. a1.emojiId
        end

        if a1.kind == "asset" then
            return "asset:" .. a1.assetId
        end

        return "plain-text"
    end,
}
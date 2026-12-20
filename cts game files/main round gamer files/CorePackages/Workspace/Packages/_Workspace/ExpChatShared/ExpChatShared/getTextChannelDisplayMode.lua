-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.getTextChannelDisplayMode
-- Decompile time: 0.79 ms

local EngineFeatureEnableTextChannelDisplayMode = require(script.Parent.Flags.EngineFeatureEnableTextChannelDisplayMode)
local TextChatService = game:GetService("TextChatService")

return function() -- Line: 10; upvalues: EngineFeatureEnableTextChannelDisplayMode (val), TextChatService (val)
    if not EngineFeatureEnableTextChannelDisplayMode then
        return nil
    end

    local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

    if ChatWindowConfiguration == nil then
        return nil
    end

    return ChatWindowConfiguration.TextChannelDisplayMode
end
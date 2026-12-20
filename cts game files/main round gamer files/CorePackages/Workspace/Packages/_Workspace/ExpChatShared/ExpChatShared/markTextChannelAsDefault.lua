-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.markTextChannelAsDefault
-- Decompile time: 0.57 ms

local EngineFeatureEnableTextChannelDisplayMode = require(script.Parent.Flags.EngineFeatureEnableTextChannelDisplayMode)
return function(a1) -- Line: 12; upvalues: EngineFeatureEnableTextChannelDisplayMode (val); types: a1: userdata
    if not EngineFeatureEnableTextChannelDisplayMode then
        return
    end

    a1.IsDefaultTextChannel = true
end
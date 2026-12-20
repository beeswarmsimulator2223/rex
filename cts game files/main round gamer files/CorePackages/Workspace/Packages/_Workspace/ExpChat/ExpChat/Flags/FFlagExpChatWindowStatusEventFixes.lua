-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatWindowStatusEventFixes
-- Decompile time: 0.38 ms

local getFFlagExpChatTriggerWindowStatusEvent = require(script.Parent.getFFlagExpChatTriggerWindowStatusEvent)
return game:DefineFastFlag("ExpChatWindowStatusEventFixes", false)
    and getFFlagExpChatTriggerWindowStatusEvent()
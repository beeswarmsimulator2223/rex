-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getPasteOutcome
-- Decompile time: 1.14 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatPasteAttachmentMinCharacters = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)
local FIntBuildChatPasteAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local getUtf16Length = require(BuildExperience.utils.getUtf16Length)

return function(a1)
    -- Line: 13
    -- upvalues: FIntBuildChatPasteAttachmentMinCharacters (val), getUtf16Length (val)
    -- upvalues: FIntBuildChatPasteAttachmentMaxUtf16CodeUnits (val)
    -- types: a1: string
    if (assert(utf8.len(a1), "Pasted text must be valid UTF-8"))
        < FIntBuildChatPasteAttachmentMinCharacters then
        return "UnderThreshold"
    end

    if FIntBuildChatPasteAttachmentMaxUtf16CodeUnits < (getUtf16Length(a1)) then
        return "OverThreshold"
    end

    return "WithinThreshold"
end
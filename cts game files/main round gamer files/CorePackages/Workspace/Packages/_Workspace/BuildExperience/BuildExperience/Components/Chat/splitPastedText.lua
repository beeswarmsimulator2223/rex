-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.splitPastedText
-- Decompile time: 6.51 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatPasteAttachmentMinCharacters = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)
local FIntBuildChatPasteAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local FFlagBuildChatPasteDetectedTelemetry = require(BuildExperience.Flags.FFlagBuildChatPasteDetectedTelemetry)
local FIntBuildChatPasteDetectedMinCharacters = require(BuildExperience.Flags.FIntBuildChatPasteDetectedMinCharacters)
local getPlatform = require(BuildExperience.utils.getPlatform)
local getUtf16Length = require(BuildExperience.utils.getUtf16Length)
local u34 = game:DefineFastFlag("BuildChatPasteCursorUtf16Android", false)
local u40 = game:DefineFastFlag("BuildChatPasteCursorUtf16IOS", false)
local u45 = if not FFlagBuildChatPasteDetectedTelemetry then
    nil
else
    math.min(FIntBuildChatPasteDetectedMinCharacters, FIntBuildChatPasteAttachmentMinCharacters)

local function getByteOffsetFromUtf16(a1, a2) -- Line: 26; types: a1: string, a2: number
    local v1 = 1
    local v2, v3 = a2, a1

    for i, j in utf8.codes(a1) do
        if v1 == v2 then
            return i
        end

        v1 = v1 + (if not (j > 65535) then 1 else 2)
    end

    if v1 == v2 then
        return #v3 + 1
    end

    return nil
end

local function countsCursorInUtf16() -- Line: 40; upvalues: getPlatform (val), u34 (val), u40 (val)
    local v1
    local v2 = getPlatform()

    if v2 ~= Enum.Platform.Android then
        v1 = false

        if v2 == Enum.Platform.IOS then
            v1 = u40
        end
    else
        v1 = u34

        if not v1 then
            v1 = false

            if v2 == Enum.Platform.IOS then
                v1 = u40
            end
        end
    end

    return v1
end

local function getPasteAt(a1, a2, a3)
    -- Line: 48
    -- upvalues: FFlagBuildChatPasteDetectedTelemetry (val), u45 (val), FIntBuildChatPasteAttachmentMinCharacters (val)
    -- upvalues: getUtf16Length (val), FIntBuildChatPasteAttachmentMaxUtf16CodeUnits (val)
    -- types: a1: string, a2: string, a3: number
    local v1 = #a2 - #a1

    if not (a3 < 1) then
        local v2 = string.sub(a2, 1, a3 - 1)

        if v2 .. string.sub(a2, a3 + v1) == a1 then
            local v3 = string.sub(a2, a3, a3 + v1 - 1)
            v2 = utf8.len(v3)

            if v2 ~= nil then
                local v4

                if not FFlagBuildChatPasteDetectedTelemetry then
                    v4 = false

                    if FIntBuildChatPasteAttachmentMinCharacters <= v2 then
                        v4 = (getUtf16Length(v3)) <= FIntBuildChatPasteAttachmentMaxUtf16CodeUnits
                    end
                else
                    v4 = u45 <= v2
                end

                if v4 then
                    return {pastedText = v3, cursorPosition = a3}
                end
            end

            return nil
        end
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 72
    -- upvalues: FFlagBuildChatPasteDetectedTelemetry (val), u45 (val), FIntBuildChatPasteAttachmentMinCharacters (val)
    -- upvalues: getPlatform (val), u34 (val), u40 (val), getByteOffsetFromUtf16 (val), getPasteAt (val)
    -- types: a1: string, a2: string, a3: number
    local v1 = #a2 - #a1
    local v2 = if not FFlagBuildChatPasteDetectedTelemetry then
        v1 < FIntBuildChatPasteAttachmentMinCharacters
    else
        v1 < u45

    if not v2 and not (a3 < 1) then
        local v3
        local v4 = getPlatform()

        if v4 ~= Enum.Platform.Android then
            v3 = false

            if v4 == Enum.Platform.IOS then
                v3 = u40
            end
        else
            v3 = u34

            if not v3 then
                v3 = false

                if v4 == Enum.Platform.IOS then
                    v3 = u40
                end
            end
        end

        if (if not v3 then a3 else getByteOffsetFromUtf16(a2, a3)) == nil then
            return nil
        end

        v3 = getPasteAt(a1, a2, v2 - v1)
        v4 = getPasteAt(a1, a2, v2)

        if v3 ~= nil and v4 ~= nil then
            return nil
        end

        return v3 or v4
    end

    return nil
end
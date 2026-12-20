-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.computeVoiceButtonState
-- Decompile time: 2.83 ms

local function trimWhitespace(a1) -- Line: 13; types: a1: string
    return (a1:gsub("^%s*(.-)%s*$", "%1"))
end

return function(a1) -- Line: 52; types: a1: table
    local v1 = a1.ttsState == "loading"
    local v2 = a1.ttsState == "error"
    local v3 = a1.text:gsub("^%s*(.-)%s*$", "%1")
    local v4 = utf8.len(v3) or 0
    local v5 = v3 ~= a1.lastGeneratedText
    local v6 = v2

    if v6 then
        v6 = false

        if a1.errorReason == "moderated" then
            v6 = not v5
        end
    end

    local v7 = v2

    if v7 then
        v7 = false

        if a1.errorReason == "tooManyDigits" then
            v7 = not v5
        end
    end

    local v8 = utf8.len(a1.text) or 0
    local v9 = a1.maxChars < v8
    local hasGenerated = a1.hasGenerated or a1.lastSavedText ~= ""
    local v10 = false

    if v4 == 0 then
        v10 = hasGenerated and v5
    end

    local v11 = v3:match("%w") ~= nil
    local v12 = false

    if v4 > 0 then
        v12 = not v9 and v11
    end

    local v13 = v2 and not v6 and not v7
    local hasGenerated_2 = a1.hasGenerated or a1.hasCleared
    local v14 = a1.lastGeneratedText ~= a1.lastSavedText
    local hasGenerated_3 = a1.hasGenerated
        and (a1.startTime or 0) ~= (a1.lastSavedStartTime or 0)
    local hasGenerated_4 = a1.hasGenerated and (a1.voiceId or 0) ~= (a1.lastSavedVoiceId or 0)

    return {
        isGenerating = v1,
        isError = v2,
        charCount = v8,
        isOverLimit = v9,
        canGenerate = if v10 then
            if v5 then not v1 else v13 and not v1
        else
            v12 and (if v5 then not v1 else v13 and not v1),
        isModerated = v6,
        isTooManyDigits = v7,
        showSave = hasGenerated_2
            and (if v14 then
                not v5 and not v1 and not v2
            else
                if hasGenerated_3 then
                    not v5 and not v1 and not v2
                else
                    hasGenerated_4 and not v5 and not v1 and not v2),
    }
end
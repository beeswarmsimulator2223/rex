-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.usePromptQueueComposerBridge
-- Decompile time: 7.13 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local chatTypes = require(BuildExperience.Chat.chatTypes)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)

require(script.Parent.PromptQueueSenderTypes)
require(script.Parent.PromptQueueTypes)

local function trimMessage(a1) -- Line: 67; types: a1: string
    return (string.gsub(a1, "^%s*(.-)%s*$", "%1"))
end

return function(a1)
    -- Line: 71
    -- upvalues: React (val), FFlagBuildChatAttachTextFiles (val), chatTypes (val)
    -- upvalues: FFlagBuildChatPasteAsAttachment (val), pastedTextAttachment (val)
    -- types: a1: table
    local setComposerText = a1.setComposerText
    local v1 = if a1.hasComposerText == nil then
        string.gsub(a1.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= ""
    else
        a1.hasComposerText

    if not v1 then
        v1 = true

        if not (#a1.composerImages > 0) then
            v1 = #a1.composerResourceAttachments > 0
        end
    end

    local u32 = React.useRef(a1.composerImages)
    u32.current = a1.composerImages
    local useCallback = React.useCallback
    local v2 = {
        a1.composerText,
        a1.composerImages,
        a1.setComposerImages,
        a1.addComposerResourceAttachment,
        a1.findComposerResourceAttachmentIndexByUri,
        setComposerText,
    }
    local v3 = useCallback(
        function(a1_2) -- Line: 85; upvalues: a1 (val), setComposerText (val), u32 (val); types: a1_2: table
            local v1 = {}
            local v2 = {}
            local v3 = {}
            local v4 = a1_2
            local v5 = nil
            local v6 = nil

            for i, j in v4, v5, v6 do
                if string.match(j.text, "^%s*$") == nil then
                    table.insert(v1, j.text)
                end

                if j.images ~= nil then
                    for k, n in j.images do
                        table.insert(
                            v2,
                            {uploadStatus = "uploaded", capture = n.capture, uri = n.uri}
                        )
                    end
                end

                if j.resourceAttachments ~= nil then
                    for m, i5 in j.resourceAttachments do
                        table.insert(v3, i5)
                    end
                end
            end

            if #v1 > 0 then
                v4 = a1.composerText:getValue()
                v5 = table.concat(v1, "\n")

                setComposerText(if string.gsub(v4, "^%s*(.-)%s*$", "%1") ~= "" then ("%*\n\n%*"):format(v5, v4) else v5)
            end

            if #v2 > 0 and a1.setComposerImages ~= nil then
                v4 = {}
                table.move(v2, 1, #v2, 1, v4)

                for i6, i7 in u32.current do
                    table.insert(v4, i7)
                end

                u32.current = v4
                a1.setComposerImages(v4)
            end

            local addComposerResourceAttachment = a1.addComposerResourceAttachment

            if addComposerResourceAttachment ~= nil then
                local findComposerResourceAttachmentIndexByUri, uri
                v6 = nil
                local v7 = nil

                for i8, i9 in v3, v6, v7 do
                    uri = if i9.type ~= "resource_link" then
                        if i9.resource == nil then nil else i9.resource.uri
                    else
                        i9.uri
                    findComposerResourceAttachmentIndexByUri = a1.findComposerResourceAttachmentIndexByUri

                    if uri == nil
                        or findComposerResourceAttachmentIndexByUri == nil
                        or findComposerResourceAttachmentIndexByUri(uri) == nil then
                        addComposerResourceAttachment(i9)
                    end
                end
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.composerImages, a1.composerResourceAttachments}
    local v5 = useCallback_2(
        function(a1_2)
            -- Line: 142
            -- upvalues: a1 (val), FFlagBuildChatAttachTextFiles (upval), chatTypes (upval)
            -- upvalues: FFlagBuildChatPasteAsAttachment (upval), pastedTextAttachment (upval)
            -- types: a1_2: string
            local v1 = {}

            for i, j in a1.composerImages do
                if j.uri ~= nil
                    and j.uploadStatus ~= "uploading"
                    and j.uploadStatus ~= "failed" then
                    table.insert(
                        v1,
                        {
                            uri = j.uri,
                            capture = j.capture,
                            previewContent = j.previewContent,
                            aspectRatio = j.aspectRatio,
                        }
                    )
                    continue
                end

                return nil
            end

            local v2 = table.clone(a1.composerResourceAttachments)

            if FFlagBuildChatAttachTextFiles
                and chatTypes.hasPendingResourceAttachment(a1.composerResourceAttachments) then
                return nil
            end

            local v3 = if not FFlagBuildChatAttachTextFiles then
                FFlagBuildChatPasteAsAttachment
                    and pastedTextAttachment.hasPastedText(a1.composerResourceAttachments)
            else
                chatTypes.hasEmbeddedResourceAttachment(a1.composerResourceAttachments)

            if a1_2 == "" and #v1 == 0 and not v3 then
                return nil
            end

            return {text = a1_2, images = v1, resourceAttachments = v2}
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v6 = {a1.setComposerText, a1.setComposerImages, a1.clearComposerResourceAttachments}
    v2 = useCallback_3(
        function() -- Line: 178; upvalues: a1 (val)
            a1.setComposerText("")

            if a1.setComposerImages ~= nil then
                a1.setComposerImages({})
            end

            if a1.clearComposerResourceAttachments ~= nil then
                a1.clearComposerResourceAttachments()
            end
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {a1.textBoxRef}

    return {
        isComposerFilled = v1,
        readPrompt = v5,
        clearComposer = v2,
        putBackInComposer = v3,
        focusComposer = useCallback_4(
            function() -- Line: 194; upvalues: a1 (val)
                local current = a1.textBoxRef.current

                if current ~= nil then
                    task.defer(function() -- Line: 197; upvalues: current (val)
                        current.focus()
                    end)
                end
            end,
            v7
        ),
    }
end
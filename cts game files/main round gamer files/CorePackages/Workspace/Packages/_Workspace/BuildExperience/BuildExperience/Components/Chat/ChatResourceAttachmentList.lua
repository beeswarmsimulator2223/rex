-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatResourceAttachmentList
-- Decompile time: 26.75 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(BuildExperience.Chat.chatTypes)

local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceInertResourceAttachmentChip = require(BuildExperience.Flags.FFlagBuildExperienceInertResourceAttachmentChip)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentsInComposer = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatCompactMessageAttachments = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildChatResourceAttachmentTiles = require(BuildExperience.Flags.FFlagBuildChatResourceAttachmentTiles)
local FFlagBuildLibraryAttachPhotosAndFiles = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local getResourceAttachmentStatus = require(BuildExperience.Chat.getResourceAttachmentStatus)
local PastedTextTile = require(script.Parent.ChatAttachmentTile.PastedTextTile)
local ResourceTile = require(script.Parent.ChatAttachmentTile.ResourceTile)
local TextFileTile = require(script.Parent.ChatAttachmentTile.TextFileTile)
local ChatTextAttachmentPreviewSheet = require(script.Parent.ChatTextAttachmentPreviewSheet)
local releaseFocusedTextBox = require(BuildExperience.utils.releaseFocusedTextBox)
local useAttachmentPreview = require(script.Parent.useAttachmentPreview)

require(BuildExperience.Telemetry.attachmentTelemetry)

local Chip = Foundation.Chip
local View = Foundation.View
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant

return React.memo(function(a1)
    -- Line: 54
    -- upvalues: FFlagBuildChatAttachmentsInComposer (val), FFlagBuildChatCompactMessageAttachments (val)
    -- upvalues: useAttachmentPreview (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: FFlagBuildChatPasteAsAttachment (val), React (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildChatAttachTextFiles (val), FFlagBuildExperienceInertResourceAttachmentChip (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), FFlagBuildLibraryAttachPhotosAndFiles (val)
    -- upvalues: pastedTextAttachment (val), pickedTextFileAttachment (val), PastedTextTile (val)
    -- upvalues: releaseFocusedTextBox (val), TextFileTile (val), getResourceAttachmentStatus (val)
    -- upvalues: FFlagBuildChatResourceAttachmentTiles (val), ResourceTile (val), Chip (val), ChipSize (val)
    -- upvalues: Foundation (val), ChipVariant (val), ChatTextAttachmentPreviewSheet (val), View (val)
    -- types: a1: table
    local createElement_7, name, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = a1.testId or "ChatResourceAttachmentList"
    local v11 = FFlagBuildChatAttachmentsInComposer and a1.isSingleRow == true
    local v12 = if not FFlagBuildChatCompactMessageAttachments then
        nil
    else
        useAttachmentPreview(v10, if not FFlagBuildChatAttachmentTelemetry then nil else a1.previewFrom)
    local v13 = nil
    local u720 = nil

    if not FFlagBuildChatCompactMessageAttachments and FFlagBuildChatPasteAsAttachment then
        v7, v8 = React.useState(nil)
        v13 = v7
        u720 = v8
    end

    v7 = if FFlagBuildChatCompactMessageAttachments or not FFlagBuildChatPasteAsAttachment then
        nil
    else
        useLocalization({pastedTextTitle = LocalizationStrings.CHAT_PASTED_TEXT_TITLE})
    v8 = nil
    local u796 = nil

    if not FFlagBuildChatCompactMessageAttachments and FFlagBuildChatAttachTextFiles then
        local v14
        v1, v14 = React.useState(nil)
        v8 = v1
        u796 = v14
    end

    if FFlagBuildExperienceInertResourceAttachmentChip then
        v1 = a1.onActivateAttachment == nil
    else
        v1 = FFlagBuildExperienceLibrary

        if v1 then
            v1 = false

            if a1.onRemove == nil then
                v1 = a1.onActivateAttachment == nil
            end
        end
    end

    local v15 = nil
    local v16 = nil
    local v17 = a1

    for i, j in a1.attachments, v15, v16 do
        if not FFlagBuildLibraryAttachPhotosAndFiles
            or v17.isRemovable == nil
            or v17.isRemovable(j) then
            onRemove = v17.onRemove
        else
            local onRemove = nil
        end

        local onActivateAttachment = v17.onActivateAttachment

        if not FFlagBuildLibraryAttachPhotosAndFiles then
            v2 = nil
        elseif FFlagBuildExperienceInertResourceAttachmentChip then
            v2 = onActivateAttachment == nil
        else
            v2 = FFlagBuildExperienceLibrary

            if v2 then
                v2 = false

                if onRemove == nil then
                    v2 = onActivateAttachment == nil
                end
            end
        end

        if not FFlagBuildChatPasteAsAttachment then
            u209 = nil
        else
            local u209 = pastedTextAttachment.getPastedText(j)
        end

        v3 = if not FFlagBuildChatAttachTextFiles then nil else pickedTextFileAttachment.getFileName(j)
        v4 = ("Attachment-%*"):format(i)

        if not FFlagBuildChatPasteAsAttachment then
            if not FFlagBuildChatAttachTextFiles then
                if not FFlagBuildChatResourceAttachmentTiles then
                    createElement_7 = React.createElement
                    v6 = {LayoutOrder = i}
                    v6.onActivated = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                        function() -- Line: 156; upvalues: onActivateAttachment (val), i (val), onRemove (val)
                            if onActivateAttachment ~= nil then
                                onActivateAttachment(i)
                                return
                            end

                            if onRemove ~= nil then
                                onRemove(i)
                            end
                        end
                    else
                        nil
                    v6.Selectable = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                        nil
                    else
                        false
                    v6.size = ChipSize.Small
                    name = if j.type ~= "resource_link" then j.resource.uri else j.name
                    v6.text = name
                    v6.trailing = if onRemove == nil then
                        nil
                    else
                        if if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2 then
                            {
                                iconName = Foundation.Enums.IconName.X,
                                onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                    onRemove(i)
                                end,
                            }
                        else
                            if onActivateAttachment == nil then
                                Foundation.Enums.IconName.X
                            else
                                {
                                    iconName = Foundation.Enums.IconName.X,
                                    onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                        onRemove(i)
                                    end,
                                }
                    v6.variant = ChipVariant.Standard
                    v6.testId = ("%*.Attachment.%*"):format(v10, i)
                    v5 = createElement_7(Chip, v6)
                else
                    v5 = React.createElement(
                        ResourceTile,
                        {
                            LayoutOrder = i,
                            attachment = j,
                            onActivated = if onActivateAttachment == nil then
                                nil
                            else
                                function() -- Line: 141; upvalues: onActivateAttachment (val), i (val)
                                    onActivateAttachment(i)
                                end,
                            onRemove = if onRemove == nil then
                                nil
                            else
                                function() -- Line: 146; upvalues: onRemove (val), i (val)
                                    onRemove(i)
                                end,
                            testId = ("%*.Attachment.%*"):format(v10, i),
                        }
                    )
                end
            elseif v3 ~= nil then
                v5 = React.createElement(
                    TextFileTile,
                    {
                        LayoutOrder = i,
                        fileName = v3,
                        status = if not FFlagBuildChatAttachmentTelemetry then
                            if j.type ~= "resource" then nil else j.loadStatus
                        else
                            getResourceAttachmentStatus(j),
                        onActivated = if not FFlagBuildChatCompactMessageAttachments then
                            function() -- Line: 127; upvalues: u796 (ref), j (val)
                                u796(j)
                            end
                        else
                            v12.getOpenPreview(j),
                        onRemove = if onRemove == nil then
                            nil
                        else
                            function() -- Line: 131; upvalues: onRemove (val), i (val)
                                onRemove(i)
                            end,
                        testId = ("%*.Attachment.%*"):format(v10, i),
                    }
                )
            elseif not FFlagBuildChatResourceAttachmentTiles then
                createElement_7 = React.createElement
                v6 = {LayoutOrder = i}
                v6.onActivated = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                    function() -- Line: 156; upvalues: onActivateAttachment (val), i (val), onRemove (val)
                        if onActivateAttachment ~= nil then
                            onActivateAttachment(i)
                            return
                        end

                        if onRemove ~= nil then
                            onRemove(i)
                        end
                    end
                else
                    nil
                v6.Selectable = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                    nil
                else
                    false
                v6.size = ChipSize.Small
                name = if j.type ~= "resource_link" then j.resource.uri else j.name
                v6.text = name
                v6.trailing = if onRemove == nil then
                    nil
                else
                    if if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2 then
                        {
                            iconName = Foundation.Enums.IconName.X,
                            onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                onRemove(i)
                            end,
                        }
                    else
                        if onActivateAttachment == nil then
                            Foundation.Enums.IconName.X
                        else
                            {
                                iconName = Foundation.Enums.IconName.X,
                                onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                    onRemove(i)
                                end,
                            }
                v6.variant = ChipVariant.Standard
                v6.testId = ("%*.Attachment.%*"):format(v10, i)
                v5 = createElement_7(Chip, v6)
            else
                v5 = React.createElement(
                    ResourceTile,
                    {
                        LayoutOrder = i,
                        attachment = j,
                        onActivated = if onActivateAttachment == nil then
                            nil
                        else
                            function() -- Line: 141; upvalues: onActivateAttachment (val), i (val)
                                onActivateAttachment(i)
                            end,
                        onRemove = if onRemove == nil then
                            nil
                        else
                            function() -- Line: 146; upvalues: onRemove (val), i (val)
                                onRemove(i)
                            end,
                        testId = ("%*.Attachment.%*"):format(v10, i),
                    }
                )
            end
        elseif u209 ~= nil then
            v5 = React.createElement(
                PastedTextTile,
                {
                    LayoutOrder = i,
                    text = u209,
                    onActivated = if not FFlagBuildChatCompactMessageAttachments then
                        function() -- Line: 106; upvalues: releaseFocusedTextBox (upval), u720 (ref), u209 (val)
                            releaseFocusedTextBox()
                            u720(u209)
                        end
                    else
                        v12.getOpenPreview(j),
                    onRemove = if onRemove == nil then
                        nil
                    else
                        function() -- Line: 112; upvalues: onRemove (val), i (val)
                            onRemove(i)
                        end,
                    testId = ("%*.Attachment.%*"):format(v10, i),
                }
            )
        elseif not FFlagBuildChatAttachTextFiles then
            if not FFlagBuildChatResourceAttachmentTiles then
                createElement_7 = React.createElement
                v6 = {LayoutOrder = i}
                v6.onActivated = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                    function() -- Line: 156; upvalues: onActivateAttachment (val), i (val), onRemove (val)
                        if onActivateAttachment ~= nil then
                            onActivateAttachment(i)
                            return
                        end

                        if onRemove ~= nil then
                            onRemove(i)
                        end
                    end
                else
                    nil
                v6.Selectable = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                    nil
                else
                    false
                v6.size = ChipSize.Small
                name = if j.type ~= "resource_link" then j.resource.uri else j.name
                v6.text = name
                v6.trailing = if onRemove == nil then
                    nil
                else
                    if if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2 then
                        {
                            iconName = Foundation.Enums.IconName.X,
                            onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                onRemove(i)
                            end,
                        }
                    else
                        if onActivateAttachment == nil then
                            Foundation.Enums.IconName.X
                        else
                            {
                                iconName = Foundation.Enums.IconName.X,
                                onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                    onRemove(i)
                                end,
                            }
                v6.variant = ChipVariant.Standard
                v6.testId = ("%*.Attachment.%*"):format(v10, i)
                v5 = createElement_7(Chip, v6)
            else
                v5 = React.createElement(
                    ResourceTile,
                    {
                        LayoutOrder = i,
                        attachment = j,
                        onActivated = if onActivateAttachment == nil then
                            nil
                        else
                            function() -- Line: 141; upvalues: onActivateAttachment (val), i (val)
                                onActivateAttachment(i)
                            end,
                        onRemove = if onRemove == nil then
                            nil
                        else
                            function() -- Line: 146; upvalues: onRemove (val), i (val)
                                onRemove(i)
                            end,
                        testId = ("%*.Attachment.%*"):format(v10, i),
                    }
                )
            end
        elseif v3 ~= nil then
            v5 = React.createElement(
                TextFileTile,
                {
                    LayoutOrder = i,
                    fileName = v3,
                    status = if not FFlagBuildChatAttachmentTelemetry then
                        if j.type ~= "resource" then nil else j.loadStatus
                    else
                        getResourceAttachmentStatus(j),
                    onActivated = if not FFlagBuildChatCompactMessageAttachments then
                        function() -- Line: 127; upvalues: u796 (ref), j (val)
                            u796(j)
                        end
                    else
                        v12.getOpenPreview(j),
                    onRemove = if onRemove == nil then
                        nil
                    else
                        function() -- Line: 131; upvalues: onRemove (val), i (val)
                            onRemove(i)
                        end,
                    testId = ("%*.Attachment.%*"):format(v10, i),
                }
            )
        elseif not FFlagBuildChatResourceAttachmentTiles then
            createElement_7 = React.createElement
            v6 = {LayoutOrder = i}
            v6.onActivated = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                function() -- Line: 156; upvalues: onActivateAttachment (val), i (val), onRemove (val)
                    if onActivateAttachment ~= nil then
                        onActivateAttachment(i)
                        return
                    end

                    if onRemove ~= nil then
                        onRemove(i)
                    end
                end
            else
                nil
            v6.Selectable = if not (if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2) then
                nil
            else
                false
            v6.size = ChipSize.Small
            name = if j.type ~= "resource_link" then j.resource.uri else j.name
            v6.text = name
            v6.trailing = if onRemove == nil then
                nil
            else
                if if not FFlagBuildLibraryAttachPhotosAndFiles then v1 else v2 then
                    {
                        iconName = Foundation.Enums.IconName.X,
                        onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                            onRemove(i)
                        end,
                    }
                else
                    if onActivateAttachment == nil then
                        Foundation.Enums.IconName.X
                    else
                        {
                            iconName = Foundation.Enums.IconName.X,
                            onActivated = function() -- Line: 175; upvalues: onRemove (val), i (val)
                                onRemove(i)
                            end,
                        }
            v6.variant = ChipVariant.Standard
            v6.testId = ("%*.Attachment.%*"):format(v10, i)
            v5 = createElement_7(Chip, v6)
        else
            v5 = React.createElement(
                ResourceTile,
                {
                    LayoutOrder = i,
                    attachment = j,
                    onActivated = if onActivateAttachment == nil then
                        nil
                    else
                        function() -- Line: 141; upvalues: onActivateAttachment (val), i (val)
                            onActivateAttachment(i)
                        end,
                    onRemove = if onRemove == nil then
                        nil
                    else
                        function() -- Line: 146; upvalues: onRemove (val), i (val)
                            onRemove(i)
                        end,
                    testId = ("%*.Attachment.%*"):format(v10, i),
                }
            )
        end

        v9[v4] = v5
    end

    v9.PastedTextPreview = if FFlagBuildChatCompactMessageAttachments
        or not FFlagBuildChatPasteAsAttachment or v13 == nil then
        nil
    else
        React.createElement(
            ChatTextAttachmentPreviewSheet,
            {
                text = v13,
                title = v7.pastedTextTitle,
                onClose = function() -- Line: 191; upvalues: u720 (ref)
                    u720(nil)
                end,
                testId = ("%*.PastedTextPreview"):format(v10),
            }
        )

    if FFlagBuildChatAttachTextFiles then
        v9.PickedFilePreview = if FFlagBuildChatCompactMessageAttachments
            or v8 == nil or v8.type ~= "resource" then
            nil
        else
            React.createElement(
                ChatTextAttachmentPreviewSheet,
                {
                    text = v8.resource.text,
                    title = pickedTextFileAttachment.getFileName(v8),
                    onClose = function() -- Line: 205; upvalues: u796 (ref)
                        u796(nil)
                    end,
                    testId = ("%*.PickedFilePreview"):format(v10),
                }
            )
    end

    v9.AttachmentPreview = if not FFlagBuildChatCompactMessageAttachments then nil else v12.sheet

    return (React.createElement(
        View,
        {
            LayoutOrder = v17.LayoutOrder,
            tag = {
                ["row wrap gap-small size-full-0 auto-y"] = not v11,
                ["row align-y-center gap-small auto-xy"] = v11,
                ["align-x-right"] = v17.alignRight == true,
            },
            testId = v10,
        },
        v9
    ))
end)
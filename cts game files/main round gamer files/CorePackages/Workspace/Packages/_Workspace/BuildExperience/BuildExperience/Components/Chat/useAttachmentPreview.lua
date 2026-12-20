-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useAttachmentPreview
-- Decompile time: 9.03 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ChatImageAttachmentPreviewSheet = require(script.Parent.ChatImageAttachmentPreviewSheet)
local ChatTextAttachmentPreviewSheet = require(script.Parent.ChatTextAttachmentPreviewSheet)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatPreviewImages = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local attachmentTelemetry = require(BuildExperience.Telemetry.attachmentTelemetry)
local getAttachmentEventParameters = require(BuildExperience.Telemetry.getAttachmentEventParameters)

require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local ChatSessionTelemetryGranularityContext = if not FFlagBuildChatAttachmentTelemetry then
    nil
else
    require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local getChatImageContent = require(BuildExperience.Chat.getChatImageContent)
local releaseFocusedTextBox = require(BuildExperience.utils.releaseFocusedTextBox)

local function createTextPreview(a1, a2, a3)
    -- Line: 40
    -- upvalues: React (val), ChatTextAttachmentPreviewSheet (val)
    -- types: a1: string, a2: string, a3: string
    return {
        sheetId = a1,
        renderSheet = function(a1, a2_2)
            -- Line: 43
            -- upvalues: React (upval), ChatTextAttachmentPreviewSheet (upval), a3 (val), a2 (val)
            -- types: a1: function, a2_2: string
            return React.createElement(
                ChatTextAttachmentPreviewSheet,
                {text = a3, title = a2, onClose = a1, testId = a2_2}
            )
        end,
    }
end

local function createImagePreview(a1, a2)
    -- Line: 54
    -- upvalues: React (val), ChatImageAttachmentPreviewSheet (val)
    -- types: a2: number?
    return {
        sheetId = "ImagePreview",
        renderSheet = function(a1_2, a2_2)
            -- Line: 57
            -- upvalues: React (upval), ChatImageAttachmentPreviewSheet (upval), a1 (val), a2 (val)
            -- types: a1_2: function, a2_2: string
            return React.createElement(
                ChatImageAttachmentPreviewSheet,
                {image = a1, aspectRatio = a2, onClose = a1_2, testId = a2_2}
            )
        end,
    }
end

local function createOpenPreview(a1, a2, a3)
    -- Line: 69
    -- upvalues: releaseFocusedTextBox (val), FFlagBuildChatAttachmentTelemetry (val)
    -- types: a1: table?, a2: function, a3: function?
    if a1 == nil then
        return nil
    end

    return function()
        -- Line: 73
        -- upvalues: releaseFocusedTextBox (upval), a2 (val), a1 (val), FFlagBuildChatAttachmentTelemetry (upval)
        -- upvalues: a3 (val)
        releaseFocusedTextBox()
        a2(a1)

        if FFlagBuildChatAttachmentTelemetry and a3 ~= nil then
            a3()
        end
    end
end

local function logsPreviewOpen(a1, a2, a3)
    -- Line: 84
    -- upvalues: attachmentTelemetry (val)
    -- types: a2: function?, a3: function
    if a1 ~= nil then
        return function() -- Line: 90; upvalues: attachmentTelemetry (upval), a2 (val), a3 (val), a1 (val)
            attachmentTelemetry.get().logPreviewOpen(
                if a2 == nil then {} else a2(),
                a3(),
                a1
            )
        end
    end

    return nil
end

return function(a1, a2)
    -- Line: 99
    -- upvalues: React (val), useLocalization (val), LocalizationStrings (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: ChatSessionTelemetryGranularityContext (val), pastedTextAttachment (val)
    -- upvalues: pickedTextFileAttachment (val), ChatTextAttachmentPreviewSheet (val), FFlagBuildChatPreviewImages (val)
    -- upvalues: getAttachmentEventParameters (val), attachmentTelemetry (val), releaseFocusedTextBox (val)
    -- upvalues: getChatImageContent (val), ChatImageAttachmentPreviewSheet (val)
    -- types: a1: string
    local v1
    local v2, u6 = React.useState(nil)
    local u11 = useLocalization({pastedTextTitle = LocalizationStrings.CHAT_PASTED_TEXT_TITLE})
    local u17 = if not FFlagBuildChatAttachmentTelemetry then
        nil
    else
        React.useContext(ChatSessionTelemetryGranularityContext)
    local v3 = if not FFlagBuildChatPreviewImages then
        nil
    else
        function(a1)
            -- Line: 141
            -- upvalues: getChatImageContent (upval), React (upval), ChatImageAttachmentPreviewSheet (upval), u6 (val)
            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), a2 (val), u17 (val)
            -- upvalues: getAttachmentEventParameters (upval), attachmentTelemetry (upval)
            -- upvalues: releaseFocusedTextBox (upval)
            local u16, u7
            local u3 = getChatImageContent(a1)

            if u3 == nil then
                u7 = nil
            else
                local aspectRatio = a1.aspectRatio
                u7 = {sheetId = "ImagePreview"}

                function u7.renderSheet(a1, a2)
                    -- Line: 57
                    -- upvalues: React (upval), ChatImageAttachmentPreviewSheet (upval), u3 (val), aspectRatio (val)
                    -- types: a1: function, a2: string
                    return React.createElement(
                        ChatImageAttachmentPreviewSheet,
                        {image = u3, aspectRatio = aspectRatio, onClose = a1, testId = a2}
                    )
                end
            end

            local u8 = u6

            if not FFlagBuildChatAttachmentTelemetry then
                u16 = nil
            else
                local u10 = a2
                local u11 = u17

                local function u12() -- Line: 147; upvalues: getAttachmentEventParameters (upval), a1 (val)
                    return getAttachmentEventParameters.forImage(a1)
                end

                u16 = if u10 == nil then
                    nil
                else
                    function() -- Line: 90; upvalues: attachmentTelemetry (upval), u11 (val), u12 (val), u10 (val)
                        attachmentTelemetry.get().logPreviewOpen(
                            if u11 == nil then {} else u11(),
                            u12(),
                            u10
                        )
                    end
            end

            if u7 == nil then
                return nil
            end

            return function()
                -- Line: 73
                -- upvalues: releaseFocusedTextBox (upval), u8 (val), u7 (val)
                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u16 (val)
                releaseFocusedTextBox()
                u8(u7)

                if FFlagBuildChatAttachmentTelemetry and u16 ~= nil then
                    u16()
                end
            end
        end
    local v4 = {
        getOpenPreview = function(a1)
            -- Line: 108
            -- upvalues: pastedTextAttachment (upval), pickedTextFileAttachment (upval), u11 (val), React (upval)
            -- upvalues: ChatTextAttachmentPreviewSheet (upval), FFlagBuildChatPreviewImages (upval), u6 (val)
            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), a2 (val), u17 (val)
            -- upvalues: getAttachmentEventParameters (upval), attachmentTelemetry (upval)
            -- upvalues: releaseFocusedTextBox (upval)
            local u18, u29
            local u4 = pastedTextAttachment.getPastedText(a1)
            local u8 = pickedTextFileAttachment.getFileName(a1)

            if u4 ~= nil then
                local pastedTextTitle = u11.pastedTextTitle
                u18 = {sheetId = "PastedTextPreview"}

                function u18.renderSheet(a1, a2)
                    -- Line: 43
                    -- upvalues: React (upval), ChatTextAttachmentPreviewSheet (upval), u4 (val), pastedTextTitle (val)
                    -- types: a1: function, a2: string
                    return React.createElement(
                        ChatTextAttachmentPreviewSheet,
                        {text = u4, title = pastedTextTitle, onClose = a1, testId = a2}
                    )
                end
            elseif u8 == nil or a1.type ~= "resource" then
                u18 = nil
            else
                local text = a1.resource.text
                u18 = {sheetId = "PickedFilePreview"}

                function u18.renderSheet(a1, a2)
                    -- Line: 43
                    -- upvalues: React (upval), ChatTextAttachmentPreviewSheet (upval), text (val), u8 (val)
                    -- types: a1: function, a2: string
                    return React.createElement(
                        ChatTextAttachmentPreviewSheet,
                        {text = text, title = u8, onClose = a1, testId = a2}
                    )
                end
            end

            if not FFlagBuildChatPreviewImages then
                if u18 ~= nil then
                    return function() -- Line: 131; upvalues: releaseFocusedTextBox (upval), u6 (upval), u18 (val)
                        releaseFocusedTextBox()
                        u6(u18)
                    end
                end

                return nil
            end

            local u20 = u6

            if not FFlagBuildChatAttachmentTelemetry then
                u29 = nil
            else
                local u22 = a2
                local u23 = u17

                local function u24() -- Line: 124; upvalues: getAttachmentEventParameters (upval), a1 (val)
                    return getAttachmentEventParameters.forResource(a1)
                end

                u29 = if u22 == nil then
                    nil
                else
                    function() -- Line: 90; upvalues: attachmentTelemetry (upval), u23 (val), u24 (val), u22 (val)
                        attachmentTelemetry.get().logPreviewOpen(
                            if u23 == nil then {} else u23(),
                            u24(),
                            u22
                        )
                    end
            end

            if u18 == nil then
                return nil
            end

            return function()
                -- Line: 73
                -- upvalues: releaseFocusedTextBox (upval), u20 (val), u18 (val)
                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u29 (val)
                releaseFocusedTextBox()
                u20(u18)

                if FFlagBuildChatAttachmentTelemetry and u29 ~= nil then
                    u29()
                end
            end
        end,
        getOpenImagePreview = v3,
    }

    if v2 == nil then
        v1 = nil
    else
        local renderSheet = v2.renderSheet
        local sheetId = v2.sheetId
        v1 = renderSheet(
            function() -- Line: 159; upvalues: u6 (val)
                u6(nil)
            end,
            (("%*.%*"):format(a1, sheetId))
        )
    end

    v4.sheet = v1

    return v4
end
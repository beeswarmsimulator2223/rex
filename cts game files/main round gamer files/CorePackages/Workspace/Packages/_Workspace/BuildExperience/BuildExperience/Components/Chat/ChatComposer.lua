-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatComposer
-- Decompile time: 43.23 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceModelPickerChipShrink = require(BuildExperience.Flags.FFlagBuildExperienceModelPickerChipShrink)
local FFlagBuildExperienceSingleLineComposer = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentMenu = require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachmentsInComposer = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildExperienceComposerDictationRecordingRow = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationRecordingRow)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildExperienceComposerFtuxDictationLayout = require(BuildExperience.Flags.FFlagBuildExperienceComposerFtuxDictationLayout)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(BuildExperience.Chat.chatTypes)

local ModelPickerContainer = if not FFlagBuildExperienceModelPicker then
    nil
else
    require(BuildExperience.Components.ModelPicker.ModelPickerContainer)
local ChatActionsRow = require(script.Parent.ChatActionsRow)
local ChatAttachmentMenuContainer = require(script.Parent.ChatAttachmentMenuContainer)
local ChatComposerDictationButton = if not FFlagBuildExperienceComposerDictation then
    nil
else
    require(script.Parent.ChatComposerDictationButton)
local isDictationSupported = require(BuildExperience.utils.isDictationSupported)

require(script.Parent.createComposerDictationTelemetry)
require(script.Parent.createComposerAttachmentTelemetry)

local useComposerDictationState = require(script.Parent.useComposerDictationState)
local Composer = if not require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea) then
    require(BuildExperience.FoundationFork.TextArea)
else
    require(Parent.AppBlox).Composer
local useReleaseFocusOnDownSwipe = require(script.Parent.useReleaseFocusOnDownSwipe)
local splitPastedText = require(script.Parent.splitPastedText)
local IconButton = Foundation.IconButton
local EducationalTooltip = Foundation.EducationalTooltip
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens

local function trimMessage(a1) -- Line: 115; types: a1: string
    return string.gsub(a1, "^%s*(.-)%s*$", "%1")
end

local function releaseFocusThen(a1, a2) -- Line: 119; types: a2: function
    return function() -- Line: 120; upvalues: a1 (val), a2 (val)
        if a1 ~= nil and a1.current ~= nil then
            a1.current.releaseFocus()
        end

        a2()
    end
end

local function followsBindingText(a1)
    -- Line: 130
    -- upvalues: FFlagBuildExperiencePromptQueue (val)
    -- types: a1: table
    local v1 = true

    if a1.tracksExternalText ~= true then
        v1 = FFlagBuildExperiencePromptQueue and a1.queuesWhileResponding ~= nil
    end

    return v1
end

local function queuesWhileRespondingOf(a1)
    -- Line: 135
    -- upvalues: FFlagBuildExperiencePromptQueue (val)
    -- types: a1: table
    return FFlagBuildExperiencePromptQueue and a1.queuesWhileResponding == true
end

local function typingStateOf(a1, a2)
    -- Line: 141
    -- upvalues: FFlagBuildExperienceLibrary (val)
    -- types: a1: table, a2: boolean
    local isAssistantResponding = a1.isAssistantResponding and a1.canSendWhileResponding ~= true
    local v1 = false

    if FFlagBuildExperienceLibrary and a1.allowsTypingWhileResponding == true then
        v1 = isAssistantResponding
        isAssistantResponding = false
    end

    if a2 then
        v1 = false
        isAssistantResponding = false
    end

    return isAssistantResponding, v1
end

local function isAttachDisabledOf(a1, a2) -- Line: 156; types: a1: table, a2: boolean
    local isAssistantResponding = true

    if a1.isReadOnly ~= true then
        isAssistantResponding = a1.isAssistantResponding and not a2
    end

    return isAssistantResponding
end

local function showsResponseStopButton(a1)
    -- Line: 162
    -- upvalues: FFlagBuildExperienceModelPicker (val)
    -- types: a1: table
    local v1
    local v2 = false

    if a1.canStopAssistantResponse ~= false then
        v2 = a1.canSendWhileResponding ~= true
    end

    if a1.isAssistantResponding then
        v1 = v2
    else
        v1 = FFlagBuildExperienceModelPicker

        if v1 then
            v1 = false

            if a1.canStopAssistantResponse == true then
                v1 = v2
            end
        end
    end

    return v1
end

local function blocksSend(a1, a2, a3, a4)
    -- Line: 170
    -- upvalues: FFlagBuildExperienceModelPicker (val)
    -- types: a1: boolean, a2: boolean, a3: boolean?, a4: boolean
    local v1 = a1

    if not v1 then
        if FFlagBuildExperienceModelPicker then
            v1 = true

            if a3 ~= true then
                v1 = a4
            end
        else
            v1 = a2

            if not v1 then
                v1 = true

                if a3 ~= true then
                    v1 = a4
                end
            end
        end
    end

    return v1
end

local function attachFtuxTooltip(a1, a2)
    -- Line: 193
    -- upvalues: FFlagBuildExperienceComposerFtuxDictationLayout (val), React (val), EducationalTooltip (val)
    -- upvalues: Foundation (val)
    -- types: a2: table
    local trailingRef = if not FFlagBuildExperienceComposerFtuxDictationLayout then
        nil
    else
        if not a2.isInFooter then nil else a2.trailingRef
    local v1 = React.createElement(
        EducationalTooltip,
        {
            hasActions = false,
            hasSecondaryButtons = false,
            showSteps = false,
            text = "Pick a chip, or edit the prompt yourself, to send",
            title = "",
            LayoutOrder = if trailingRef ~= nil then nil else a2.layoutOrder,
            anchorRef = trailingRef,
            align = Foundation.Enums.PopoverAlign.End,
            isOpen = a2.isOpen,
            onPressedOutside = a2.onClose,
            side = Foundation.Enums.PopoverSide.Top,
        },
        if trailingRef ~= nil then nil else {Anchor = a1}
    )

    if trailingRef ~= nil then
        return (React.cloneElement(
            a1,
            {ref = trailingRef}
        )), v1
    end

    return v1, nil
end

local u189 = if not FFlagBuildExperienceComposerFtuxDictationLayout then
    function() -- Line: 223
        return nil
    end
else
    function() -- Line: 219; upvalues: React (val)
        return React.useRef(nil)
    end

return function(a1)
    -- Line: 232
    -- upvalues: useTokens (val), React (val), u189 (val), Signals (val), FFlagBuildExperienceComposerDictation (val)
    -- upvalues: useComposerDictationState (val), FFlagBuildExperienceComposerDictationRecordingRow (val)
    -- upvalues: FFlagBuildExperiencePromptQueue (val), FFlagBuildExperienceLibrary (val)
    -- upvalues: FFlagBuildExperienceModelPicker (val), FFlagBuildChatPasteAsAttachment (val)
    -- upvalues: FFlagBuildChatAttachmentMenu (val), FFlagBuildExperienceFTUXChipSendGuidance (val)
    -- upvalues: splitPastedText (val), useReleaseFocusOnDownSwipe (val), FFlagBuildExperienceSingleLineComposer (val)
    -- upvalues: FFlagBuildExperienceModelPickerChipShrink (val), View (val), ChatAttachmentMenuContainer (val)
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), IconButton (val), IconName (val), InputSize (val)
    -- upvalues: ButtonVariant (val), ModelPickerContainer (val), FFlagBuildExperienceInGameShellComposer (val)
    -- upvalues: isDictationSupported (val), ChatComposerDictationButton (val), ChatActionsRow (val)
    -- upvalues: attachFtuxTooltip (val), Composer (val), FFlagBuildChatAttachmentsInComposer (val)
    -- types: a1: table
    local createElement, createElement_4, hasSendableAttachments, isAssistantResponding_3, v1, v2, v3, v4, v5, v6, v7,
        v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
    local v18 = useTokens()
    local v19 = React.useRef(nil)
    local v20 = u189()
    local useMemo = React.useMemo
    local v21 = {a1.text}
    local u14 = useMemo(
        function() -- Line: 236; upvalues: a1 (val), Signals (upval)
            local v1 = string.gsub(a1.text:getValue(), "^%s*(.-)%s*$", "%1") == ""
            local v2, v3 = Signals.createSignal(v1)

            return {getIsComposerEmpty = v2, setIsComposerEmpty = v3}
        end,
        v21
    )
    local dictation = a1.dictation
    v21 = if not FFlagBuildExperienceComposerDictation then
        nil
    else
        useComposerDictationState(if dictation == nil then "other" else dictation.surface, if dictation == nil then nil else dictation.getTelemetryGranularity, a1.text)
    local isBusy = false

    if v21 ~= nil then
        isBusy = v21.isBusy
    end

    local v22 = false

    local function v23(a1) -- Line: 256; types: a1: boolean
    end

    local v24 = nil
    local v25 = nil
    local u67 = false

    local function u68(a1) -- Line: 261; types: a1: boolean
    end

    if FFlagBuildExperienceComposerDictationRecordingRow then
        local u54, v26, v27
        v26, v1 = React.useState(false)
        v22 = v26
        local u49 = v1
        v26, u54 = React.useState(nil)
        v24 = v26
        v25 = React.useCallback(
            function(a1, a2) -- Line: 269; upvalues: u49 (ref), u54 (val); types: a1: boolean, a2: string?
                u49(a1)
                u54(if not a1 then nil else a2)
            end,
            {}
        )
        v2, v27 = React.useState(false)
        u67 = v2
        u68 = v27
    end

    local telemetry = if v21 == nil then nil else v21.telemetry
    v1 = FFlagBuildExperiencePromptQueue and a1.queuesWhileResponding == true
    local isAssistantResponding = a1.isAssistantResponding and a1.canSendWhileResponding ~= true
    local v28 = false

    if FFlagBuildExperienceLibrary and a1.allowsTypingWhileResponding == true then
        v28 = isAssistantResponding
        isAssistantResponding = false
    end

    if v1 then
        v28 = false
        isAssistantResponding = false
    end

    v2 = isAssistantResponding
    local u103 = v28
    local modelPicker = if not FFlagBuildExperienceModelPicker then nil else a1.modelPicker
    local u112 = a1.isReadOnly == true

    if u112 then
        v2 = true
    end

    local isAssistantResponding_2 = true

    if a1.isReadOnly ~= true then
        isAssistantResponding_2 = a1.isAssistantResponding and not v1
    end

    local u128 = a1.composerErrorText ~= nil

    if a1.images == nil then
        hasSendableAttachments = FFlagBuildChatPasteAsAttachment

        if hasSendableAttachments then
            hasSendableAttachments = a1.hasSendableAttachments
        end
    else
        hasSendableAttachments = true

        if not (#a1.images > 0) then
            hasSendableAttachments = FFlagBuildChatPasteAsAttachment

            if hasSendableAttachments then
                hasSendableAttachments = a1.hasSendableAttachments
            end
        end
    end

    local isAttachmentSupported = if not FFlagBuildChatAttachmentMenu then
        a1.isAttachmentSupported and a1.onOpenCaptureGallery ~= nil
    else
        #a1.attachmentMenuItems > 0
    local v29 = false

    local function u158(a1) -- Line: 292; types: a1: boolean
    end

    if FFlagBuildExperienceFTUXChipSendGuidance then
        v3, v4 = React.useState(false)
        v29 = v3
        u158 = v4
        local useEffect = React.useEffect
        v5 = {a1.isFtuxSendGated}

        useEffect(
            function() -- Line: 297; upvalues: a1 (val), u158 (ref)
                if a1.isFtuxSendGated ~= true then
                    u158(false)
                end
            end,
            v5
        )
    end

    if not FFlagBuildChatPasteAsAttachment then
        local useCallback_3 = React.useCallback
        v5 = {a1.onChanged, u14}
        v3 = useCallback_3(
            function(a1_2) -- Line: 328; upvalues: u14 (val), a1 (val); types: a1_2: string
                u14.setIsComposerEmpty(string.gsub(a1_2, "^%s*(.-)%s*$", "%1") == "")
                a1.onChanged(a1_2)
            end,
            v5
        )
    else
        local useCallback_2 = React.useCallback
        v5 = {a1.onChanged, u14, a1.onTextPasted, a1.text, a1.textBoxRef}
        v3 = useCallback_2(
            function(a1_2) -- Line: 305; upvalues: a1 (val), splitPastedText (upval), u14 (val); types: a1_2: string
                if a1.onTextPasted ~= nil
                    and a1.textBoxRef ~= nil
                    and a1.textBoxRef.current ~= nil then
                    local current = a1.textBoxRef.current
                    local u15 = a1.text:getValue()
                    local u22 = splitPastedText(u15, a1_2, current.getCursorPosition() or -1)

                    if u22 ~= nil and a1.onTextPasted(u22.pastedText) then
                        task.defer(function() -- Line: 316; upvalues: a1 (upval), u15 (val), current (val), u22 (val)
                            a1.onChanged(u15)
                            current.setCursorPosition(u22.cursorPosition)
                        end)
                        return
                    end
                end

                u14.setIsComposerEmpty(string.gsub(a1_2, "^%s*(.-)%s*$", "%1") == "")
                a1.onChanged(a1_2)
            end,
            v5
        )
    end

    if not FFlagBuildExperienceFTUXChipSendGuidance then
        v4 = {}
        local onSend = a1.onSend
        local text = if not FFlagBuildExperienceModelPicker then nil else a1.text
        v4[1] = onSend
        v4[2] = u14
        v4[3] = u103
        v4[4] = text
    else
        v4 = {
            a1.onSend,
            u14,
            u103,
            u112,
            u128,
            a1.isSendBlocked,
            a1.isFtuxSendGated,
            hasSendableAttachments,
            a1.text,
        }
    end

    if FFlagBuildExperienceComposerDictation then
        table.insert(v4, isBusy)
        table.insert(v4, telemetry)
        table.insert(v4, a1.text)
    end

    local u345 = React.useCallback(
        function()
            -- Line: 359
            -- upvalues: u103 (val), FFlagBuildExperienceComposerDictation (upval), isBusy (val)
            -- upvalues: FFlagBuildExperienceFTUXChipSendGuidance (upval), a1 (val), u112 (val)
            -- upvalues: FFlagBuildExperienceModelPicker (upval), u128 (val), hasSendableAttachments (val), u158 (ref)
            -- upvalues: telemetry (val), u14 (val)
            if u103 then
                return
            end

            if FFlagBuildExperienceComposerDictation and isBusy then
                return
            end

            if FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true then
                if not u112 then
                    if FFlagBuildExperienceModelPicker then
                        if a1.isSendBlocked ~= true then
                            if string.gsub(a1.text:getValue(), "^%s*(.-)%s*$", "%1") ~= ""
                                or hasSendableAttachments then
                                u158(true)
                            end
                        end
                    elseif not u128 and a1.isSendBlocked ~= true then
                        if string.gsub(a1.text:getValue(), "^%s*(.-)%s*$", "%1") ~= ""
                            or hasSendableAttachments then
                            u158(true)
                        end
                    end
                end

                return
            end

            if FFlagBuildExperienceFTUXChipSendGuidance then
                u158(false)
            end

            local v1 = if not FFlagBuildExperienceComposerDictation then "" else a1.text:getValue()

            if a1.onSend() then
                if FFlagBuildExperienceComposerDictation and telemetry ~= nil then
                    telemetry.logSend(v1)
                end

                u14.setIsComposerEmpty(if not FFlagBuildExperienceModelPicker then true else string.gsub(a1.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
            end
        end,
        v4
    )

    if FFlagBuildExperienceComposerDictationRecordingRow then
        local useEffect_2 = React.useEffect
        v6 = {u67, isBusy, u345, u103, u128, a1.isSendBlocked, u112}

        useEffect_2(
            function()
                -- Line: 392
                -- upvalues: u67 (ref), isBusy (val), u68 (ref), u103 (val), u128 (val), a1 (val), u112 (val)
                -- upvalues: FFlagBuildExperienceModelPicker (upval), u345 (val)
                if u67 and not isBusy then
                    u68(false)

                    local isSendBlocked = a1.isSendBlocked
                    local v1 = u112
                    local v2 = u103

                    if not v2 then
                        if FFlagBuildExperienceModelPicker then
                            v2 = true

                            if isSendBlocked ~= true then
                                v2 = v1
                            end
                        else
                            v2 = u128

                            if not v2 then
                                v2 = true

                                if isSendBlocked ~= true then
                                    v2 = v1
                                end
                            end
                        end
                    end

                    if not v2 then
                        u345()
                    end
                end
            end,
            v6
        )
    end

    local useCallback_5 = React.useCallback
    v6 = {a1.textBoxRef, a1.onOpenCaptureGallery}
    local v30 = useCallback_5(
        function() -- Line: 414; upvalues: a1 (val)
            if a1.textBoxRef ~= nil and a1.textBoxRef.current ~= nil then
                a1.textBoxRef.current.releaseFocus()
            end

            if a1.onOpenCaptureGallery ~= nil then
                a1.onOpenCaptureGallery()
            end
        end,
        v6
    )

    if FFlagBuildExperienceModelPicker then
        local useEffect_3 = React.useEffect
        v7 = {a1.text, u14}

        useEffect_3(
            function() -- Line: 425; upvalues: u14 (val), React (upval), a1 (val)
                local v1 = React.__subscribeToBinding(
                    a1.text,
                    function(a1) -- Line: 426; upvalues: u14 (upval); types: a1: string
                        u14.setIsComposerEmpty(string.gsub(a1, "^%s*(.-)%s*$", "%1") == "")
                    end
                )
                local v2 = a1.text:getValue()

                u14.setIsComposerEmpty(string.gsub(v2, "^%s*(.-)%s*$", "%1") == "")

                return v1
            end,
            v7
        )
    elseif FFlagBuildExperienceLibrary or FFlagBuildExperiencePromptQueue then
        local u424 = true

        if a1.tracksExternalText ~= true then
            u424 = FFlagBuildExperiencePromptQueue

            if u424 then
                u424 = a1.queuesWhileResponding ~= nil
            end
        end

        local useEffect_4 = React.useEffect
        v8 = {u424, a1.text, u14}

        useEffect_4(
            function() -- Line: 435; upvalues: u424 (val), u14 (val), React (upval), a1 (val)
                if not u424 then
                    return nil
                end

                local v1 = React.__subscribeToBinding(
                    a1.text,
                    function(a1) -- Line: 439; upvalues: u14 (upval); types: a1: string
                        u14.setIsComposerEmpty(string.gsub(a1, "^%s*(.-)%s*$", "%1") == "")
                    end
                )
                local v2 = a1.text:getValue()

                u14.setIsComposerEmpty(string.gsub(v2, "^%s*(.-)%s*$", "%1") == "")

                return v1
            end,
            v8
        )
    end

    useReleaseFocusOnDownSwipe(v19, a1.textBoxRef)

    local v31 = if not FFlagBuildExperienceSingleLineComposer then
        FFlagBuildExperienceModelPicker
    else
        FFlagBuildExperienceModelPicker and a1.isSingleLine ~= true
    local Size_100 = v18.Size.Size_100
    v7 = "auto-xy"
    v8 = nil
    local v32 = nil

    if v31 then
        Size_100 = v18.Padding.Small - v18.Stroke.Standard
        v7 = if not FFlagBuildExperienceModelPickerChipShrink then
            "row align-y-center gap-small auto-xy"
        else
            "row align-y-center gap-small shrink auto-xy"
        v8 = 1
        v32 = 3
    end

    if isAttachmentSupported then
        if v22 then
            v9 = nil
        else
            createElement = React.createElement
            v10 = {}
            v11 = {
                top = UDim.new(0, v18.Size.Size_200),
                bottom = UDim.new(0, v18.Size.Size_200 - 1),
                left = UDim.new(0, Size_100),
            }
            v11.right = if not v31 then
                nil
            else
                if not FFlagBuildExperienceModelPickerChipShrink then
                    nil
                else
                    UDim.new(0, v18.Gap.Small)
            v10.padding = v11
            v10.tag = v7
            v11 = {
                Attach = if not FFlagBuildChatAttachmentMenu then
                    if not isAttachmentSupported then
                        nil
                    else
                        React.createElement(
                            IconButton,
                            {
                                isCircular = true,
                                testId = "ChatComposer.AttachImage",
                                LayoutOrder = v8,
                                icon = IconName.PlusSmall,
                                isDisabled = isAssistantResponding_2,
                                onActivated = v30,
                                size = InputSize.Small,
                                variant = ButtonVariant.Standard,
                            }
                        )
                else
                    if not isAttachmentSupported then
                        nil
                    else
                        React.createElement(
                            ChatAttachmentMenuContainer,
                            {
                                testId = "ChatComposer.AttachImage",
                                items = a1.attachmentMenuItems,
                                isDisabled = isAssistantResponding_2,
                                telemetry = if not FFlagBuildChatAttachmentTelemetry then
                                    nil
                                else
                                    a1.attachmentTelemetry,
                                LayoutOrder = v8,
                            }
                        ),
            }

            if modelPicker == nil then
                v12 = nil
            else
                createElement_4 = React.createElement
                v14 = {
                    LayoutOrder = 2,
                    internalTesting = modelPicker.internalTesting,
                    data = modelPicker.data,
                    selectedId = modelPicker.selectedId,
                    onSelect = modelPicker.onSelect,
                }
                isAssistantResponding_3 = a1.isAssistantResponding
                    or u112 or modelPicker.isDisabled == true
                v14.isDisabled = isAssistantResponding_3
                v12 = createElement_4(ModelPickerContainer, v14)
            end

            v11.Picker = v12
            v9 = createElement(View, v10, v11)
        end
    elseif modelPicker == nil or v22 then
        v9 = nil
    else
        createElement = React.createElement
        v10 = {}
        v11 = {
            top = UDim.new(0, v18.Size.Size_200),
            bottom = UDim.new(0, v18.Size.Size_200 - 1),
            left = UDim.new(0, Size_100),
        }
        v11.right = if not v31 then
            nil
        else
            if not FFlagBuildExperienceModelPickerChipShrink then
                nil
            else
                UDim.new(0, v18.Gap.Small)
        v10.padding = v11
        v10.tag = v7
        v11 = {
            Attach = if not FFlagBuildChatAttachmentMenu then
                if not isAttachmentSupported then
                    nil
                else
                    React.createElement(
                        IconButton,
                        {
                            isCircular = true,
                            testId = "ChatComposer.AttachImage",
                            LayoutOrder = v8,
                            icon = IconName.PlusSmall,
                            isDisabled = isAssistantResponding_2,
                            onActivated = v30,
                            size = InputSize.Small,
                            variant = ButtonVariant.Standard,
                        }
                    )
            else
                if not isAttachmentSupported then
                    nil
                else
                    React.createElement(
                        ChatAttachmentMenuContainer,
                        {
                            testId = "ChatComposer.AttachImage",
                            items = a1.attachmentMenuItems,
                            isDisabled = isAssistantResponding_2,
                            telemetry = if not FFlagBuildChatAttachmentTelemetry then nil else a1.attachmentTelemetry,
                            LayoutOrder = v8,
                        }
                    ),
        }

        if modelPicker == nil then
            v12 = nil
        else
            createElement_4 = React.createElement
            v14 = {
                LayoutOrder = 2,
                internalTesting = modelPicker.internalTesting,
                data = modelPicker.data,
                selectedId = modelPicker.selectedId,
                onSelect = modelPicker.onSelect,
            }
            isAssistantResponding_3 = a1.isAssistantResponding
                or u112 or modelPicker.isDisabled == true
            v14.isDisabled = isAssistantResponding_3
            v12 = createElement_4(ModelPickerContainer, v14)
        end

        v11.Picker = v12
        v9 = createElement(View, v10, v11)
    end

    local v33 = FFlagBuildExperienceInGameShellComposer

    if v33 then
        v33 = true

        if a1.onSelectionActivated == nil then
            v33 = a1.onCaptureActivated ~= nil
        end
    end

    v10 = FFlagBuildExperienceComposerDictation and isDictationSupported()
    v12 = FFlagBuildExperienceComposerDictationRecordingRow

    if v12 then
        v13 = false

        if a1.canStopAssistantResponse ~= false then
            v13 = a1.canSendWhileResponding ~= true
        end

        if a1.isAssistantResponding then
            v12 = v13
        else
            v12 = FFlagBuildExperienceModelPicker

            if v12 then
                v12 = false

                if a1.canStopAssistantResponse == true then
                    v12 = v13
                end
            end
        end
    end

    v13 = v22 and v31 and not v12
    local createElement_5 = React.createElement
    local v34 = {LayoutOrder = v32}
    v34.padding = {
        top = UDim.new(0, v18.Size.Size_200),
        bottom = UDim.new(0, v18.Size.Size_200 - 1),
        left = UDim.new(0, if not v13 then 0 else Size_100),
        right = UDim.new(0, Size_100),
    }
    v34.tag = {
        ["auto-xy"] = not v13,
        ["fill auto-y"] = v13,
        ["row align-y-center gap-xsmall"] = v33 or v10,
    }
    local v35 = {}

    if not FFlagBuildExperienceInGameShellComposer or a1.onSelectionActivated == nil or v22 then
        v15 = nil
    else
        local createElement_6 = React.createElement
        v16 = {
            LayoutOrder = 1,
            isCircular = true,
            testId = "ChatComposer.Select",
            icon = IconName.CursorStars,
            isDisabled = isAssistantResponding_2,
        }
        local textBoxRef = a1.textBoxRef
        local onSelectionActivated = a1.onSelectionActivated

        function v16.onActivated() -- Line: 120; upvalues: textBoxRef (val), onSelectionActivated (val)
            if textBoxRef ~= nil and textBoxRef.current ~= nil then
                textBoxRef.current.releaseFocus()
            end

            onSelectionActivated()
        end

        v16.size = InputSize.Small
        v16.variant = ButtonVariant.Utility
        v15 = createElement_6(IconButton, v16)
    end

    v35.Select = v15

    if not FFlagBuildExperienceInGameShellComposer or a1.onCaptureActivated == nil or v22 then
        v15 = nil
    else
        local createElement_7 = React.createElement
        v16 = {
            LayoutOrder = 2,
            isCircular = true,
            testId = "ChatComposer.Capture",
            icon = IconName.FrameCameraCenter,
            isDisabled = isAssistantResponding_2,
        }
        local textBoxRef_2 = a1.textBoxRef
        local onCaptureActivated = a1.onCaptureActivated

        function v16.onActivated() -- Line: 120; upvalues: textBoxRef_2 (val), onCaptureActivated (val)
            if textBoxRef_2 ~= nil and textBoxRef_2.current ~= nil then
                textBoxRef_2.current.releaseFocus()
            end

            onCaptureActivated()
        end

        v16.size = InputSize.Small
        v16.variant = ButtonVariant.Utility
        v15 = createElement_7(IconButton, v16)
    end

    v35.Capture = v15

    if not v10 then
        v15 = nil
    else
        local createElement_8 = React.createElement
        v16 = {
            LayoutOrder = 3,
            getText = function() -- Line: 563; upvalues: a1 (val)
                return a1.text:getValue()
            end,
            onTextChanged = function(a1_2) -- Line: 566; upvalues: u14 (val), a1 (val); types: a1_2: string
                u14.setIsComposerEmpty(string.gsub(a1_2, "^%s*(.-)%s*$", "%1") == "")
                a1.onChanged(a1_2)
            end,
        }
        v17 = v2

        if not v17 then
            v17 = u112

            if not v17 then
                v17 = false

                if dictation ~= nil then
                    v17 = dictation.isSurfaceVisible == false
                end
            end
        end

        v16.isDisabled = v17
        v16.textBoxRef = a1.textBoxRef
        v16.onBusyChanged = v21.onBusyChanged
        v16.onNoticeChanged = v21.onNoticeChanged
        v16.telemetry = telemetry
        v16.onTranscript = if dictation == nil then nil else dictation.onTranscript
        v16.onRecordingRowChanged = v25
        v16.onSendRequested = if not FFlagBuildExperienceComposerDictationRecordingRow then
            nil
        else
            function() -- Line: 580; upvalues: u68 (ref)
                u68(true)
            end

        if not FFlagBuildExperienceComposerDictationRecordingRow then
            v17 = nil
        else
            local isSendBlocked = a1.isSendBlocked
            v17 = u103

            if not v17 then
                if FFlagBuildExperienceModelPicker then
                    v17 = true

                    if isSendBlocked ~= true then
                        v17 = u112
                    end
                else
                    v17 = u128

                    if not v17 then
                        v17 = true

                        if isSendBlocked ~= true then
                            v17 = u112
                        end
                    end
                end
            end
        end

        v16.isSendDisabled = v17
        v16.fillsRow = if not FFlagBuildExperienceComposerDictationRecordingRow then
            nil
        else
            v31 and not v12
        v15 = createElement_8(ChatComposerDictationButton, v16)
    end

    v35.Dictation = v15

    if not v22 or v12 then
        local createElement_9 = React.createElement
        v16 = {
            LayoutOrder = if not v10 then if not v33 then nil else 3 else 4,
            isAssistantResponding = a1.isAssistantResponding,
            canStopAssistantResponse = a1.canStopAssistantResponse,
            canSendWhileResponding = a1.canSendWhileResponding,
            queuesWhileResponding = a1.queuesWhileResponding,
            getIsComposerEmpty = u14.getIsComposerEmpty,
            hasAttachments = hasSendableAttachments,
        }

        if FFlagBuildExperienceModelPicker then
            v17 = true

            if a1.isSendBlocked ~= true then
                v17 = u112 or isBusy
            end
        else
            v17 = u128

            if not v17 then
                v17 = true

                if a1.isSendBlocked ~= true then
                    v17 = u112 or isBusy
                end
            end
        end

        v16.isSendDisabled = v17
        v16.isFtuxSendGated = if not FFlagBuildExperienceFTUXChipSendGuidance then
            nil
        else
            a1.isFtuxSendGated
        v16.isStopDisabled = u112
        v16.onSend = u345
        v16.onStop = a1.onStop
        v15 = createElement_9(ChatActionsRow, v16)
    else
        v15 = nil
    end

    v35.Actions = v15
    v14 = createElement_5(View, v34, v35)
    local v36 = nil

    if FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true then
        v34, v35 = attachFtuxTooltip(
            v14,
            {
                isInFooter = v31,
                trailingRef = v20,
                layoutOrder = v32,
                isOpen = v29,
                onClose = function() -- Line: 620; upvalues: u158 (ref)
                    u158(false)
                end,
            }
        )
        v14 = v34
        v36 = v35
    end

    if not v31 then
        v34 = nil
    else
        v34 = React.createElement(
            View,
            {tag = "row align-y-center size-full-0 auto-y"},
            {
                Leading = v9,
                Spacer = if not v13 then React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "fill"}
                ) else nil,
                Trailing = v14,
                FtuxTooltip = v36,
            }
        )
    end

    local createElement_11 = React.createElement
    local v37 = {label = "", text = a1.text, onChanged = v3}
    local composerErrorText = if not FFlagBuildExperienceComposerDictation then
        a1.composerErrorText
    else
        if v21 == nil then a1.composerErrorText else a1.composerErrorText or v21.notice
    v37.hint = composerErrorText
    v37.hasError = u128
    v37.placeholder = v24 or a1.placeholder or ""
    v37.width = UDim.new(1, 0)
    v37.size = InputSize.Large
    v37.maxLines = a1.maxLines or 5
    v37.isDisabled = v2
    v37.onReturnPressed = u345
    v37.textBoxRef = a1.textBoxRef
    v37.ref = v19
    v37.composerDebug = a1.composerDebug
    v37.LayoutOrder = a1.LayoutOrder
    v37.leadingElement = if not v31 then v9 else nil
    v37.trailingElement = if not v31 then v14 else nil
    v37.footerElement = v34
    v37.headerElement = if not FFlagBuildChatAttachmentsInComposer then nil else a1.attachmentRow

    return (createElement_11(Composer, v37))
end
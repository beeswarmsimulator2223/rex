-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatActionsRow
-- Decompile time: 6.68 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceGateSendDuringResponse = require(BuildExperience.Flags.FFlagBuildExperienceGateSendDuringResponse)
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceComposerFtuxDictationLayout = require(BuildExperience.Flags.FFlagBuildExperienceComposerFtuxDictationLayout)
local StopAssistantResponseDialog = require(script.Parent.StopAssistantResponseDialog)
local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

local function constantSource() -- Line: 43
    return 0
end

return function(a1)
    -- Line: 47
    -- upvalues: React (val), constantSource (val), SignalsReact (val), FFlagBuildExperiencePromptQueue (val)
    -- upvalues: FFlagBuildExperienceFTUXChipSendGuidance (val), FFlagBuildExperienceModelPicker (val)
    -- upvalues: FFlagBuildExperienceGateSendDuringResponse (val), IconButton (val), IconName (val), InputSize (val)
    -- upvalues: ButtonVariant (val), View (val), FFlagBuildExperienceComposerFtuxDictationLayout (val)
    -- upvalues: StopAssistantResponseDialog (val)
    -- types: a1: table
    local u50
    local useCallback = React.useCallback
    local v1 = {a1.getIsComposerEmpty, a1.isComposerEmpty}
    local v2 = SignalsReact.useSignalState(
        (useCallback(
            function(a1_2) -- Line: 48; upvalues: a1 (val), constantSource (upval)
                if a1.getIsComposerEmpty ~= nil then
                    return a1.getIsComposerEmpty(a1_2)
                end

                if typeof(a1_2) == "function" then
                    a1_2(constantSource)
                end

                return a1.isComposerEmpty == true
            end,
            v1
        ))
    )
    v1 = FFlagBuildExperiencePromptQueue and a1.queuesWhileResponding == true
    local v3 = v1

    if v3 then
        v3 = false

        if a1.isAssistantResponding == true then
            v3 = false

            if a1.isSendDisabled ~= true then
                v3 = not (FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true)
                    and (not v2 or a1.hasAttachments == true)
            end
        end
    end

    local v4 = false

    if a1.canStopAssistantResponse ~= false then
        v4 = false

        if a1.canSendWhileResponding ~= true then
            v4 = not v3
        end
    end

    if a1.isAssistantResponding then
        u50 = v4
    else
        u50 = FFlagBuildExperienceModelPicker

        if u50 then
            u50 = false

            if a1.canStopAssistantResponse == true then
                u50 = v4
            end
        end
    end

    local v5 = true

    if a1.isAssistantResponding == true then
        v5 = true

        if a1.canSendWhileResponding ~= true then
            v5 = v1
        end
    end

    local v6 = not u50

    if v6 then
        if FFlagBuildExperienceGateSendDuringResponse then
            v6 = not v5

            if not v6 then
                if not v2 then
                    v6 = true

                    if a1.isSendDisabled ~= true then
                        v6 = FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true
                    end
                else
                    v6 = true

                    if a1.hasAttachments == true then
                        v6 = true

                        if a1.isSendDisabled ~= true then
                            v6 = FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true
                        end
                    end
                end
            end
        elseif not v2 then
            v6 = true

            if a1.isSendDisabled ~= true then
                v6 = FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true
            end
        else
            v6 = true

            if a1.hasAttachments == true then
                v6 = true

                if a1.isSendDisabled ~= true then
                    v6 = FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true
                end
            end
        end
    end

    local v7, u90 = React.useState(false)
    local v8 = React.useCallback(
        function() -- Line: 87; upvalues: u90 (val)
            u90(false)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v9 = {a1.onStop}
    local v10 = useCallback_3(
        function() -- Line: 90; upvalues: u90 (val), a1 (val)
            u90(false)
            a1.onStop()
        end,
        v9
    )
    local v11 = {u50}

    React.useEffect(
        function() -- Line: 95; upvalues: u50 (val), u90 (val)
            if not u50 then
                u90(false)
            end
        end,
        v11
    )

    local createElement = React.createElement
    v11 = {isCircular = true, LayoutOrder = a1.LayoutOrder}
    local StopSmall = if not u50 then IconName.ArrowWideShortUp else IconName.StopSmall
    v11.icon = StopSmall
    v11.size = InputSize.Small
    local Standard = if not u50 then
        if not FFlagBuildExperienceFTUXChipSendGuidance then
            if not v2 then
                ButtonVariant.Emphasis
            else
                if a1.hasAttachments ~= true then
                    ButtonVariant.Standard
                else
                    ButtonVariant.Emphasis
        else
            if a1.isFtuxSendGated ~= true then
                if not v2 then
                    ButtonVariant.Emphasis
                else
                    if a1.hasAttachments ~= true then
                        ButtonVariant.Standard
                    else
                        ButtonVariant.Emphasis
            else
                ButtonVariant.Standard
    else
        ButtonVariant.Standard
    v11.variant = Standard
    v11.isDisabled = v6 or u50 and a1.isStopDisabled == true

    function v11.onActivated() -- Line: 114; upvalues: u50 (val), u90 (val), a1 (val)
        if u50 then
            u90(true)
            return
        end

        a1.onSend()
    end

    local v12 = createElement(IconButton, v11)

    if FFlagBuildExperienceFTUXChipSendGuidance and a1.isFtuxSendGated == true and not u50 then
        v12 = React.createElement(
            View,
            {
                tag = "auto-xy radius-circle",
                testId = "ChatActionsRow.FtuxSend",
                LayoutOrder = if not FFlagBuildExperienceComposerFtuxDictationLayout then nil else a1.LayoutOrder,
                onActivated = a1.onSend,
                selection = {Selectable = true},
            },
            {Button = v12}
        )
    end

    local createElement_3 = React.createElement
    local Fragment = React.Fragment
    local v13 = {Action = v12}
    v13.StopDialog = if not v7 or not u50 then
        nil
    else
        React.createElement(
            StopAssistantResponseDialog,
            {onCancel = v8, onConfirm = v10}
        )

    return createElement_3(Fragment, nil, v13)
end
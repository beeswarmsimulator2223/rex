-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ModelPicker.useModelPickerViewModel
-- Decompile time: 22.17 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local UserInputService = game:GetService("UserInputService")
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceModelPickerChipHash = require(BuildExperience.Flags.FFlagBuildExperienceModelPickerChipHash)
local CreatorAgentChat = if not FFlagBuildExperienceModelPicker then
    nil
else
    require(Parent.DataHydration.CreatorAgentChat)
local u41 = FFlagBuildExperienceModelPicker

if u41 then
    u41 = CreatorAgentChat.experimentOverride.isEnabled()
end

local Signals = if not u41 then nil else require(Parent.Signals)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)

require(script.Parent.ModelPickerTypes)
require(script.Parent.ModelPickerView)

return function(a1)
    -- Line: 23
    -- upvalues: u41 (val), Localization (val), LocalizationStrings (val), React (val)
    -- upvalues: FFlagBuildExperienceModelPicker (val), Signals (val), CreatorAgentChat (val), UserInputService (val)
    -- upvalues: useClosableFocusRoot (val), FocusNavigationUtils (val), Responsive (val)
    -- upvalues: FFlagBuildExperienceModelPickerChipHash (val)
    local defaultDescription, unavailable, v1
    local internalTesting = if not u41 then nil else a1.internalTesting
    local v2 = Localization.Hooks.useLocalization({
        title = LocalizationStrings.MODEL_PICKER_TITLE,
        unavailable = LocalizationStrings.MODEL_PICKER_UNAVAILABLE,
        defaultLabel = LocalizationStrings.MODEL_PICKER_DEFAULT_LABEL,
        defaultDescription = LocalizationStrings.MODEL_PICKER_DEFAULT_DESCRIPTION,
        advancedLabel = LocalizationStrings.MODEL_PICKER_ADVANCED_LABEL,
        advancedDescription = LocalizationStrings.MODEL_PICKER_ADVANCED_DESCRIPTION,
        internalLabel = if not internalTesting then nil else LocalizationStrings.MODEL_PICKER_INTERNAL_LABEL,
        internalDescription = if not internalTesting then nil else LocalizationStrings.MODEL_PICKER_INTERNAL_DESCRIPTION,
        internalSpecLabel = if not internalTesting then nil else LocalizationStrings.MODEL_PICKER_INTERNAL_SPEC_LABEL,
        internalSpecPlaceholder = if not internalTesting then nil else LocalizationStrings.MODEL_PICKER_INTERNAL_SPEC_PLACEHOLDER,
        internalSpecHint = if not internalTesting then nil else LocalizationStrings.MODEL_PICKER_INTERNAL_SPEC_HINT,
    })
    local u59, u60 = React.useState(nil)
    local isSelected = false

    if internalTesting ~= nil then
        isSelected = internalTesting.isSelected
    end

    local isDisabled = FFlagBuildExperienceModelPicker and a1.isDisabled
    local u434 = false

    if u59 == "picker" then
        u434 = not isDisabled
    end

    local u436 = false

    if u59 == "spec" then
        u436 = isSelected

        if u436 then
            u436 = not isDisabled
        end
    end

    if u41 then
        v1 = {u434}
        React.useEffect(
            function() -- Line: 49; upvalues: u434 (val), Signals (upval), CreatorAgentChat (upval)
                if not u434 then
                    return nil
                end

                return Signals.createEffect(function(a1) -- Line: 53; upvalues: CreatorAgentChat (upval)
                    CreatorAgentChat.PreviewSpecs.getPreviewSpecsStore(false).getAndFetchPreviewSpecs(a1)
                end)
            end,
            v1
        )
    end

    if FFlagBuildExperienceModelPicker then
        local useEffect_2 = React.useEffect
        v1 = {u59, isSelected, a1.isDisabled}

        useEffect_2(
            function() -- Line: 59; upvalues: u59 (val), a1 (val), isSelected (val), u60 (val)
                if u59 ~= nil then
                    if a1.isDisabled or u59 == "spec" and not isSelected then
                        u60(nil)
                    end
                end
            end,
            v1
        )
    end

    local useCallback = React.useCallback
    v1 = {u434, a1.isDisabled, internalTesting}
    local v3 = useCallback(
        function() -- Line: 65; upvalues: u434 (val), a1 (val), internalTesting (val)
            if u434 and not a1.isDisabled and internalTesting then
                internalTesting.onSelect()
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v4 = {u434, isSelected, a1.isDisabled, internalTesting}
    local v5 = useCallback_2(
        function() -- Line: 70; upvalues: u434 (val), isSelected (val), a1 (val), internalTesting (val), u60 (val)
            if u434 and isSelected and not a1.isDisabled and internalTesting then
                u60("spec")
            end
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v6 = {u434, isSelected, a1.isDisabled, internalTesting}
    v1 = useCallback_3(
        function() -- Line: 75; upvalues: u434 (val), isSelected (val), a1 (val), internalTesting (val)
            if u434
                and isSelected
                and not a1.isDisabled
                and internalTesting
                and internalTesting.previewHash ~= nil
                and internalTesting.previewHash ~= "" then
                internalTesting.onSaveSpec(nil, internalTesting.previewSpecName)
            end
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {u436, a1.isDisabled, internalTesting}
    v4 = useCallback_4(
        function(a1_2, a2) -- Line: 88; upvalues: u436 (val), a1 (val), internalTesting (val); types: a1_2: string?
            if u436 and not a1.isDisabled and internalTesting then
                internalTesting.onSaveSpec(a1_2, a2)
            end
        end,
        v7
    )
    v6 = React.useCallback(
        function() -- Line: 93; upvalues: u60 (val)
            u60("picker")
        end,
        {}
    )
    local useCallback_6 = React.useCallback
    local v8 = {a1.isDisabled}
    v7 = useCallback_6(
        function()
            -- Line: 96
            -- upvalues: a1 (val), FFlagBuildExperienceModelPicker (upval), UserInputService (upval), u60 (val)
            if not a1.isDisabled then
                if FFlagBuildExperienceModelPicker then
                    local FocusedTextBox = UserInputService:GetFocusedTextBox()

                    if FocusedTextBox then
                        FocusedTextBox:ReleaseFocus()
                    end
                end

                u60("picker")
            end
        end,
        v8
    )
    local v9 = React.useCallback(
        function() -- Line: 107; upvalues: u60 (val)
            u60(nil)
        end,
        {}
    )
    local useCallback_8 = React.useCallback
    local v10 = {u434, a1.isDisabled, a1.data, a1.onSelect}
    v8 = useCallback_8(
        function(a1_2) -- Line: 110; upvalues: u434 (val), a1 (val), u60 (val); types: a1_2: string
            if u434 and not a1.isDisabled then
                for i, j in a1.data.options do
                    if j.id == a1_2 and j.isAvailable then
                        u60(nil)
                        a1.onSelect(a1_2)

                        return
                    end
                end
            end
        end,
        v10
    )
    local v11 = useClosableFocusRoot({
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
        isOpen = u434 or u436,
        onClose = if not u436 then v9 else v6,
    })
    v10 = Responsive.usePreferredInput()
    local v12 = {}
    local v13 = nil
    local v14 = nil

    for i, j in a1.data.options, v13, v14 do
        unavailable = v2.unavailable
        defaultDescription = nil

        if j.model == "Default" then
            unavailable = v2.defaultLabel
            defaultDescription = v2.defaultDescription
        elseif j.model == "Advanced" then
            unavailable = v2.advancedLabel
            defaultDescription = v2.advancedDescription
        end

        table.insert(
            v12,
            {
                id = j.id,
                model = j.model,
                isAvailable = j.isAvailable,
                label = unavailable,
                description = defaultDescription,
            }
        )
    end

    local title = v2.title

    if a1.selectedId ~= nil then
        title = v2.unavailable

        for k, n in v12 do
            if n.id == a1.selectedId then
                title = n.label
                break
            end
        end
    end

    if not FFlagBuildExperienceModelPickerChipHash or not isSelected then
        if isSelected then
            title = v2.internalLabel
        end
    elseif internalTesting then
        title = not (internalTesting.previewHash == "") and internalTesting.previewHash
            or v2.internalLabel
    elseif isSelected then
        title = v2.internalLabel
    end

    return {
        internalTesting = if not internalTesting then
            nil
        else
            {
                isSelected = isSelected,
                previewHash = internalTesting.previewHash,
                previewSpecName = internalTesting.previewSpecName,
                onSelect = v3,
                onSaveSpec = v4,
                onOpenSpec = v5,
                onClearSpec = v1,
                label = v2.internalLabel,
                description = v2.internalDescription,
                specLabel = v2.internalSpecLabel,
                placeholder = v2.internalSpecPlaceholder,
                hint = v2.internalSpecHint,
            },
        isSpecOpen = u436,
        onCloseSpec = v6,
        data = {options = v12},
        selectedId = a1.selectedId,
        isDisabled = a1.isDisabled,
        LayoutOrder = a1.LayoutOrder,
        label = title,
        title = v2.title,
        unavailableText = v2.unavailable,
        isOpen = u434,
        onOpen = v7,
        onClose = v9,
        onSelect = v8,
        focusRootRef = v11,
        hasCloseAffordance = v10 ~= Responsive.Input.Directional,
    }
end
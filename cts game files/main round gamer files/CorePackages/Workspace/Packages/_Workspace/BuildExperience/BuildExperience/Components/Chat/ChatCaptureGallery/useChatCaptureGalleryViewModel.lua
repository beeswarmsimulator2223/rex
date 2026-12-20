-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCaptureGallery.useChatCaptureGalleryViewModel
-- Decompile time: 7.35 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.ChatCaptureGalleryView)
require(script.Parent.ChatCaptureToolbarIllustration)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled = require(BuildExperience.Flags.FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled)
local Display = if not FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled then
    nil
else
    require(Parent.Display)
local useLocalization = Localization.Hooks.useLocalization

local function cloneCaptures(a1) -- Line: 29; types: a1: table
    return table.clone(a1)
end

local function getToolbarLayout(a1, a2) -- Line: 34; types: a2: userdata
    if a1 ~= nil and a1 ~= Enum.DisplaySize.Small then
        return "floating"
    end

    if a2.Y < a2.X then
        return "sideRail"
    end

    return "bottomBar"
end

return function(a1)
    -- Line: 44
    -- upvalues: SignalsReact (val), React (val), cloneCaptures (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled (val), Display (val)
    -- types: a1: table
    local v1
    local u5 = SignalsReact.useSignalState(a1.captureSource.getCaptures)
    local v2 = SignalsReact.useSignalState(a1.captureSource.getIsFinished)
    local v3 = {u5}
    local v4 = React.useMemo(
        function() -- Line: 47; upvalues: u5 (val)
            local v1 = {}

            for i, j in u5 do
                if j.CaptureType == Enum.CaptureType.Screenshot then
                    table.insert(v1, j)
                end
            end

            return v1
        end,
        v3
    )
    local u20, u21 = React.useState(function() -- Line: 56; upvalues: cloneCaptures (upval), a1 (val)
        return cloneCaptures(a1.initialCaptures)
    end)
    local u25 = React.useRef(a1.isOpen)
    local v5 = useLocalization({
        add = LocalizationStrings.CHAT_CAPTURE_GALLERY_ADD,
        empty = LocalizationStrings.CHAT_CAPTURE_GALLERY_EMPTY,
        selectionCount = {
            LocalizationStrings.CHAT_CAPTURE_GALLERY_SELECTION_COUNT,
            SELECTED_COUNT = #u20,
            MAX_SELECTIONS = a1.maxSelections,
        },
        showMore = LocalizationStrings.CHAT_CAPTURE_GALLERY_SHOW_MORE,
        title = LocalizationStrings.CHAT_CAPTURE_GALLERY_TITLE,
    })
    local useEffect = React.useEffect
    local v6 = {a1.isOpen, a1.initialCaptures}

    useEffect(
        function() -- Line: 72; upvalues: a1 (val), u25 (val), u21 (val), cloneCaptures (upval)
            if a1.isOpen and not u25.current then
                u21(cloneCaptures(a1.initialCaptures))
            end

            u25.current = a1.isOpen
        end,
        v6
    )

    v6 = {u20}
    local v7 = React.useCallback(
        function(a1) -- Line: 79; upvalues: u20 (val)
            return table.find(u20, a1) ~= nil
        end,
        v6
    )
    local useCallback_2 = React.useCallback
    local v8 = {a1.maxSelections}
    local v9 = useCallback_2(
        function(a1_2) -- Line: 83; upvalues: u21 (val), a1 (val)
            u21(function(a1_3) -- Line: 84; upvalues: a1_2 (val), a1 (upval)
                local v1
                local v2 = table.find(a1_3, a1_2)

                if v2 ~= nil then
                    v1 = table.clone(a1_3)
                    table.remove(v1, v2)

                    return v1
                end

                v1 = #a1_3

                if a1.maxSelections <= v1 then
                    return a1_3
                end

                v1 = table.clone(a1_3)
                table.insert(v1, a1_2)

                return v1
            end)
        end,
        v8
    )
    local useCallback_3 = React.useCallback
    local v10 = {a1.onConfirm, u20}
    v6 = useCallback_3(
        function() -- Line: 100; upvalues: a1 (val), u20 (val)
            a1.onConfirm(u20)
        end,
        v10
    )
    v8 = nil

    if FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled then
        v10 = Display.GetDisplayStore(false)
        v1 = SignalsReact.useSignalState(v10.getDisplaySize)
        local v11 = SignalsReact.useSignalState(v10.getViewportSize)
        local v12 = useLocalization({
            description = LocalizationStrings.CHAT_CAPTURE_GALLERY_EMPTY_DESCRIPTION,
            dismiss = LocalizationStrings.CHAT_CAPTURE_GALLERY_EMPTY_DISMISS,
            step1 = LocalizationStrings.CHAT_CAPTURE_GALLERY_HOW_TO_STEP_1,
            step2 = LocalizationStrings.CHAT_CAPTURE_GALLERY_HOW_TO_STEP_2,
            step3 = LocalizationStrings.CHAT_CAPTURE_GALLERY_HOW_TO_STEP_3,
        })
        local v13 = {descriptionText = v12.description, dismissText = v12.dismiss}
        v13.howToSteps = {v12.step1, v12.step2, v12.step3}
        v13.isShown = v2 and #v4 == 0
        v13.toolbarLayout = if v1 == nil or v1 == Enum.DisplaySize.Small then
            if not (v11.Y < v11.X) then "bottomBar" else "sideRail"
        else
            "floating"
        v8 = v13
    end

    v10 = {
        addText = v5.add,
        captures = v4,
        education = v8,
        emptyText = v5.empty,
        isFinished = v2,
    }
    v1 = false

    if #u5 == 0 then
        v1 = not v2
    end

    v10.isLoading = v1
    v10.isOpen = a1.isOpen
    v10.maxSelections = a1.maxSelections
    v10.selectedCount = #u20
    v10.selectionCountText = v5.selectionCount
    v10.showMoreText = v5.showMore
    v10.titleText = v5.title
    v10.isSelected = v7
    v10.onCaptureToggled = v9
    v10.onClose = a1.onClose
    v10.onConfirm = v6
    v10.onShowMore = a1.captureSource.fetchMore
    v10.shouldProgressivelyLoad = a1.shouldProgressivelyLoad

    return v10
end
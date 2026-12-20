-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.mountChatSheet
-- Decompile time: 34.43 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagBuildExperienceInGameShell = SharedFlags.FFlagBuildExperienceInGameShell
local u21 = SharedFlags.FFlagBuildExperienceInstanceSelection and FFlagBuildExperienceInGameShell
local isImageAttachmentSupported = if not SharedFlags.FFlagBuildExperienceInGameCaptureToChat then
    nil
else
    require(BuildExperience.utils.isImageAttachmentSupported)
local FFlagBuildExperienceInGameCaptureToChat = SharedFlags.FFlagBuildExperienceInGameCaptureToChat

if FFlagBuildExperienceInGameCaptureToChat then
    FFlagBuildExperienceInGameCaptureToChat = isImageAttachmentSupported()
end

local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceLibraryAppTheme = SharedFlags.FFlagBuildExperienceLibraryAppTheme
local Display = if not FFlagBuildExperienceInGameShell then nil else require(Parent.Display)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = if not FFlagBuildExperienceInGameShell then nil else require(Parent.SignalsReact)
local BuildExperienceCompositionStyleSheet = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)

require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)

local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local ChatSheet = require(BuildExperience.Components.ChatSheet.ChatSheet)
local InGameBuildShell = if not FFlagBuildExperienceInGameShell then
    nil
else
    require(BuildExperience.Components.ChatSheet.InGameBuildShell)
local InstanceSelectionProtocol = if not u21 then
    nil
else
    require(BuildExperience.Components.ChatSheet.InstanceSelectionProtocol)
local LibraryTypes = if not u21 then
    nil
else
    require(BuildExperience.Components.Library.LibraryTypes)
local clientDataModelCollector = if not u21 then
    nil
else
    require(BuildExperience.Chat.clientDataModelCollector)
local useCaptureToChat = require(BuildExperience.Components.ChatSheet.useCaptureToChat)
local GetAssistantBuildStore = if not FFlagBuildExperienceInGameShell then
    nil
else
    require(BuildExperience.Stores.GetAssistantBuildStore)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local LibraryThemeProvider = require(BuildExperience.Components.Library.LibraryThemeProvider)
local teamCreateUtils = require(Parent.BuildExperiencePlaytestLaunch.teamCreateUtils)
local trackBuildOpenSafetyService = require(BuildExperience.utils.trackBuildOpenSafetyService)
local FFlagReportBuildUIVisibility = require(BuildExperience.Flags.FFlagReportBuildUIVisibility)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local isDictationSupported = require(BuildExperience.utils.isDictationSupported)
local FFlagBuildExperiencePlaytestAppTheme = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestAppTheme)
local clientLogsCollector = require(BuildExperience.Chat.clientLogsCollector)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local LocalizationProvider = Localization.LocalizationProvider
local AppInteractionFeedbackProvider = require(Parent.RobloxAppInteractionFeedbackConfig).AppInteractionFeedbackProvider

local function createAppLocalization(a1) -- Line: 59; upvalues: Parent (val); types: a1: string
    return require(Parent.InExperienceLocales).Localization.new(a1)
end

local v1 = game:DefineFastInt("FIntInGameBuildChatSheetSnapPoint", 50)
local u205 = {}
u205[1] = v1 / 100
local u207 = {}
u207[1] = v1 / 100
u207[2] = 1

local function beginInstanceSelection(a1, a2)
    -- Line: 78
    -- upvalues: InstanceSelectionProtocol (val), GetPlayButtonStore (val), clientDataModelCollector (val)
    -- upvalues: LibraryTypes (val)
    -- types: a1: boolean?, a2: boolean?
    return InstanceSelectionProtocol.beginSelection(function(a1_2)
        -- Line: 79
        -- upvalues: a2 (val), GetPlayButtonStore (upval), clientDataModelCollector (upval), LibraryTypes (upval)
        -- upvalues: a1 (val)
        if a1_2.status == "selected" and a1_2.path ~= nil and a1_2.className ~= nil then
            local v1 = clientDataModelCollector.resolveInstancePath(a1_2.path, a1_2.className)

            if v1 == nil then
                if a2 == true then
                    GetPlayButtonStore().setIsActive(true)
                end

                return
            end

            local v2 = GetPlayButtonStore()
            v2.setPendingResourceAttachment(
                LibraryTypes.toResourceAttachment({
                    path = v1,
                    displayName = a1_2.displayName or v1,
                    className = a1_2.className,
                })
            )

            if a1 ~= false then
                v2.setIsActive(true)
            end

            return
        end

        if a2 == true then
            GetPlayButtonStore().setIsActive(true)
        end
    end)
end

local function ComposerPreviewShell(a1)
    -- Line: 119
    -- upvalues: GetPlayButtonStore (val), SignalsReact (val), React (val), Localization (val)
    -- upvalues: LocalizationStrings (val)
    -- types: a1: table
    local v1 = GetPlayButtonStore()
    local v2 = SignalsReact.useSignalState(v1.getComposerDraftText)
    local v3 = SignalsReact.useSignalState(v1.getComposerAttachmentCount)
    local u14 = SignalsReact.useSignalState(v1.getPromptQueue)
    local onEditQueued = a1.onEditQueued
    local v4 = {u14, onEditQueued}
    local v5 = React.useMemo(
        function() -- Line: 132; upvalues: u14 (val), onEditQueued (val)
            if u14 == nil then
                return nil
            end

            local v1 = table.clone(u14)
            local onEdit = u14.onEdit

            if onEdit ~= nil and onEditQueued ~= nil then
                function v1.onEdit(a1) -- Line: 139; upvalues: onEdit (val), onEditQueued (upval); types: a1: string
                    onEdit(a1)
                    onEditQueued()
                end
            end

            return v1
        end,
        v4
    )
    local v6 = Localization.Hooks.useLocalization({
        attachmentCount = if v3 ~= 1 then
            {LocalizationStrings.CHAT_COMPOSER_ATTACHMENT_COUNT, count = v3}
        else
            LocalizationStrings.CHAT_COMPOSER_ATTACHMENT_COUNT_SINGULAR,
        placeholder = LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER,
    })

    return a1.renderShell(
        if not a1.isLibraryMode then
            {
                draftText = v2,
                attachmentCount = v3,
                attachmentCountText = v6.attachmentCount,
                placeholder = v6.placeholder,
                promptQueue = v5,
            }
        else
            nil
    )
end

local function ConnectedChatSheet(a1)
    -- Line: 163
    -- upvalues: GetPlayButtonStore (val), FFlagBuildExperienceInGameCaptureToChat (val), useCaptureToChat (val)
    -- upvalues: teamCreateUtils (val), BuildModeLaunch (val), FFlagReportBuildUIVisibility (val)
    -- upvalues: trackBuildOpenSafetyService (val), React (val), FFlagBuildExperienceComposerDictation (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), u21 (val), InstanceSelectionProtocol (val)
    -- upvalues: clientDataModelCollector (val), LibraryTypes (val), isDictationSupported (val), BuildExperience (val)
    -- upvalues: ChatSheet (val), u205 (val), u207 (val), FFlagBuildExperienceInGameShell (val)
    -- upvalues: GetAssistantBuildStore (val), Display (val), SignalsReact (val), InGameBuildShell (val)
    -- upvalues: FFlagBuildExperienceLibraryAppTheme (val), FFlagBuildExperiencePlaytestAppTheme (val)
    -- upvalues: beginInstanceSelection (val), ComposerPreviewShell (val)
    -- types: a1: table
    local u2 = GetPlayButtonStore()
    local u4 = u2.useIsActive()
    local u11 = nil

    if FFlagBuildExperienceInGameCaptureToChat then
        u11 = useCaptureToChat(
            function() -- Line: 169; upvalues: u2 (val)
                u2.setIsActive(true)
            end,
            a1.takeCapture
        )
    end

    local u14 = teamCreateUtils.isViewer()
    local v1 = {isNewGameTarget = false, universeId = game.GameId, placeId = game.PlaceId}
    local v2 = u2.useResumeTarget()
    local sessionId = if not v2 then nil else v2.sessionId

    if u14 and v2 == nil then
        sessionId = BuildModeLaunch:getChatSessionId(game.PlaceId)
    end

    if FFlagReportBuildUIVisibility then
        trackBuildOpenSafetyService(u4)
    end

    local v3 = {u2}
    local v4 = React.useCallback(
        function() -- Line: 189; upvalues: u2 (val), FFlagBuildExperienceComposerDictation (upval)
            u2.setIsActive(false)

            if FFlagBuildExperienceComposerDictation then
                u2.setIsDictationRequested(false)
            end
        end,
        v3
    )
    local v5 = false
    local u68 = nil
    local v6 = nil
    local u73 = nil

    if FFlagBuildExperienceInGameShellComposer then
        local v7, u59 = React.useState(false)
        local v8 = {u4}

        React.useEffect(
            function() -- Line: 202; upvalues: u4 (val), u59 (val)
                if not u4 then
                    u59(false)
                end
            end,
            v8
        )

        v5 = v7

        function u68() -- Line: 208; upvalues: u59 (val), u2 (val)
            u59(true)
            u2.setIsActive(true)
        end

        if u21 and not u14 then
            function v6()
                -- Line: 213
                -- upvalues: u2 (val), InstanceSelectionProtocol (upval), GetPlayButtonStore (upval)
                -- upvalues: clientDataModelCollector (upval), LibraryTypes (upval)
                u2.setIsActive(false)

                local beginSelection = InstanceSelectionProtocol.beginSelection
                local u6 = true
                local u7 = true

                if not beginSelection(function(a1)
                    -- Line: 79
                    -- upvalues: u6 (val), GetPlayButtonStore (upval), clientDataModelCollector (upval)
                    -- upvalues: LibraryTypes (upval), u7 (val)
                    if a1.status == "selected" then
                        if a1.path ~= nil then
                            if a1.className ~= nil then
                                local v1 = clientDataModelCollector.resolveInstancePath(a1.path, a1.className)

                                if v1 ~= nil then
                                    local v2 = GetPlayButtonStore()
                                    v2.setPendingResourceAttachment(
                                        LibraryTypes.toResourceAttachment({
                                            path = v1,
                                            displayName = a1.displayName or v1,
                                            className = a1.className,
                                        })
                                    )

                                    if u7 ~= false then
                                        v2.setIsActive(true)
                                    end

                                    return
                                else
                                    if u6 == true then
                                        GetPlayButtonStore().setIsActive(true)
                                    end

                                    return
                                end
                            end
                        end
                    end

                    if u6 == true then
                        GetPlayButtonStore().setIsActive(true)
                    end
                end) then
                    u2.setIsActive(true)
                end
            end

            function u73()
                -- Line: 219
                -- upvalues: InstanceSelectionProtocol (upval), GetPlayButtonStore (upval)
                -- upvalues: clientDataModelCollector (upval), LibraryTypes (upval)
                local beginSelection = InstanceSelectionProtocol.beginSelection
                local u2 = false
                local u3 = false

                beginSelection(function(a1)
                    -- Line: 79
                    -- upvalues: u2 (val), GetPlayButtonStore (upval), clientDataModelCollector (upval)
                    -- upvalues: LibraryTypes (upval), u3 (val)
                    if a1.status == "selected" and a1.path ~= nil and a1.className ~= nil then
                        local v1 = clientDataModelCollector.resolveInstancePath(a1.path, a1.className)

                        if v1 == nil then
                            if u2 == true then
                                GetPlayButtonStore().setIsActive(true)
                            end

                            return
                        end

                        local v2 = GetPlayButtonStore()
                        v2.setPendingResourceAttachment(
                            LibraryTypes.toResourceAttachment({
                                path = v1,
                                displayName = a1.displayName or v1,
                                className = a1.className,
                            })
                        )

                        if u3 ~= false then
                            v2.setIsActive(true)
                        end

                        return
                    end

                    if u2 == true then
                        GetPlayButtonStore().setIsActive(true)
                    end
                end)
            end
        end
    end

    local u80 = nil

    if FFlagBuildExperienceComposerDictation
        and FFlagBuildExperienceInGameShellComposer
        and not u14
        and isDictationSupported() then
        function u80() -- Line: 228; upvalues: u2 (val)
            u2.setIsDictationRequested(true)
            u2.setIsActive(true)
        end
    end

    local createElement = React.createElement
    local v9 = {defaultSnapPointIndex = 1, isOpen = u4, onClose = v4}
    v9.snapPoints = if not u14 then u207 else u205
    v9.topBarPillMenuTarget = if not u4 then nil else if u14 then nil else v1
    v9.universeId = if not v2 then nil else v2.universeId
    v9.placeId = if not v2 then nil else v2.placeId
    v9.sessionId = sessionId
    v9.captureToAttach = if u11 == nil then nil else u11.captureToAttach
    v9.onCaptureAttached = if u11 == nil then nil else u11.onCaptureAttached
    v9.onComposerTextChanged = if not FFlagBuildExperienceInGameShellComposer then
        nil
    else
        u2.setComposerDraftText
    v9.onComposerAttachmentCountChanged = if not FFlagBuildExperienceInGameShellComposer then
        nil
    else
        u2.setComposerAttachmentCount
    v9.onPromptQueueChanged = if not FFlagBuildExperienceInGameShellComposer then nil else u2.setPromptQueue
    v9.autoFocusComposer = if not FFlagBuildExperienceInGameShellComposer then nil else v5
    v9.onComposerSelectionActivated = v6
    v9.onComposerCaptureActivated = if not FFlagBuildExperienceInGameShellComposer then
        nil
    else
        if u11 == nil then nil else if u14 then nil else u11.onAutoAttachCaptureActivated
    local v10 = createElement(if not u14 then ChatSheet else require(BuildExperience.Components.Library.LibraryChatSheet), v9)

    if not FFlagBuildExperienceInGameShell then
        return v10
    end

    local v11 = GetAssistantBuildStore()
    local u281 = Display.GetDisplayStore(false)
    local u285 = SignalsReact.useSignalState(v11.getIsOverlayVisible)
    local v12 = {u281}
    local u291 = React.useCallback(
        function(a1, a2, a3) -- Line: 268; upvalues: u281 (val); types: a1: number, a2: number, a3: number
            u281.setGuiInset(function(a1_2) -- Line: 269; upvalues: a1 (val), a2 (val), a3 (val)
                return {left = a1, top = a1_2.top, right = a2, bottom = a3}
            end)
        end,
        v12
    )

    local function renderShell(a1)
        -- Line: 279
        -- upvalues: React (upval), InGameBuildShell (upval), u285 (val), u14 (val)
        -- upvalues: FFlagBuildExperienceLibraryAppTheme (upval), FFlagBuildExperiencePlaytestAppTheme (upval), u2 (val)
        -- upvalues: u68 (ref), FFlagBuildExperienceInGameShellComposer (upval), u11 (ref), u73 (ref), u80 (ref)
        -- upvalues: u291 (val), u21 (upval), beginInstanceSelection (upval)
        -- types: a1: table?
        local createElement = React.createElement
        local v1 = InGameBuildShell
        local v2 = {composer = a1, isVisible = u285, isLibraryMode = u14}
        v2.keepToolbarDark = if not FFlagBuildExperienceLibraryAppTheme then
            if not FFlagBuildExperiencePlaytestAppTheme then nil else if u14 then nil else true
        else
            if u14 then
                true
            else
                if not FFlagBuildExperiencePlaytestAppTheme then nil else if u14 then nil else true

        function v2.onActivated() -- Line: 288; upvalues: u2 (upval)
            u2.setIsActive(true)
        end

        v2.onComposerActivated = u68
        v2.onComposerCaptureActivated = if not FFlagBuildExperienceInGameShellComposer then
            nil
        else
            if u11 == nil then nil else u11.onAutoAttachCaptureActivated
        v2.onComposerSelectionActivated = u73
        v2.onComposerDictationActivated = u80
        v2.onCaptureActivated = if u11 == nil then nil else u11.onCaptureActivated
        v2.onInsetsChanged = u291
        v2.onSelectionActivated = if not u21 then nil else if u14 then nil else beginInstanceSelection

        return createElement(v1, v2)
    end

    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v13 = {ChatSheet = v10}
    local v14 = if not FFlagBuildExperienceInGameShellComposer then
        renderShell(nil)
    else
        React.createElement(
            ComposerPreviewShell,
            {isLibraryMode = u14, onEditQueued = u68, renderShell = renderShell}
        )
    v13.Shell = v14

    return (createElement_2(Fragment, nil, v13))
end

local u292 = RoactUtils.Components.createLazyComponent(function() -- Line: 317; upvalues: ConnectedChatSheet (val)
    return ConnectedChatSheet
end)

return function(a1)
    -- Line: 321
    -- upvalues: clientLogsCollector (val), FFlagBuildExperienceInGameShell (val), CoreGui (val), ReactRoblox (val)
    -- upvalues: LocalizationService (val), Parent (val), React (val), BuildExperienceCompositionStyleSheet (val)
    -- upvalues: u292 (val), teamCreateUtils (val), FFlagBuildExperiencePlaytestAppTheme (val)
    -- upvalues: LibraryThemeProvider (val), Foundation (val), AppInteractionFeedbackProvider (val)
    -- upvalues: LocalizationProvider (val)
    -- types: a1: table?
    clientLogsCollector.startServerLogCollection()

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BuildExperienceChatSheet"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false

    if FFlagBuildExperienceInGameShell then
        ScreenGui.ClipToDeviceSafeArea = false
        ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    end

    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui
    ScreenGui.DisplayOrder = 9
    local v1 = ReactRoblox.createRoot(ScreenGui)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local v2 = require(Parent.InExperienceLocales).Localization.new(RobloxLocaleId)
    local v3 = {
        CompositionStyleSheet = React.createElement(BuildExperienceCompositionStyleSheet),
        Sheet = React.createElement(u292, a1),
    }

    v1:render(
        (React.createElement(
            LocalizationProvider,
            {localization = v2},
            {
                ChatSheet = React.createElement(
                    AppInteractionFeedbackProvider,
                    nil,
                    {
                        FoundationProvider = if teamCreateUtils.isViewer() then
                            React.createElement(
                                LibraryThemeProvider,
                                {displayOrder = 9},
                                v3
                            )
                        else
                            if not FFlagBuildExperiencePlaytestAppTheme then
                                React.createElement(
                                    Foundation.FoundationProvider,
                                    {
                                        colorMode = Foundation.Enums.ColorMode.Dark,
                                        overlayGui = {DisplayOrder = 9},
                                    },
                                    v3
                                )
                            else
                                React.createElement(
                                    LibraryThemeProvider,
                                    {displayOrder = 9},
                                    v3
                                ),
                    }
                ),
            }
        ))
    )

    return v1
end
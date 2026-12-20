-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.mountLibrary
-- Decompile time: 114.34 ms

local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local LocalizationService = game:GetService("LocalizationService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization_2 = require(Parent.Localization)
local LinkingProtocol = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local default = LinkingProtocol.LinkingProtocol.default
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactNavigation = require(Parent.RoactNavigation)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local RobloxAppLocales = require(Parent.RobloxAppLocales)
local BuildExperienceCompositionStyleSheet = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local LibraryThemeProvider = require(BuildExperience.Components.Library.LibraryThemeProvider)
local LibraryLeavingOverlay = require(BuildExperience.Components.Library.LibraryLeavingOverlay)

require(BuildExperience.Components.Library.LibraryDetail.LibraryDetailContainer)

local LibraryExperienceView = require(BuildExperience.Components.Library.LibraryExperienceView)
local LibraryNavigator = require(BuildExperience.Components.Library.LibraryNavigator)
local useLibraryWorldCutoutViewModel = require(BuildExperience.Components.Library.LibraryWorldCutout.useLibraryWorldCutoutViewModel)
local getAndroidBackSignal = require(BuildExperience.utils.getAndroidBackSignal)
local bindLibraryBackInput = require(BuildExperience.utils.bindLibraryBackInput)
local leaveExperience = require(BuildExperience.utils.leaveExperience)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)

require(BuildExperience.Components.Library.LibraryCategories)

local createBuildLibraryStore = require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
local useLibraryStrings = require(BuildExperience.Components.Library.useLibraryStrings)
local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)

require(BuildExperience.Stores.GetLibraryStore.createLibraryStore)

local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local createViewerWorldPicker = require(BuildExperience.createViewerWorldPicker)
local getDefaultWorldFocus = require(BuildExperience.Components.Library.LibraryWorldCutout.getDefaultWorldFocus)
local getModelBox = require(BuildExperience.Components.Library.LibraryWorldCutout.getModelBox)
local FIntBuildExperienceLibrarySelectAllMax = require(BuildExperience.Flags.FIntBuildExperienceLibrarySelectAllMax)
local getLibraryMatches = require(BuildExperience.Components.Library.getLibraryMatches)
local LocalizationProvider = Localization_2.LocalizationProvider
local Localization = RobloxAppLocales.Localization
local LibraryTypes = require(BuildExperience.Components.Library.LibraryTypes)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceWorldJoystick = require(Parent.SharedFlags).FFlagBuildExperienceWorldJoystick
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)

require(BuildExperience.Components.Chat.createComposerDictationTelemetry)

local useDictationTelemetryGranularity = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local u212 = {}
local u213 = nil

local function requestModelFocus(a1, a2) -- Line: 74; types: a1: userdata, a2: table
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
    a2.requestFocus(BoundingBox.Position, BoundingBox_2.Magnitude / 2, a1)
end

local function outlineModel(a1, a2)
    -- Line: 79
    -- upvalues: u212 (val), CoreGui (val)
    -- types: a1: string, a2: userdata
    local v1 = u212[a1]

    if v1 ~= nil then
        v1:Destroy()
    end

    local Highlight = Instance.new("Highlight")
    Highlight.Name = "BuildLibraryFocusHighlight"
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.OutlineColor = Color3.fromRGB(0, 200, 255)
    Highlight.FillColor = Color3.fromRGB(0, 170, 255)
    Highlight.FillTransparency = 0.75
    Highlight.Adornee = a2
    Highlight.Parent = CoreGui
    u212[a1] = Highlight
end

local function removeOutline(a1) -- Line: 95; upvalues: u212 (val); types: a1: string
    local v1 = u212[a1]

    if v1 ~= nil then
        v1:Destroy()

        u212[a1] = nil
    end
end

local function clearOutlines() -- Line: 103; upvalues: u212 (val)
    for i, j in u212 do
        j:Destroy()
    end

    table.clear(u212)
end

local function requestModelsFocus(a1, a2) -- Line: 111; upvalues: getModelBox (val); types: a1: table, a2: table
    local v1
    local minimum = nil
    local maximum = nil
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = getModelBox(j)

        if v1 ~= nil then
            minimum = if minimum ~= nil then minimum:Min(v1.minimum) else v1.minimum
            maximum = if maximum ~= nil then maximum:Max(v1.maximum) else v1.maximum
        end
    end

    if minimum ~= nil and maximum ~= nil then
        a2.requestFocus((minimum + maximum) / 2, (maximum - minimum).Magnitude / 2)
    end
end

local function requestWorldFocus(a1, a2, a3)
    -- Line: 126
    -- upvalues: getDefaultWorldFocus (val)
    -- types: a1: table, a2: table, a3: userdata?
    local v1 = getDefaultWorldFocus(a1, a3)

    if v1 ~= nil then
        a2.requestFocus(v1.position, v1.radius)
    end
end

local function limitSelectAll(a1, a2)
    -- Line: 135
    -- upvalues: FIntBuildExperienceLibrarySelectAllMax (val)
    -- types: a1: table, a2: table
    local v1 = math.max(1, FIntBuildExperienceLibrarySelectAllMax)

    if #a1 <= v1 then
        return a1, a2.selectAll
    end

    local v2 = string.gsub(a2.selectFirst, "{count}", (tostring(v1)))

    return (table.move(
        a1,
        1,
        v1,
        1,
        {}
    )), v2
end

local function getWorkspace(a1) -- Line: 147
    local success, err = pcall(function() -- Line: 148; upvalues: a1 (val)
        return a1:GetService("Workspace")
    end)

    if success and typeof(err) == "Instance" and err:IsA("Workspace") then
        return err
    end

    return nil
end

local function useLibraryDictationGranularity(a1, a2, a3)
    -- Line: 157
    -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: useDictationTelemetryGranularity (val)
    -- types: a3: string?
    if not FFlagBuildExperienceComposerDictation and not FFlagBuildChatAttachmentTelemetry then
        return nil
    end

    return useDictationTelemetryGranularity(a1.GameId, a1.PlaceId, (if a2 == nil then nil else a2.currentSessionId) or a3)
end

local function addDictationOptions(a1, a2)
    -- Line: 172
    -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildChatAttachmentTelemetry (val)
    -- types: a2: function?
    if FFlagBuildExperienceComposerDictation or FFlagBuildChatAttachmentTelemetry then
        a1.dictationSurface = "library_detail"
        a1.getDictationTelemetryGranularity = a2
    end
end

local function ConnectedLibrary(a1)
    -- Line: 182
    -- upvalues: GetLibraryStore (val), React (val), u212 (val), useLibraryStrings (val), SignalsReact (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: useDictationTelemetryGranularity (val), useLibraryWorldCutoutViewModel (val)
    -- upvalues: sendBuildExperienceEvent (val), RoactNavigation (val), Signals (val), GetPlayButtonStore (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), getDefaultWorldFocus (val), RunService (val), LibraryTypes (val)
    -- upvalues: outlineModel (val), requestModelsFocus (val), createViewerWorldPicker (val), HttpService (val)
    -- upvalues: default (val), DeepLinkSource (val), leaveExperience (val), getAndroidBackSignal (val)
    -- upvalues: bindLibraryBackInput (val), FFlagBuildExperiencePromptQueue (val), getLibraryMatches (val)
    -- upvalues: limitSelectAll (val), LibraryNavigator (val), FocusNavigationUtils (val), LibraryExperienceView (val)
    -- upvalues: LibraryLeavingOverlay (val), Foundation (val)
    -- types: a1: table
    local params_2, u1009, u523
    local u2 = GetLibraryStore()
    local u7 = React.useRef(os.clock())
    local u11 = React.useRef(false)
    local useCallback = React.useCallback
    local v1 = {a1.dataModel, a1.eventSessionId}
    local u18 = useCallback(
        function() -- Line: 192; upvalues: a1 (val)
            return {
                universeId = a1.dataModel.GameId,
                placeId = a1.dataModel.PlaceId,
                conversationId = a1.eventSessionId,
            }
        end,
        v1
    )
    local u22 = React.useRef({})

    local function getSelectionPaths(a1) -- Line: 202; upvalues: u22 (val); types: a1: string?
        local v1 = {}

        for i, j in u22.current do
            if j.path ~= a1 then
                table.insert(v1, j.path)
            end
        end

        return v1
    end

    local function deselect(a1) -- Line: 211; upvalues: u22 (val), u212 (upval); types: a1: string
        local v1 = {}

        for i, j in u22.current do
            if j.path ~= a1 then
                table.insert(v1, j)
            end
        end

        u22.current = v1
        local v2 = u212[a1]

        if v2 ~= nil then
            v2:Destroy()

            u212[a1] = nil
        end
    end

    local v2 = useLibraryStrings()
    local u28 = u2.useIsOpen()
    local u32 = SignalsReact.useSignalState(u2.getChatComposerState)
    local dataModel = a1.dataModel
    local sessionId = a1.sessionId
    local v3 = if FFlagBuildExperienceComposerDictation or FFlagBuildChatAttachmentTelemetry then
        useDictationTelemetryGranularity(dataModel.GameId, dataModel.PlaceId, (if u32 == nil then nil else u32.currentSessionId) or sessionId)
    else
        nil
    local onAddResource = if u32 == nil then nil else u32.onAddResource
    local onRemoveResourceByPath = if u32 == nil then nil else u32.onRemoveResourceByPath
    local v4 = {onAddResource or false, onRemoveResourceByPath or false, u2}
    local u86 = React.useMemo(
        function()
            -- Line: 228
            -- upvalues: onAddResource (val), onRemoveResourceByPath (val), getSelectionPaths (val), deselect (val)
            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u2 (val)
            if onAddResource ~= nil and onRemoveResourceByPath ~= nil then
                return {
                    onAddResource = function(a1, a2)
                        -- Line: 231
                        -- upvalues: getSelectionPaths (upval), deselect (upval), onRemoveResourceByPath (upval)
                        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), onAddResource (upval)
                        for i, j in (getSelectionPaths(a1.path)) do
                            deselect(j)
                            onRemoveResourceByPath(j)
                        end

                        if FFlagBuildChatAttachmentTelemetry then
                            return (onAddResource(a1, "library_detail", a2))
                        end

                        return (onAddResource(a1))
                    end,
                    onRemoveResource = if not FFlagBuildChatAttachmentTelemetry then
                        function(a1) -- Line: 245; upvalues: onRemoveResourceByPath (upval)
                            onRemoveResourceByPath(a1.path)
                        end
                    else
                        function(a1) -- Line: 242; upvalues: onRemoveResourceByPath (upval)
                            return onRemoveResourceByPath(a1.path)
                        end,
                }
            end

            return {
                onAddResource = function(a1) -- Line: 250; upvalues: u2 (upval)
                    u2.requestAddToChat(a1)
                    return true
                end,
                onRemoveResource = u2.requestRemoveFromChat,
            }
        end,
        v4
    )
    local u90, u91 = React.useState({routeName = "Browser"})
    local itemId = if u90.routeName ~= "Detail" then nil else u90.params.itemId
    local itemKind = if itemId == nil then "Model" else u90.params.itemKind
    local params = if u90.routeName == "Category" then
        u90.params
    else
        if u90.routeName ~= "Search" then
            nil
        else
            if u90.params.itemKind == nil then nil else u90.params
    local useMemo_2 = React.useMemo
    local v5 = {a1.dataModel}
    local u124 = useMemo_2(
        function() -- Line: 266; upvalues: a1 (val)
            local dataModel = a1.dataModel
            local success, err = pcall(function() -- Line: 148; upvalues: dataModel (val)
                return dataModel:GetService("Workspace")
            end)

            if success and typeof(err) == "Instance" and err:IsA("Workspace") then
                return err
            end

            return nil
        end,
        v5
    )
    local u129 = SignalsReact.useSignalState(a1.library.getItems)
    local useMemo_3 = React.useMemo
    local v6 = {u124, u129, a1.dataModel}
    local u137 = useMemo_3(
        function() -- Line: 271; upvalues: u124 (val), a1 (val), u129 (val)
            local model
            local v1 = {}

            if u124 == nil then
                return v1
            end

            local Players = a1.dataModel:GetService("Players")

            for i, j in u129 do
                model = j.model

                if model ~= nil
                    and model:IsDescendantOf(u124)
                    and Players:GetPlayerFromCharacter(model) == nil then
                    table.insert(v1, model)
                end
            end

            return v1
        end,
        v6
    )
    local u141 = #u137 > 0
    local u175 = useLibraryWorldCutoutViewModel({
        isAvailable = u141,
        isHome = u90.routeName == "Browser",
        isOpen = u28,
        onViewportRectChanged = u2.setWorldViewportRect,
        onTransitioningChanged = u2.setWorldCutoutTransitioning,
    })
    local useEffect = React.useEffect
    local v7 = {}
    local library_2 = a1.library
    local routeName = u90.routeName
    local folderId = if params == nil then false else params.folderId or params.itemKind
    v7[1] = library_2
    v7[2] = u18
    v7[3] = u28
    v7[4] = routeName
    v7[5] = itemId or false
    v7[6] = itemKind
    v7[7] = folderId

    useEffect(
        function()
            -- Line: 298
            -- upvalues: itemId (val), a1 (val), sendBuildExperienceEvent (upval), u18 (val), u28 (val), u90 (val)
            -- upvalues: itemKind (val), params (val)
            local v1 = if itemId == nil then nil else a1.library.getItem(false, itemId)
            local v2 = sendBuildExperienceEvent
            local v3 = u18()
            local v4 = {phase = "viewed", surface = if not u28 then "World" else u90.routeName}
            v4.kind = if itemId == nil then
                if params == nil then "All" else params.itemKind
            else
                itemKind
            v4.scope = if params == nil then
                "Root"
            else
                if params.folderId == nil then "Root" else "Folder"
            v4.hasDescription = if v1 == nil then nil else tostring(v1.description ~= nil)
            v4.location = if v1 == nil then nil else v1.rootName

            v2("LIBRARY_IMPRESSION", v3, v4)
        end,
        v7
    )

    local u233 = React.useRef(nil)
    local v8 = React.useCallback(
        function(a1) -- Line: 323; upvalues: u233 (val)
            u233.current = a1
            return function() -- Line: 325; upvalues: u233 (upval)
                u233.current = nil
            end
        end,
        {}
    )
    v7 = React.useCallback(
        function(a1, a2) -- Line: 329; upvalues: u91 (val)
            u91(a2.routes[a2.index])
        end,
        {}
    )
    local v9, u256 = React.useState("")
    local u260 = React.useRef(nil)
    local v10 = {u18, u90, params or false}
    local u271 = React.useCallback(
        function(a1)
            -- Line: 334
            -- upvalues: u256 (val), u233 (val), u90 (val), RoactNavigation (upval), params (val), u260 (val)
            -- upvalues: sendBuildExperienceEvent (upval), u18 (val)
            -- types: a1: string
            u256(a1)

            local current = u233.current

            if current ~= nil then
                local ReducedMotion = UserSettings():GetService("UserGameSettings").ReducedMotion

                if a1 == "" then
                    if a1 == "" and u90.routeName == "Search" then
                        current(
                            RoactNavigation.StackActions.pop({immediate = ReducedMotion})
                        )
                    end
                elseif u90.routeName ~= "Search" then
                    current(
                        RoactNavigation.Actions.navigate({
                            routeName = "Search",
                            key = "LibrarySearch",
                            params = params or {},
                            immediate = ReducedMotion,
                        })
                    )
                elseif a1 == "" and u90.routeName == "Search" then
                    current(
                        RoactNavigation.StackActions.pop({immediate = ReducedMotion})
                    )
                end
            end

            if u260.current ~= nil then
                task.cancel(u260.current)
            end

            u260.current = task.delay(
                0.3,
                function()
                    -- Line: 353
                    -- upvalues: u260 (upval), sendBuildExperienceEvent (upval), u18 (upval), params (upval), a1 (val)
                    u260.current = nil
                    local v1 = sendBuildExperienceEvent
                    local v2 = u18()
                    local v3 = {surface = if params == nil then "Browser" else "Category"}
                    v3.kind = if params == nil then "All" else params.itemKind
                    v3.scope = if params == nil then
                        "Root"
                    else
                        if params.folderId == nil then "Root" else "Folder"
                    v3.hasQuery = tostring(a1 ~= "")

                    v1("LIBRARY_SEARCH", v2, v3)
                end
            )
        end,
        v10
    )
    local useEffect_2 = React.useEffect
    local v11 = {}
    local itemKind_2 = if params == nil then false else params.itemKind
    local v12 = not (params == nil) and params.folderId or false
    v11[1] = itemId or false
    v11[2] = itemKind_2
    v11[3] = v12

    useEffect_2(
        function() -- Line: 364; upvalues: u260 (val)
            return function() -- Line: 365; upvalues: u260 (upval)
                if u260.current ~= nil then
                    task.cancel(u260.current)

                    u260.current = nil
                end
            end
        end,
        v11
    )

    v11 = {u271}
    local v13 = React.useCallback(
        function() -- Line: 378; upvalues: u271 (val)
            u271("")
        end,
        v11
    )
    local library = a1.library
    local u311, u312 = React.useState(false)
    local v14 = {library, u18}
    local u336 = React.useCallback(
        function() -- Line: 383; upvalues: library (val), sendBuildExperienceEvent (upval), u18 (val), u11 (val)
            local success, err = pcall(function() -- Line: 384; upvalues: library (upval)
                library.refresh()
                return nil
            end)

            if not success then
                sendBuildExperienceEvent(
                    "LIBRARY_FETCH_FAILED",
                    u18(),
                    {
                        surface = "Library",
                        reason = "refresh_failed",
                        phase = if not u11.current then "initial" else "refresh",
                    }
                )

                error(err, 0)
            end
        end,
        v14
    )
    local useEffect_3 = React.useEffect
    local v15 = {library, a1.dataModel, u336, u18}

    useEffect_3(
        function()
            -- Line: 397
            -- upvalues: sendBuildExperienceEvent (upval), u18 (val), a1 (val), u336 (val), u312 (val), u11 (val)
            -- upvalues: library (val), u7 (val)
            sendBuildExperienceEvent(
                "LIBRARY_IMPRESSION",
                u18(),
                {phase = "opened", surface = "Library"}
            )

            local dataModel = a1.dataModel

            local function ready()
                -- Line: 400
                -- upvalues: u336 (upval), u312 (upval), u11 (upval), library (upval), sendBuildExperienceEvent (upval)
                -- upvalues: u18 (upval), u7 (upval)
                u336()
                u312(true)

                if not u11.current then
                    local kind
                    u11.current = true
                    local v1 = {Model = 0, Image = 0, Sound = 0, Folder = 0}

                    for i, j in library.getItems(false) do
                        kind = if j.className ~= "Folder" then j.kind else "Folder"
                        v1[kind] = v1[kind] + 1
                    end

                    sendBuildExperienceEvent(
                        "LIBRARY_IMPRESSION",
                        u18(),
                        {
                            phase = "ready",
                            surface = "Library",
                            durationMs = tostring((math.round(((os.clock()) - u7.current) * 1000))),
                            modelCount = tostring(v1.Model),
                            imageCount = tostring(v1.Image),
                            soundCount = tostring(v1.Sound),
                            folderEntryCount = tostring(v1.Folder),
                        }
                    )
                end
            end

            local u13 = dataModel.Loaded:Connect(ready)
            local u22 = dataModel:GetService("Workspace").PersistentLoaded:Connect(ready)

            if dataModel:IsLoaded() then
                ready()
            end

            return function() -- Line: 426; upvalues: u13 (val), u22 (val)
                u13:Disconnect()
                u22:Disconnect()
            end
        end,
        v15
    )

    v15 = {library, itemId or false}
    local u373 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 431; upvalues: Signals (upval), itemId (val), library (val)
                return Signals.createComputed(function(a1) -- Line: 432; upvalues: itemId (upval), library (upval)
                    if itemId == nil then
                        return nil
                    end

                    return library.getItem(a1, itemId)
                end)
            end,
            v15
        ))
    )
    local useCallback_7 = React.useCallback
    local v16 = {u90.routeName, u2, u336}
    local u390 = useCallback_7(
        function()
            -- Line: 441
            -- upvalues: u233 (val), u90 (val), u256 (val), u336 (val), u2 (val), GetPlayButtonStore (upval)
            -- upvalues: RoactNavigation (upval)
            local current = u233.current

            if u90.routeName ~= "Browser" and current ~= nil then
                if u90.routeName ~= "Search" then
                    u336()
                else
                    u256("")
                end

                u2.setIsOpen(true)
                GetPlayButtonStore().setIsActive(false)

                local pop = RoactNavigation.StackActions.pop
                local v1 = {}
                local ReducedMotion = false

                if u90.routeName == "Search" then
                    ReducedMotion = UserSettings():GetService("UserGameSettings").ReducedMotion
                end

                v1.immediate = ReducedMotion
                current(pop(v1))

                return
            end

            u2.setIsOpen(false)
        end,
        v16
    )
    local useCallback_8 = React.useCallback
    local v17 = {u336, u18, u90.routeName}
    local v18 = useCallback_8(
        function(a1, a2, a3, a4)
            -- Line: 461
            -- upvalues: u336 (val), u256 (val), u233 (val), sendBuildExperienceEvent (upval), u18 (val), u90 (val)
            -- upvalues: RoactNavigation (upval)
            -- types: a3: string, a4: string?
            u336()

            if a4 ~= nil then
                u256("")
            end

            local current = u233.current

            if current ~= nil then
                sendBuildExperienceEvent(
                    "LIBRARY_CATEGORY_CLICK",
                    u18(),
                    {
                        action = if a4 == nil then "category" else "folder",
                        kind = a1,
                        surface = u90.routeName,
                    }
                )

                current(
                    RoactNavigation.Actions.navigate({
                        routeName = "Category",
                        key = if a4 == nil then "LibraryCategory" else ("LibraryFolder:%*"):format(a4),
                        params = {itemKind = a1, categoryKey = a2, title = a3, folderId = a4},
                    })
                )
            end
        end,
        v17
    )
    local useCallback_9 = React.useCallback
    local v19 = {u18, u90.routeName, u2, library}
    local u407 = useCallback_9(
        function(a1, a2)
            -- Line: 483
            -- upvalues: u233 (val), library (val), sendBuildExperienceEvent (upval), u18 (val), u2 (val), u90 (val)
            -- upvalues: RoactNavigation (upval)
            -- types: a1: string
            local current = u233.current

            if current ~= nil then
                local v1 = library.getItem(false, a1)
                sendBuildExperienceEvent(
                    "LIBRARY_ASSET_CLICK",
                    u18(),
                    {
                        action = "detail",
                        kind = a2,
                        surface = if not u2.getIsOpen(false) then "World" else u90.routeName,
                        location = if v1 == nil then nil else v1.rootName,
                    }
                )

                current(
                    RoactNavigation.Actions.navigate({
                        routeName = "Detail",
                        key = "LibraryDetail",
                        params = {itemId = a1, itemKind = a2},
                    })
                )
            end
        end,
        v19
    )
    local u411 = React.useRef(false)
    local u415 = React.useRef(nil)
    local useEffect_4 = React.useEffect
    local v20 = {u129, u311, u28, u175.phase, u175.isMeasured, u124, u2, u141, u137}

    useEffect_4(
        function()
            -- Line: 504
            -- upvalues: u411 (val), u124 (val), u28 (val), u175 (val), u311 (val), FFlagBuildExperienceLibrary (upval)
            -- upvalues: u141 (val), u137 (val), u2 (val), getDefaultWorldFocus (upval), u129 (val), u415 (val)
            if not u411.current and u124 ~= nil then
                if u28 and u175.phase == "Home" then
                    if u311 and u175.isMeasured then
                        local BoundingBox, BoundingBox_2, model

                        if FFlagBuildExperienceLibrary then
                            if u141 then
                                u411.current = true
                                local v1 = getDefaultWorldFocus(u137, u124)

                                if v1 ~= nil then
                                    u2.requestFocus(v1.position, v1.radius)
                                end
                            end

                            return
                        end

                        for i, j in u129 do
                            model = j.model

                            if j.folderId == nil
                                and j.className ~= "Folder"
                                and model ~= nil
                                and model:IsDescendantOf(u124) then
                                u411.current = true
                                u415.current = model
                                BoundingBox, BoundingBox_2 = model:GetBoundingBox()

                                u2.requestFocus(BoundingBox.Position, BoundingBox_2.Magnitude / 2, model)

                                return
                            end
                        end

                        return
                    end

                    return
                end

                u411.current = true
            end
        end,
        v20
    )

    local u458 = u28

    if u458 then
        u458 = u90.routeName == "Browser"
    end

    local u463 = React.useRef(u458)
    local v21 = {u458, u124, u2, u141, u137}

    React.useEffect(
        function()
            -- Line: 553
            -- upvalues: FFlagBuildExperienceLibrary (upval), u458 (val), u463 (val), u411 (val), u141 (val), u137 (val)
            -- upvalues: u2 (val), u124 (val), getDefaultWorldFocus (upval), u415 (val)
            if FFlagBuildExperienceLibrary then
                if u458 and not u463.current and u411.current and u141 then
                    local v1 = getDefaultWorldFocus(u137, u124)

                    if v1 ~= nil then
                        u2.requestFocus(v1.position, v1.radius)
                    end
                end

                u463.current = u458

                return
            end

            local current = u415.current
            local v2 = u2.getFocusRequest(false)

            if u458
                and not u463.current
                and current ~= nil
                and u124 ~= nil
                and current:IsDescendantOf(u124) then
                if v2 == nil or v2.model ~= current then
                    local BoundingBox, BoundingBox_2 = current:GetBoundingBox()
                    u2.requestFocus(BoundingBox.Position, BoundingBox_2.Magnitude / 2, current)
                end
            end

            u463.current = u458
        end,
        v21
    )

    local Browser = React.useRef("Browser")
    Browser.current = if not u28 then "World" else u90.routeName
    local u493 = React.useRef(false)
    local v22 = {u18}
    local u501 = React.useCallback(
        function(a1)
            -- Line: 580
            -- upvalues: u493 (val), sendBuildExperienceEvent (upval), u18 (val), Browser (val)
            -- types: a1: string
            if u493.current then
                return
            end

            u493.current = true
            sendBuildExperienceEvent(
                "LIBRARY_IMPRESSION",
                u18(),
                {phase = "closed", reason = a1, surface = Browser.current}
            )
        end,
        v22
    )
    local u505 = React.useRef(u501)
    u505.current = u501

    React.useEffect(
        function() -- Line: 593; upvalues: u505 (val)
            return function() -- Line: 594; upvalues: u505 (upval)
                u505.current("other")
            end
        end,
        {}
    )

    local useEffect_7 = React.useEffect
    local v23 = {a1.onUnmount}

    useEffect_7(
        function() -- Line: 599; upvalues: a1 (val), u212 (upval)
            game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen()
            return function() -- Line: 601; upvalues: a1 (upval), u212 (upval)
                a1.onUnmount()

                for i, j in u212 do
                    j:Destroy()
                end

                table.clear(u212)
            end
        end,
        v23
    )

    v22, u523 = React.useState(false)
    local u527 = React.useRef(false)
    local v24, u532 = React.useState(false)

    React.useEffect(
        function() -- Line: 614; upvalues: RunService (upval), u532 (val)
            local u5 = RunService.RenderStepped:Once(function() -- Line: 615; upvalues: u532 (upval)
                u532(true)
            end)
            return function() -- Line: 618; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        {}
    )

    local v25 = {u458}
    React.useEffect(
        function() -- Line: 622; upvalues: u458 (val), u212 (upval)
            if u458 then
                for i, j in u212 do
                    j:Destroy()
                end

                table.clear(u212)
            end
        end,
        v25
    )

    local u548 = React.useRef(0)
    local v26 = {u373 or false, u2, u86, u336}

    React.useEffect(
        function()
            -- Line: 630
            -- upvalues: u373 (val), u548 (val), u2 (val), LibraryTypes (upval), deselect (val), u86 (val), u336 (val)
            if u373 ~= nil and u373.model ~= nil then
                local u3 = true
                local u10 = u373.model.Destroying:Connect(function()
                    -- Line: 635
                    -- upvalues: u548 (upval), u2 (upval), LibraryTypes (upval), u373 (upval), deselect (upval)
                    -- upvalues: u86 (upval), u3 (ref), u336 (upval)
                    local v1 = u548
                    v1.current = v1.current + 1

                    u2.clearFocus()

                    v1 = LibraryTypes.toChatResource(u373)
                    deselect(v1.path)
                    u86.onRemoveResource(v1)

                    task.defer(function() -- Line: 641; upvalues: u3 (upval), u336 (upval)
                        if u3 then
                            u336()
                        end
                    end)
                end)

                return function() -- Line: 647; upvalues: u3 (ref), u10 (val)
                    u3 = false
                    u10:Disconnect()
                end
            end
        end,
        v26
    )

    local u592 = SignalsReact.useSignalState(GetPlayButtonStore().getIsActive)
    local u609 = false

    if u32 ~= nil then
        u609 = u32.isAssistantResponding == true
    end

    local u613 = React.useRef(false)
    local u617 = React.useRef(nil)
    local u622 = SignalsReact.useSignalState(u2.getPromptFailure)
    local u629 = React.useRef(if u622 == nil then 0 else u622.token)
    local v27 = {u622, u18}

    React.useEffect(
        function()
            -- Line: 658
            -- upvalues: u622 (val), u629 (val), u617 (val), sendBuildExperienceEvent (upval), u18 (val)
            if u622 ~= nil and not (u622.token <= u629.current) then
                u629.current = u622.token
                local current = u617.current

                if current == nil then
                    return
                end

                u617.current = nil
                local v1 = table.clone(current)
                v1.phase = "failed"

                if u622.errorCode ~= nil then
                    v1.errorCode = tostring(u622.errorCode)
                end

                sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", u18(), v1)
            end
        end,
        v27
    )

    v27 = {u609, u311, u28, u336}
    React.useEffect(
        function() -- Line: 675; upvalues: u613 (val), u609 (val), u617 (val), u311 (val), u28 (val), u336 (val)
            if u613.current and not u609 then
                u617.current = nil
            end

            if u613.current and not u609 and u311 and u28 then
                u336()
            end

            u613.current = u609
        end,
        v27
    )

    local u679 = React.useRef(onRemoveResourceByPath)
    u679.current = onRemoveResourceByPath

    local function removeFromChat(a1) -- Line: 686; upvalues: u679 (val), u2 (val); types: a1: table
        local current = u679.current

        if current == nil then
            u2.requestRemoveAllFromChat(a1)
            return
        end

        for i, j in a1 do
            current(j.path)
        end
    end

    local u685 = React.useRef({})

    local function unwatchSelection() -- Line: 699; upvalues: u685 (val)
        for i, j in u685.current do
            j:Disconnect()
        end

        u685.current = {}
    end

    local function watchSelection(a1)
        -- Line: 705
        -- upvalues: u685 (val), LibraryTypes (upval), u679 (val), u2 (val), u336 (val), deselect (val)
        -- types: a1: table
        local model

        for i, j in u685.current do
            j:Disconnect()
        end

        u685.current = {}
        local u14 = {}

        for k, n in a1 do
            model = n.model

            if model ~= nil then
                local u30 = LibraryTypes.toChatResource(n)
                table.insert(
                    u685.current,
                    (model.Destroying:Connect(function()
                        -- Line: 716
                        -- upvalues: u14 (ref), u679 (upval), u2 (upval), u336 (upval), u30 (val), deselect (upval)
                        if #u14 == 0 then
                            task.defer(function()
                                -- Line: 718
                                -- upvalues: u14 (upval), u679 (upval), u2 (upval), u336 (upval)
                                local v1 = u14
                                u14 = {}
                                local current = u679.current

                                if current == nil then
                                    u2.requestRemoveAllFromChat(v1)
                                else
                                    for i, j in v1 do
                                        current(j.path)
                                    end
                                end

                                u336()
                            end)
                        end

                        table.insert(u14, u30)
                        deselect(u30.path)
                    end))
                )
            end
        end
    end

    React.useEffect(
        function() -- Line: 731; upvalues: unwatchSelection (val)
            return unwatchSelection
        end,
        {}
    )

    local v28 = {u2}
    local u735 = React.useCallback(
        function(a1, a2)
            -- Line: 734
            -- upvalues: u212 (upval), outlineModel (upval), LibraryTypes (upval), u2 (val), requestModelsFocus (upval)
            -- upvalues: u548 (val), getSelectionPaths (val), u22 (val), FFlagBuildExperienceLibrary (upval)
            -- upvalues: watchSelection (val), GetPlayButtonStore (upval)
            -- types: a1: table, a2: boolean
            for i, j in u212 do
                j:Destroy()
            end

            table.clear(u212)

            local v1 = {}
            local v2 = a1
            local v3 = nil

            for k, n in v2, v3 do
                if n.model ~= nil then
                    outlineModel(LibraryTypes.toChatResource(n).path, n.model)
                    table.insert(v1, n.model)
                end
            end

            if #a1 ~= 1 then
                if #v1 > 0 then
                    requestModelsFocus(v1, u2)
                end
            elseif #v1 == 1 then
                v2 = v1[1]
                v3 = u2
                local BoundingBox, BoundingBox_2 = v2:GetBoundingBox()

                v3.requestFocus(BoundingBox.Position, BoundingBox_2.Magnitude / 2, v2)
            elseif #v1 > 0 then
                requestModelsFocus(v1, u2)
            end

            u2.setIsOpen(false)

            v2 = u548
            v2.current = v2.current + 1
            local current = u548.current

            task.defer(function()
                -- Line: 751
                -- upvalues: u548 (upval), current (val), u2 (upval), a1 (val), LibraryTypes (upval)
                -- upvalues: getSelectionPaths (upval), a2 (val), u22 (upval), FFlagBuildExperienceLibrary (upval)
                -- upvalues: watchSelection (upval), GetPlayButtonStore (upval)
                if u548.current == current and not u2.getIsOpen(false) then
                    local v1 = {}

                    for i, j in a1 do
                        table.insert(v1, (LibraryTypes.toChatResource(j)))
                    end

                    u2.requestAddAllToChat(v1, getSelectionPaths(), a2)

                    u22.current = v1

                    if FFlagBuildExperienceLibrary then
                        watchSelection(a1)
                    end

                    GetPlayButtonStore().setIsActive(true)
                end
            end)
        end,
        v28
    )
    local v29 = {u735}
    local u741 = React.useCallback(
        function(a1, a2) -- Line: 767; upvalues: u735 (val); types: a2: boolean
            if a1.model ~= nil and not a1.model:IsDescendantOf(workspace) then
                return
            end

            u735(
                {a1},
                a2
            )
        end,
        v29
    )

    React.useEffect(
        function() -- Line: 773; upvalues: u548 (val)
            return function() -- Line: 774; upvalues: u548 (upval)
                local v1 = u548
                v1.current = v1.current + 1
            end
        end,
        {}
    )

    local u750 = SignalsReact.useSignalState(u2.getChipEvent)
    local useEffect_15 = React.useEffect
    local v30 = {u750, u2, library.getItems}

    useEffect_15(
        function()
            -- Line: 782
            -- upvalues: u750 (val), u22 (val), LibraryTypes (upval), deselect (val), library (val)
            -- upvalues: outlineModel (upval), u2 (val)
            local BoundingBox, BoundingBox_2, model_2

            if u750 == nil then
                return
            end

            local v1 = {}

            for i, j in u22.current do
                if table.find(u750.uris, LibraryTypes.toResourceUri(j.path)) then
                    table.insert(v1, j)
                end
            end

            if #v1 == 0 then
                return
            end

            if u750.kind == "Removed" then
                for i6, i7 in v1 do
                    deselect(i7.path)
                end

                return
            end

            if u750.kind ~= "Activated" then
                u2.requestAddAllToChat(
                    v1,
                    {},
                    false
                )
                return
            end

            local v2 = {}

            for k, n in u22.current do
                v2[n.path] = true
            end

            for m, i5 in library.getItems(false) do
                if v2[i5.path]
                    and i5.model ~= nil
                    and i5.model:IsDescendantOf(workspace) then
                    outlineModel(i5.path, i5.model)

                    if i5.path == v1[1].path then
                        model_2 = i5.model
                        BoundingBox, BoundingBox_2 = model_2:GetBoundingBox()

                        u2.requestFocus(BoundingBox.Position, BoundingBox_2.Magnitude / 2, model_2)
                    end
                end
            end
        end,
        v30
    )

    local useEffect_16 = React.useEffect
    v30 = {u28, u311, u141, u2, library, u336, u741, u407, u86, a1.dataModel}

    useEffect_16(
        function()
            -- Line: 819
            -- upvalues: u28 (val), u311 (val), u141 (val), a1 (val), createViewerWorldPicker (upval), u2 (val)
            -- upvalues: library (val), u336 (val), u407 (val), u741 (val), GetPlayButtonStore (upval), u22 (val)
            -- upvalues: u685 (val), u212 (upval), u679 (val)
            if not u28 and u311 and u141 then
                local Workspace = a1.dataModel:GetService("Workspace")
                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera == nil then
                    return nil
                end

                local u11 = true
                local u23 = createViewerWorldPicker({
                    camera = CurrentCamera,
                    userInputService = a1.dataModel:GetService("UserInputService"),
                    world = Workspace,
                    isBlocked = function() -- Line: 833; upvalues: u11 (ref), u2 (upval)
                        return not u11 or u2.getIsOpen(false)
                    end,
                    onPick = function(a1)
                        -- Line: 836
                        -- upvalues: library (upval), u336 (upval), u407 (upval), u741 (upval)
                        -- upvalues: GetPlayButtonStore (upval)
                        local v1 = library.resolveWorldItem(a1)

                        if v1 == nil then
                            u336()

                            v1 = library.resolveWorldItem(a1)
                        end

                        if v1 ~= nil then
                            u407(v1.id, v1.kind)
                            u741(v1, not GetPlayButtonStore().getIsActive(false))
                        end
                    end,
                    onMiss = function()
                        -- Line: 847
                        -- upvalues: u22 (upval), u685 (upval), u212 (upval), u679 (upval), u2 (upval)
                        local current = u22.current

                        if #current == 0 then
                            return
                        end

                        u22.current = {}

                        for i, j in u685.current do
                            j:Disconnect()
                        end

                        u685.current = {}

                        for k, n in u212 do
                            n:Destroy()
                        end

                        table.clear(u212)

                        local current_3 = u679.current

                        if current_3 == nil then
                            u2.requestRemoveAllFromChat(current)
                            return
                        end

                        for m, i5 in current do
                            current_3(i5.path)
                        end
                    end,
                })

                return function() -- Line: 858; upvalues: u11 (ref), u23 (val)
                    u11 = false
                    u23()
                end
            end

            return nil
        end,
        v30
    )

    local function u789()
        -- Line: 876
        -- upvalues: u311 (val), u336 (val), u2 (val), sendBuildExperienceEvent (upval), u18 (val), u175 (val)
        -- upvalues: FFlagBuildExperienceLibrary (upval), itemId (val), itemKind (val), u548 (val)
        -- upvalues: GetPlayButtonStore (upval)
        if u311 then
            u336()
        end

        if not u2.getIsOpen(false) then
            sendBuildExperienceEvent(
                "LIBRARY_ASSET_CLICK",
                u18(),
                if u175.exit() then
                    {action = "back", kind = "All", surface = "World", source = "home_cutout"}
                else
                    if not FFlagBuildExperienceLibrary or itemId ~= nil then
                        {action = "object", surface = "World", kind = itemKind}
                    else
                        {action = "back", kind = "Model", surface = "World", source = "select_all"}
            )
        end

        u548.current = u548.current + 1
        GetPlayButtonStore().setIsActive(false)
        u2.setIsOpen(true)
    end

    local v31 = {u2}
    local v32 = React.useCallback(
        function(a1) -- Line: 899; upvalues: u2 (val); types: a1: userdata?
            u2.setWorldViewportRect(if a1 == nil then nil else Rect.new(a1.AbsolutePosition, a1.AbsolutePosition + a1.AbsoluteSize))
        end,
        v31
    )

    local function u811(a1)
        -- Line: 909
        -- upvalues: itemId (val), library (val), u2 (val), u741 (val), sendBuildExperienceEvent (upval), u18 (val)
        -- types: a1: string?
        if itemId ~= nil then
            local v1 = library.getItem(false, itemId)

            if v1 ~= nil then
                local v2 = u2.getIsOpen(false)
                u741(v1, a1 ~= "prompt")

                local v3 = v2 and not u2.getIsOpen(false)

                if v3 or v2 and v1.model ~= nil and not v1.model:IsDescendantOf(workspace) then
                    sendBuildExperienceEvent(
                        "LIBRARY_ASSET_CLICK",
                        u18(),
                        {
                            action = "world",
                            surface = "Detail",
                            outcome = if not v3 then "unavailable" else nil,
                            kind = v1.kind,
                            source = a1 or "segmented_control",
                            location = v1.rootName,
                        }
                    )
                end

                return
            end
        end

        u2.setIsOpen(false)
    end

    function v31()
        -- Line: 931
        -- upvalues: u90 (val), u2 (val), u175 (val), sendBuildExperienceEvent (upval), u18 (val)
        -- upvalues: FFlagBuildExperienceLibrary (upval), u137 (val), u124 (val), getDefaultWorldFocus (upval)
        -- upvalues: u811 (val)
        if u90.routeName == "Browser" and u2.getIsOpen(false) and u175.enter() then
            sendBuildExperienceEvent(
                "LIBRARY_ASSET_CLICK",
                u18(),
                {action = "world", kind = "All", surface = "Home", source = "home_cutout"}
            )

            if FFlagBuildExperienceLibrary then
                local v1 = getDefaultWorldFocus(u137, u124)

                if v1 ~= nil then
                    u2.requestFocus(v1.position, v1.radius)
                end
            end

            u811()
        end
    end

    local function returnToAppChat(a1_2, a2)
        -- Line: 946
        -- upvalues: u527 (val), u523 (val), u501 (val), a1 (val), HttpService (upval), default (upval)
        -- upvalues: DeepLinkSource (upval), leaveExperience (upval)
        -- types: a1_2: string?, a2: string
        local v1

        if u527.current then
            return
        end

        u527.current = true
        u523(true)
        u501(a2)

        local sessionId = a1_2 or a1.sessionId
        local u33 = ("roblox://navigation/build?universeid=%*"):format(a1.dataModel.GameId)

        if sessionId ~= nil then
            v1 = u33
            u33 = v1 .. ("&sessionid=%*"):format((HttpService:UrlEncode(sessionId)))
        end

        if not default:isInternalDlicEnabled() then
            task.spawn(
                leaveExperience,
                function() -- Line: 965; upvalues: default (upval), u33 (ref)
                    default:detectURL(u33)
                end
            )
        else
            v1 = default
            local LuaInternal = DeepLinkSource.LuaInternal
            local u45 = v1:createInternalDlic(u33, LuaInternal)

            task.spawn(
                leaveExperience,
                function() -- Line: 961; upvalues: default (upval), u45 (val)
                    default:detectDeeplinkIntent(u45)
                end
            )
        end
    end

    local function v33()
        -- Line: 970
        -- upvalues: u527 (val), u28 (val), u789 (val), u90 (val), returnToAppChat (val), u390 (val)
        if u527.current then
            return
        end

        if not u28 then
            u789()
            return
        end

        if u90.routeName == "Browser" then
            returnToAppChat(nil, "back_button")
            return
        end

        u390()
    end

    local u837 = React.useRef(v33)
    u837.current = v33
    local u841 = React.useRef(nil)

    React.useEffect(
        function()
            -- Line: 985
            -- upvalues: u837 (val), getAndroidBackSignal (upval), bindLibraryBackInput (upval), u841 (val)
            local function navigateBack() -- Line: 986; upvalues: u837 (upval)
                u837.current()
            end

            local u6 = getAndroidBackSignal():Connect(navigateBack)
            local u9 = bindLibraryBackInput(navigateBack)
            u841.current = u9

            return function() -- Line: 992; upvalues: u6 (val), u9 (val), u841 (upval)
                u6:Disconnect()
                u9.unbind()

                u841.current = nil
            end
        end,
        {}
    )

    local v34 = {u592}
    React.useEffect(
        function() -- Line: 998; upvalues: u841 (val), u592 (val)
            if u841.current ~= nil then
                u841.current.setChatOpen(u592)
            end
        end,
        v34
    )

    local v35 = if u32 == nil then nil else table.clone(u32)

    if v35 ~= nil and u32 ~= nil then
        if FFlagBuildExperienceComposerDictation or FFlagBuildChatAttachmentTelemetry then
            v35.dictationSurface = "library_detail"
            v35.getDictationTelemetryGranularity = v3
        end

        local onSend = u32.onSend

        function v35.onSend()
            -- Line: 1007
            -- upvalues: itemKind (val), u373 (val), sendBuildExperienceEvent (upval), u18 (val), onSend (val)
            -- upvalues: returnToAppChat (val), u32 (val), FFlagBuildExperiencePromptQueue (upval), u86 (val)
            -- upvalues: LibraryTypes (upval), u617 (val), u811 (val)
            local u0 = {action = "prompt", surface = "Detail", kind = itemKind}
            u0.location = if u373 == nil then nil else u373.rootName
            local v1 = if itemKind == "Image" then
                onSend(function(a1)
                    -- Line: 1021
                    -- upvalues: u0 (val), sendBuildExperienceEvent (upval), u18 (upval), returnToAppChat (upval)
                    -- types: a1: string?
                    local v1 = table.clone(u0)
                    v1.phase = "received"

                    sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", u18(), v1)
                    returnToAppChat(a1, "prompt_return")
                end)
            else
                if itemKind ~= "Sound" then
                    onSend(function() -- Line: 1014; upvalues: u0 (val), sendBuildExperienceEvent (upval), u18 (upval)
                        local v1 = table.clone(u0)
                        v1.phase = "received"

                        sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", u18(), v1)
                    end)
                else
                    onSend(function(a1)
                        -- Line: 1021
                        -- upvalues: u0 (val), sendBuildExperienceEvent (upval), u18 (upval), returnToAppChat (upval)
                        -- types: a1: string?
                        local v1 = table.clone(u0)
                        v1.phase = "received"

                        sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", u18(), v1)
                        returnToAppChat(a1, "prompt_return")
                    end)
            local promptQueue = u32.promptQueue
            local v2 = FFlagBuildExperiencePromptQueue

            if v2 then
                v2 = v1

                if v2 then
                    v2 = false

                    if promptQueue ~= nil then
                        v2 = false

                        if promptQueue.wasLastSendQueued ~= nil then
                            v2 = promptQueue.wasLastSendQueued()
                        end
                    end
                end
            end

            if v2 and u373 ~= nil then
                u86.onAddResource(LibraryTypes.toChatResource(u373))
            end

            if v1 and not v2 then
                u617.current = u0
            end

            if v1 and not v2 and itemKind == "Model" then
                u811("prompt")
            end

            local v3 = table.clone(u0)
            v3.phase = "submit"
            v3.outcome = if not v2 then if not v1 then "rejected" else "accepted" else "queued"

            sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", u18(), v3)

            return v1
        end
    end

    local u922 = true

    if u90.routeName ~= "Category" then
        u922 = u90.routeName == "Search"
    end

    if not u922 then
        params_2 = {}
    else
        params_2 = u90.params

        if not params_2 then
            params_2 = {}
        end
    end

    local u943 = if u90.routeName ~= "Search" then "" else v9
    local v36 = React.useMemo
    local v37 = {}
    local v38 = params_2.itemKind or false
    local v39 = params_2.folderId or false
    v37[1] = u922
    v37[2] = v38
    v37[3] = v39
    v37[4] = u943
    v37[5] = u129
    v37[6] = u137
    local u979 = v36(
        function()
            -- Line: 1061
            -- upvalues: FFlagBuildExperienceLibrary (upval), u922 (val), params_2 (val), u137 (val)
            -- upvalues: getLibraryMatches (upval), u129 (val), u943 (val)
            local v1 = {}

            if FFlagBuildExperienceLibrary and u922 then
                if params_2.itemKind ~= nil and params_2.itemKind ~= "Model" then
                    return v1
                end

                local v2 = {}

                for i, j in u137 do
                    v2[j] = true
                end

                for k, n in getLibraryMatches(u129, "Model", u943, params_2.folderId, true) do
                    if n.model ~= nil and v2[n.model] then
                        table.insert(v1, n)
                    end
                end

                return v1
            end

            return v1
        end,
        v37
    )
    u1009, v37 = limitSelectAll(u979, v2)

    local function v40()
        -- Line: 1090
        -- upvalues: sendBuildExperienceEvent (upval), u18 (val), u90 (val), params_2 (val), u943 (val), u1009 (val)
        -- upvalues: u979 (val), u735 (val)
        sendBuildExperienceEvent(
            "LIBRARY_ASSET_CLICK",
            u18(),
            {
                action = "select_all",
                kind = "Model",
                surface = u90.routeName,
                scope = if params_2.folderId == nil then "Root" else "Folder",
                hasQuery = tostring(u943 ~= ""),
                selectedCount = tostring(#u1009),
                matchCount = tostring(#u979),
            }
        )

        u735(u1009, true)
    end

    v38 = React.createElement
    local v41 = {externalDispatchConnector = v8, onNavigationStateChange = v7}
    local v42 = {
        library = library,
        isReady = u311,
        isOpen = u28,
        activeRouteKey = u90.key,
        query = v9,
        onBack = u390,
        onOpenItem = u407,
        onOpenCategory = v18,
        chatActions = v35,
        resourceActions = u86,
        unavailableText = v2.modelUnavailable,
    }
    v42.worldCutout = if u141 then
        {title = v2.world, onActivated = v31, onRectChanged = u175.onCellRectChanged}
    else
        if not FFlagBuildExperienceLibrary or u311 then
            nil
        else
            {
                title = v2.world,
                onActivated = v31,
                onRectChanged = u175.onCellRectChanged,
            }
    v41.screenProps = v42
    v38 = v38(LibraryNavigator, v41)
    v39 = if itemId ~= nil then
        if itemKind ~= "Model" then
            if itemKind ~= "Image" then v2.sound else v2.image
        else
            v2.object
    else
        v2.title
    v41 = React.createElement
    v42 = FocusNavigationUtils.FocusRoot
    local v43 = {
        isIsolated = true,
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
        isAutoFocusRoot = u28,
        isFocusable = u28,
    }
    local v44 = {}
    local v45 = React.createElement
    local v46 = {isOpen = u28}
    local v47 = u141

    if v47 then
        v47 = false

        if itemId ~= nil then
            v47 = itemKind == "Model"
        end
    end

    v46.showModeControl = v47
    v46.isWorldAvailable = if u373 == nil or u373.model == nil then
        nil
    else
        u373.model:IsDescendantOf(workspace)
    v46.title = if itemId == nil then
        if u175.phase == "Expanding" then
            v2.world
        else
            if u175.phase ~= "World" then
                if params == nil then v2.title else params.title
            else
                v2.world
    else
        if u373 == nil then v39 else u373.displayName
    v46.onBack = if not FFlagBuildExperienceLibrary then
        if itemId ~= nil then
            u390
        else
            if params ~= nil then
                u390
            else
                if u90.routeName ~= "Search" then if u28 then nil else u789 else u390
    else
        if u28 then
            if itemId ~= nil then
                u390
            else
                if params ~= nil then
                    u390
                else
                    if u90.routeName ~= "Search" then if u28 then nil else u789 else u390
        else
            if itemId ~= nil then
                if itemId ~= nil then
                    u390
                else
                    if params ~= nil then
                        u390
                    else
                        if u90.routeName ~= "Search" then if u28 then nil else u789 else u390
            else
                u789
    v46.query = if itemId ~= nil then nil else v9
    v46.searchPlaceholder = v2.searchPlaceholder
    v46.onQueryChanged = if itemId ~= nil then nil else u271
    v46.onSearchReset = if itemId ~= nil then nil else v13
    v46.selectAllLabel = v37
    v46.onSelectAll = if not (#u979 > 0) then nil else v40
    v46.assetLabel = v39
    v46.worldLabel = v2.world
    v46.onShowLibrary = u789
    v46.onShowWorld = u811
    v46.onWorldViewportChanged = v32
    v46.worldCutout = u175.view

    function v46.onLeave() -- Line: 1172; upvalues: returnToAppChat (val)
        returnToAppChat(nil, "close_button")
    end

    v44.Experience = v45(LibraryExperienceView, v46, v38)
    v44.Leaving = if not v22 then nil else React.createElement(
        LibraryLeavingOverlay,
        {ZIndex = 2}
    )
    v44.FirstFrameCover = if v24 then
        nil
    else
        React.createElement(
            Foundation.View,
            {ZIndex = 3, tag = "size-full bg-surface-0", testId = "Library.FirstFrameCover"}
        )

    return v41(v42, v43, v44)
end

return function(a1, a2)
    -- Line: 1187
    -- upvalues: u213 (ref), GetLibraryStore (val), CoreGui (val), createBuildLibraryStore (val)
    -- upvalues: FFlagBuildExperienceWorldJoystick (val), ReactRoblox (val), Localization (val)
    -- upvalues: LocalizationService (val), ReactFocusNavigation (val), React (val), LocalizationProvider (val)
    -- upvalues: LibraryThemeProvider (val), BuildExperienceCompositionStyleSheet (val), FocusNavigationUtils (val)
    -- upvalues: ConnectedLibrary (val), FFlagBuildExperienceEventContextTelemetry (val)
    -- types: a2: string?
    if u213 ~= nil then
        return u213
    end

    GetLibraryStore().setIsOpen(true)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BuildExperienceLibrary"
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 10
    ScreenGui.Parent = CoreGui
    local u24 = createBuildLibraryStore(a1 or game)

    if FFlagBuildExperienceWorldJoystick then
        (GetLibraryStore()).setWorldItemResolver(function(a1)
            -- Line: 1205
            -- upvalues: u24 (val)
            -- types: a1: userdata
            return u24.resolveWorldItem(a1) ~= nil
        end)
    end

    local u36 = ReactRoblox.createRoot(ScreenGui)
    u213 = u36
    local u41 = Localization.new(LocalizationService.RobloxLocaleId)
    local u48 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)

    ReactRoblox.flushSync(function()
        -- Line: 1215
        -- upvalues: u36 (val), React (upval), LocalizationProvider (upval), u41 (val), LibraryThemeProvider (upval)
        -- upvalues: BuildExperienceCompositionStyleSheet (upval), ReactFocusNavigation (upval), u48 (val)
        -- upvalues: FocusNavigationUtils (upval), ConnectedLibrary (upval), a1 (val), u24 (val), a2 (val)
        -- upvalues: FFlagBuildExperienceEventContextTelemetry (upval), FFlagBuildExperienceWorldJoystick (upval)
        -- upvalues: GetLibraryStore (upval), u213 (upval), ScreenGui (val)
        local createElement = React.createElement
        local v1 = {}
        local createElement_2 = React.createElement
        local v2 = {CompositionStyleSheet = React.createElement(BuildExperienceCompositionStyleSheet)}
        local createElement_3 = React.createElement
        local Provider = ReactFocusNavigation.FocusNavigationContext.Provider
        local v3 = {}
        local createElement_4 = React.createElement
        local Provider_2 = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
        local v4 = {}
        local createElement_5 = React.createElement
        local v5 = {
            dataModel = a1 or game,
            library = u24,
            sessionId = a2,
            eventSessionId = if not FFlagBuildExperienceEventContextTelemetry then nil else a2,
            onUnmount = function()
                -- Line: 1230
                -- upvalues: FFlagBuildExperienceWorldJoystick (upval), GetLibraryStore (upval), u48 (upval)
                -- upvalues: u213 (upval), ScreenGui (upval)
                if FFlagBuildExperienceWorldJoystick then
                    GetLibraryStore().setWorldItemResolver(nil)
                end

                u48:teardown()

                u213 = nil
                ScreenGui:Destroy()
            end,
        }
        v4.Content = createElement_5(ConnectedLibrary, v5)
        v3.Registry = createElement_4(Provider_2, nil, v4)
        v2.Library = createElement_3(
            Provider,
            {value = u48},
            v3
        )
        v1.FoundationProvider = createElement_2(
            LibraryThemeProvider,
            {displayOrder = 10},
            v2
        )

        u36:render(
            (createElement(
                LocalizationProvider,
                {localization = u41},
                v1
            ))
        )
    end)

    return u36
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryDetail.useLibraryDetailViewModel
-- Decompile time: 14.05 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)

local LibraryTypes = require(BuildExperience.Components.Library.LibraryTypes)
require(script.Parent.LibraryDetailView)
require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)

return function(a1, a2)
    -- Line: 38
    -- upvalues: UserInputService (val), GuiService (val), React (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: SignalsReact (val), FFlagBuildChatAttachmentTelemetry (val), LibraryTypes (val)
    -- types: a1: table, a2: table?
    local userInputService = if a2 == nil then UserInputService else a2.userInputService
    local guiService = if a2 == nil then GuiService else a2.guiService
    local u11 = a1.isActive ~= false
    local u15 = a1.chatActions ~= nil
    local v1, u20 = React.useState(0)
    local v2, u25 = React.useState(0)
    local v3 = {u15, userInputService, guiService}

    React.useEffect(
        function() -- Line: 51; upvalues: u15 (val), u20 (val), guiService (val), userInputService (val)
            if not u15 then
                u20(0)
                return
            end

            local function updateKeyboardTop()
                -- Line: 56
                -- upvalues: guiService (upval), u20 (upval), userInputService (upval)
                local GuiInset = guiService:GetGuiInset()
                u20(if not userInputService.OnScreenKeyboardVisible then 0 else math.max(0, userInputService.OnScreenKeyboardPosition.Y - GuiInset.Y))
            end

            local GuiInset = guiService:GetGuiInset()

            u20(if not userInputService.OnScreenKeyboardVisible then 0 else math.max(0, userInputService.OnScreenKeyboardPosition.Y - GuiInset.Y))

            local u33 = (userInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(updateKeyboardTop)
            local u42 = (userInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")):Connect(updateKeyboardTop)
            local u51 = (userInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(updateKeyboardTop)

            return function() -- Line: 71; upvalues: u33 (val), u42 (val), u51 (val)
                u33:Disconnect()
                u42:Disconnect()
                u51:Disconnect()
            end
        end,
        v3
    )

    local v4 = React.useCallback(
        function(a1) -- Line: 77; upvalues: u25 (val); types: a1: userdata
            u25(a1.AbsolutePosition.Y + a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v5 = if not u15 or v1 <= 0 then
        0
    else
        if not (v2 <= 0) then math.max(0, v2 - v1) else 0
    v3 = useLocalization({
        soundLabel = "Feature.Build.Label.Sounds",
        composerPlaceholder = LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER,
    })
    local chatActions = a1.chatActions

    if chatActions ~= nil then
        if chatActions.placeholder == nil or chatActions.placeholder == "" then
            chatActions = table.clone(chatActions)
            chatActions.placeholder = v3.composerPlaceholder
        end
    end

    local useCallback_2 = React.useCallback
    local v6 = {a1.library, a1.itemId}
    local v7 = SignalsReact.useSignalState(
        (useCallback_2(
            function(a1_2) -- Line: 95; upvalues: a1 (val)
                return a1.library.getItem(a1_2, a1.itemId)
            end,
            v6
        ))
    )
    local u87 = if not a1.isReady then nil else v7
    local u93 = if not FFlagBuildChatAttachmentTelemetry then nil else React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v8 = {u87 or false, a1.resourceActions, a1.library, u11}

    useEffect_2(
        function()
            -- Line: 103
            -- upvalues: a1 (val), u87 (val), u11 (val), FFlagBuildChatAttachmentTelemetry (upval), u93 (val)
            -- upvalues: LibraryTypes (upval)
            local resourceActions = a1.resourceActions

            if u87 ~= nil and u11 then
                local u37
                local u7 = LibraryTypes.toChatResource(u87)

                if not FFlagBuildChatAttachmentTelemetry then
                    u37 = resourceActions.onAddResource(u7) == true
                else
                    u37 = if u93.current ~= u7.path then
                        resourceActions.onAddResource(u7) == true
                    else
                        resourceActions.onAddResource(u7, true) == true
                    u93.current = if not u37 then nil else u7.path
                end

                return function()
                    -- Line: 121
                    -- upvalues: u37 (ref), FFlagBuildChatAttachmentTelemetry (upval), resourceActions (val), u7 (val)
                    -- upvalues: u93 (upval)
                    if u37 then
                        if not FFlagBuildChatAttachmentTelemetry then
                            resourceActions.onRemoveResource(u7)
                        elseif resourceActions.onRemoveResource(u7) == false then
                            u93.current = nil
                        end
                    end
                end
            end

            if FFlagBuildChatAttachmentTelemetry then
                u93.current = nil
            end
        end,
        v8
    )

    local useEffect_3 = React.useEffect
    v8 = {u87 or false, a1.onBack, u11}

    useEffect_3(
        function() -- Line: 135; upvalues: u87 (val), u11 (val), a1 (val)
            if u87 ~= nil and u87.model ~= nil and u11 then
                local u11_2 = u87.model.Destroying:Connect(a1.onBack)
                return function() -- Line: 140; upvalues: u11_2 (val)
                    u11_2:Disconnect()
                end
            end

            return nil
        end,
        v8
    )

    local image = if u87 == nil then nil else if u87.kind ~= "Image" then nil else u87.image
    local v9, u131 = React.useState(nil)
    local v10 = {image or false}
    local v11 = React.useCallback(
        function(a1) -- Line: 147; upvalues: u131 (val), image (val)
            u131(if a1 ~= Enum.AssetFetchStatus.Success then image else nil)
        end,
        v10
    )
    local soundId = if u87 == nil then nil else if u87.kind ~= "Sound" then nil else u87.soundId
    v10 = if u87 == nil or u87.model == nil then
        nil
    else
        {
            id = u87.id,
            displayName = u87.displayName,
            path = u87.path,
            className = u87.className,
            model = u87.model,
        }
    local v12 = if a1.isReady then
        if v10 ~= nil then
            "Ready"
        else
            if u87 == nil then
                if u87 == nil then
                    "Failed"
                else
                    if u87.kind ~= "Sound" then
                        "Failed"
                    else
                        if soundId == nil then "Failed" else if soundId == "" then "Failed" else "Ready"
            else
                if u87.kind ~= "Image" then
                    if u87 == nil then
                        "Failed"
                    else
                        if u87.kind ~= "Sound" then
                            "Failed"
                        else
                            if soundId == nil then "Failed" else if soundId == "" then "Failed" else "Ready"
                else
                    if u87.image == nil then
                        if u87 == nil then
                            "Failed"
                        else
                            if u87.kind ~= "Sound" then
                                "Failed"
                            else
                                if soundId == nil then
                                    "Failed"
                                else
                                    if soundId == "" then "Failed" else "Ready"
                    else
                        if u87.image ~= "" then
                            "Ready"
                        else
                            if u87 == nil then
                                "Failed"
                            else
                                if u87.kind ~= "Sound" then
                                    "Failed"
                                else
                                    if soundId == nil then
                                        "Failed"
                                    else
                                        if soundId == "" then "Failed" else "Ready"
    else
        "Loading"
    local v13 = {
        isActive = u11,
        keyboardOverlap = v5,
        onPageMetricsChanged = v4,
        liveModel = v10,
        image = image,
    }
    local v14 = false

    if image ~= nil then
        v14 = v9 == image
    end

    v13.imageLoadFailed = v14
    v13.onImageLoaded = v11
    v13.soundId = soundId
    v13.modelName = if u87 == nil then nil else u87.displayName
    v13.description = if u87 == nil then nil else u87.description
    v13.status = v12
    v13.unavailableText = a1.unavailableText
    v13.soundLabel = v3.soundLabel
    v13.chatActions = chatActions

    return v13
end
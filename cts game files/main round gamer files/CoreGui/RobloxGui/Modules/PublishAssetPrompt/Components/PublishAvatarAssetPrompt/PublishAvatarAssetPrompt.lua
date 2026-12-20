-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAvatarAssetPrompt.PublishAvatarAssetPrompt
-- Decompile time: 16.23 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local React = require(CorePackages.Packages.React)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local mutedError = require(CorePackages.Workspace.Packages.Loggers).mutedError
local Parent_2 = script.Parent.Parent
local BasePublishPrompt = require(Parent_2.BasePublishPrompt)
local ObjectViewport = require(Parent_2.Common.ObjectViewport)
local LabeledTextBox = require(Parent_2.Common.LabeledTextBox)
local PublishInfoList = require(Parent_2.Common.PublishInfoList)
local PurchasePrompt = require(CorePackages.Workspace.Packages.PurchasePrompt)
local PublishAssetAnalytics = PurchasePrompt.PublishAssetAnalytics
local Parent = Parent_2.Parent
local Actions = Parent.Actions
local SetPromptVisibility = require(Actions.SetPromptVisibility)
local FFlagUseSignalsForPublishAssetPrompt = require(Parent.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStore = if not FFlagUseSignalsForPublishAssetPrompt then
    nil
else
    require(Parent.Stores.GetIECPublishPromptStore)
local useSignalState = require(CorePackages.Packages.SignalsReact).useSignalState
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Constants = require(Parent.Constants)
local MakeupPreviewUtils = require(Parent.MakeupPreviewUtils)
local MakeupPartGrid = require(Parent_2.Common.MakeupPartGrid)
local u95 = UDim.new(0, 20)

return function(a1)
    -- Line: 50
    -- upvalues: Players (val), FFlagUseSignalsForPublishAssetPrompt (val), GetIECPublishPromptStore (val)
    -- upvalues: useSignalState (val), useSelector (val), useDispatch (val), Constants (val), React (val)
    -- upvalues: MakeupPreviewUtils (val), PublishAssetAnalytics (val), PurchasePrompt (val), mutedError (val)
    -- upvalues: SetPromptVisibility (val), RobloxTranslator (val), u95 (val), ObjectViewport (val)
    -- upvalues: LabeledTextBox (val), PublishInfoList (val), MakeupPartGrid (val), BasePublishPrompt (val)
    -- types: a1: table
    local u30
    local LocalPlayer = Players.LocalPlayer

    assert(LocalPlayer, "LocalPlayer must not be nil")

    local u33 = nil

    if not FFlagUseSignalsForPublishAssetPrompt then
        u30 = useSelector(function(a1) -- Line: 69
            return a1.promptRequest.promptInfo
        end)
        u33 = useDispatch()
    else
        local v1 = GetIECPublishPromptStore(false)
        u30 = {
            accessoryType = useSignalState(v1.getAccessoryType),
            accessoryInstance = useSignalState(v1.getAccessoryInstance),
            guid = useSignalState(v1.getGuid),
            priceInRobux = useSignalState(v1.getPriceInRobux),
        }
    end

    local v2 = LocalPlayer.Name
        .. "'s " .. Constants.AvatarAssetTypeDefaultName[u30.accessoryType]
    local v3, u48 = React.useState(false)
    local u52, u53 = React.useState(v2)
    local u57, u58 = React.useState(true)
    local u62, u63 = React.useState(v2)
    local u67, u68 = React.useState(true)
    local v4, u73 = React.useState(false)
    local u77, u78 = React.useState(true)
    local u82 = MakeupPreviewUtils.isMakeupAssetType(u30.accessoryType)
    local v5, u87 = React.useState(nil)
    local useEffect = React.useEffect
    local v6 = {u30.accessoryInstance, u82, u30.accessoryType}

    useEffect(
        function() -- Line: 92; upvalues: u82 (val), u30 (ref), MakeupPreviewUtils (upval), u87 (val)
            if u82 and u30.accessoryInstance then
                local u9 = MakeupPreviewUtils.createMakeupHeadPreview(u30.accessoryInstance, u30.accessoryType)
                u87(u9)

                return function() -- Line: 101; upvalues: u9 (val)
                    if u9 then
                        u9:Destroy()
                    end
                end
            end

            return function() -- Line: 94
            end
        end,
        v6
    )

    local accessoryInstance = if not u82 then u30.accessoryInstance else v5
    local u101 = React.useRef(false)
    local u105 = React.useRef(false)
    local u109 = React.useRef(nil)
    local u113 = React.useRef(nil)
    local u119 = React.useCallback(
        function() -- Line: 117; upvalues: PublishAssetAnalytics (upval), u48 (val)
            PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Expand)
            u48(true)
        end,
        {}
    )
    local v7 = React.useCallback(
        function() -- Line: 122; upvalues: u48 (val)
            u48(false)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v8 = {u57, u67, u30.accessoryInstance, u77}
    local v9 = useCallback_3(
        function() -- Line: 126; upvalues: u57 (val), u67 (val), u30 (ref), u77 (val)
            local v1 = u57

            if v1 then
                v1 = u67

                if v1 then
                    v1 = false

                    if u30.accessoryInstance ~= nil then
                        v1 = u77
                    end
                end
            end

            return v1
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v10 = {
        u52,
        u62,
        u30.guid,
        u30.accessoryInstance,
        u30.priceInRobux,
        accessoryInstance,
    }
    local v11 = useCallback_4(
        function()
            -- Line: 131
            -- upvalues: PublishAssetAnalytics (upval), u52 (val), u62 (val), PurchasePrompt (upval), u30 (ref)
            -- upvalues: accessoryInstance (val), mutedError (upval)
            PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Buy)

            local v1 = {name = u52, description = u62}

            if PurchasePrompt.initiateAvatarCreationFeePurchase then
                PurchasePrompt.initiateAvatarCreationFeePurchase(v1, u30.guid, accessoryInstance, u30.priceInRobux)
                return
            end

            mutedError("PurchasePrompt.initiateAvatarCreationFeePurchase is not available")
        end,
        v10
    )
    v8 = React.useCallback(
        function(a1, a2) -- Line: 153; upvalues: u53 (val), u58 (val), u101 (val), PublishAssetAnalytics (upval)
            u53(a1)
            u58(a2)

            if not u101.current then
                u101.current = true
                PublishAssetAnalytics.sendFieldTouched(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Name)
            end
        end,
        {}
    )
    local u165 = React.useCallback(
        function(a1, a2) -- Line: 163; upvalues: u63 (val), u68 (val), u105 (val), PublishAssetAnalytics (upval)
            u63(a1)
            u68(a2)

            if not u105.current then
                u105.current = true
                PublishAssetAnalytics.sendFieldTouched(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Description)
            end
        end,
        {}
    )

    local function u166(a1)
        -- Line: 173
        -- upvalues: FFlagUseSignalsForPublishAssetPrompt (upval), GetIECPublishPromptStore (upval), u33 (ref)
        -- upvalues: SetPromptVisibility (upval), u73 (val), u78 (val)
        local hasCompletedPurchase = a1.hasCompletedPurchase
        local isShown = a1.isShown

        if hasCompletedPurchase and not isShown then
            if FFlagUseSignalsForPublishAssetPrompt then
                GetIECPublishPromptStore(false).setPromptVisibility(false)
                return
            end

            u33(SetPromptVisibility(false))

            return
        end

        u73(isShown)

        if isShown then
            u78(false)
        end
    end

    local function u171() -- Line: 191; upvalues: u78 (val)
        u78(true)
    end

    React.useEffect(
        function()
            -- Line: 196
            -- upvalues: PurchasePrompt (upval), u109 (val), u166 (val), u113 (val), u171 (val), mutedError (upval)
            -- upvalues: PublishAssetAnalytics (upval)
            local windowStateChangedEvent = PurchasePrompt.windowStateChangedEvent
            local promptStateSetToNoneEvent = PurchasePrompt.promptStateSetToNoneEvent

            if not windowStateChangedEvent or not promptStateSetToNoneEvent then
                mutedError("PurchasePrompt.windowStateChangedEvent or PurchasePrompt.promptStateSetToNoneEvent is not available")
            else
                u109.current = windowStateChangedEvent:Connect(u166)
                u113.current = promptStateSetToNoneEvent:Connect(u171)
            end

            PublishAssetAnalytics.sendPageLoad(PublishAssetAnalytics.Section.BuyCreationPage)

            return function() -- Line: 210; upvalues: u109 (upval), mutedError (upval), u113 (upval)
                if not u109.current then
                    mutedError("windowStateChangedConnection was not established")
                else
                    u109.current:Disconnect()

                    u109.current = nil
                end

                if not u113.current then
                    mutedError("promptStateSetToNoneConnection was not established")
                    return
                end

                u113.current:Disconnect()

                u113.current = nil
            end
        end,
        {}
    )

    local v12 = if not u82 then
        RobloxTranslator:FormatByKey("Feature.Avatar.Label.Accessory")
    else
        RobloxTranslator:FormatByKey("Feature.Catalog.Label.Makeup")
    local u201 = v12
        .. " | "
            .. (RobloxTranslator:FormatByKey(Constants.AvatarAssetTypeLocalized[u30.accessoryType]))
    local useCallback_7 = React.useCallback
    local v13 = {}
    local accessoryType_2 = u30.accessoryType
    v13[1] = accessoryInstance
    v13[2] = accessoryType_2
    v13[3] = u62
    v13[4] = if not u82 then nil else u52
    v13[5] = u82
    v13[6] = u201

    return (React.createElement(
        BasePublishPrompt,
        {
            delayInputSeconds = 3,
            promptBody = useCallback_7(
                function()
                    -- Line: 234
                    -- upvalues: accessoryInstance (val), React (upval), u95 (upval), ObjectViewport (upval), u119 (val)
                    -- upvalues: u82 (val), LabeledTextBox (upval), RobloxTranslator (upval), u62 (val), u165 (val)
                    -- upvalues: PublishInfoList (upval), u201 (val), MakeupPartGrid (upval), u30 (ref), u52 (val)
                    -- upvalues: a1 (val)
                    local v1 = accessoryInstance == nil
                    local createElement = React.createElement
                    local Fragment = React.Fragment
                    local v2 = {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                Padding = u95,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Vertical,
                            }
                        ),
                    }
                    v2.UIPadding = React.createElement(
                        "UIPadding",
                        {PaddingBottom = u95, PaddingTop = u95}
                    )
                    v2.EmbeddedPreview = React.createElement(
                        ObjectViewport,
                        {
                            fieldOfView = 30,
                            LayoutOrder = 1,
                            openPreviewView = u119,
                            model = accessoryInstance,
                            isLoading = v1,
                            useFullBodyCameraSettings = not u82,
                            isMakeupPreview = u82,
                        }
                    )
                    v2.DescriptionInput = React.createElement(
                        LabeledTextBox,
                        {
                            LayoutOrder = 2,
                            centerText = false,
                            maxLength = 1000,
                            textBoxHeight = 104,
                            labelText = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Description"),
                            defaultText = u62,
                            onTextUpdated = u165,
                            invalidInputText = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.InvalidDescription"),
                        }
                    )
                    v2.InfoList = React.createElement(
                        PublishInfoList,
                        {LayoutOrder = 3, typeName = u201}
                    )
                    local v3 = u82
                        and React.createElement(
                            MakeupPartGrid,
                            {
                                showAssetTypeInLabel = false,
                                LayoutOrder = 4,
                                singleDecal = u30.accessoryInstance,
                                singleAssetType = u30.accessoryType,
                                makeupEntries = {{sortOrder = 1, assetType = u30.accessoryType}},
                                name = u52,
                                screenSize = a1.screenSize,
                            }
                        )
                        or nil
                    v2.MakeupGrid = v3

                    return createElement(Fragment, nil, v2)
                end,
                v13
            )(),
            screenSize = a1.screenSize,
            showingPreviewView = v3,
            closePreviewView = v7,
            isMakeupPreview = u82,
            asset = accessoryInstance,
            nameLabel = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Name"),
            defaultName = u52,
            titleText = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.BuyCreation"),
            onNameUpdated = v8,
            canSubmit = v9,
            onSubmit = v11,
            priceInRobux = u30.priceInRobux,
            showTopScrim = v4,
        }
    ))
end
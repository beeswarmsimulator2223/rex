-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAvatarPrompt.PublishAvatarPrompt
-- Decompile time: 9.87 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local AvatarPartGrid = require(script.Parent.AvatarParts.AvatarPartGrid)
local withStyle = require(CorePackages.Packages.UIBlox).Style.withStyle
local mutedError = require(CorePackages.Workspace.Packages.Loggers).mutedError
local Parent = script.Parent.Parent
local BasePublishPrompt = require(Parent.BasePublishPrompt)
local ObjectViewport = require(Parent.Common.ObjectViewport)
local LabeledTextBox = require(Parent.Common.LabeledTextBox)
local PublishInfoList = require(Parent.Common.PublishInfoList)
local PurchasePrompt = require(CorePackages.Workspace.Packages.PurchasePrompt)
local PublishAssetAnalytics = PurchasePrompt.PublishAssetAnalytics
local Actions = script.Parent.Parent.Parent.Actions
local SetPromptVisibility = require(Actions.SetPromptVisibility)
local u92 = UDim.new(0, 20)
local v1 = Roact.PureComponent:extend("PublishAvatarPrompt")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    humanoidModel = t.optional(t.instanceOf("Model")),
    guid = t.any,
    scopes = t.any,
    priceInRobux = if not FFlagUseSignalsForPublishAssetPrompt then nil else t.optional(t.number),
    SetPromptVisibility = t.callback,
})

function v1.init(a1)
    -- Line: 54
    -- upvalues: Players (val), PublishAssetAnalytics (val), PurchasePrompt (val), mutedError (val)
    local LocalPlayer = Players.LocalPlayer
    assert(LocalPlayer, "LocalPlayer must not be nil")

    a1:setState({
        showingPreviewView = false,
        isNameValid = true,
        isDescValid = true,
        showTopScrim = false,
        purchasePromptReady = true,
        name = LocalPlayer.Name .. "'s Body",
        description = LocalPlayer.Name .. "'s Body",
    })

    function a1.openPreviewView() -- Line: 69; upvalues: PublishAssetAnalytics (upval), a1 (val)
        PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Expand)
        a1:setState({showingPreviewView = true})
    end

    function a1.closePreviewView() -- Line: 75; upvalues: a1 (val)
        a1:setState({showingPreviewView = false})
    end

    function a1.canSubmit() -- Line: 82; upvalues: a1 (val)
        local isNameValid = a1.state.isNameValid

        if isNameValid then
            isNameValid = a1.state.isDescValid

            if isNameValid then
                isNameValid = false

                if a1.props.humanoidModel ~= nil then
                    isNameValid = a1.state.purchasePromptReady
                end
            end
        end

        return isNameValid
    end

    function a1.onSubmit()
        -- Line: 89
        -- upvalues: PublishAssetAnalytics (upval), a1 (val), PurchasePrompt (upval), mutedError (upval)
        PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Buy)

        local v1 = {name = a1.state.name, description = a1.state.description}

        if PurchasePrompt.initiateAvatarCreationFeePurchase then
            PurchasePrompt.initiateAvatarCreationFeePurchase(v1, a1.props.guid, a1.props.humanoidModel, a1.props.priceInRobux)
            return
        end

        mutedError("PurchasePrompt.initiateAvatarCreationFeePurchase is not available")
    end

    function a1.onNameUpdated(a1_2, a2) -- Line: 108; upvalues: a1 (val), PublishAssetAnalytics (upval)
        a1:setState({name = a1_2, isNameValid = a2})

        if not a1.sentNameFieldTouched then
            a1.sentNameFieldTouched = true
            PublishAssetAnalytics.sendFieldTouched(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Name)
        end
    end

    function a1.onDescriptionUpdated(a1_2, a2) -- Line: 120; upvalues: a1 (val), PublishAssetAnalytics (upval)
        a1:setState({description = a1_2, isDescValid = a2})

        if not a1.sentDescriptionFieldTouched then
            a1.sentDescriptionFieldTouched = true
            PublishAssetAnalytics.sendFieldTouched(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Description)
        end
    end

    function a1.onWindowStateChanged(a1_2) -- Line: 132; upvalues: a1 (val)
        local hasCompletedPurchase = a1_2.hasCompletedPurchase
        local isShown = a1_2.isShown

        if hasCompletedPurchase and not isShown then
            a1.props.SetPromptVisibility(false)
            return
        end

        a1:setState({showTopScrim = isShown})

        if isShown then
            a1:setState({purchasePromptReady = false})
        end
    end

    function a1.onPromptStateSetToNone() -- Line: 157; upvalues: a1 (val)
        a1:setState({purchasePromptReady = true})
    end
end

function v1.didMount(a1) -- Line: 164; upvalues: PurchasePrompt (val), mutedError (val), PublishAssetAnalytics (val)
    a1.sentNameFieldTouched = false
    a1.sentDescriptionFieldTouched = false
    local windowStateChangedEvent = PurchasePrompt.windowStateChangedEvent
    local promptStateSetToNoneEvent = PurchasePrompt.promptStateSetToNoneEvent

    if not windowStateChangedEvent or not promptStateSetToNoneEvent then
        mutedError("PurchasePrompt.windowStateChangedEvent or PurchasePrompt.promptStateSetToNoneEvent is not available")
    else
        a1.windowStateChangedConnection = windowStateChangedEvent:Connect(a1.onWindowStateChanged)
        a1.promptStateSetToNoneConnection = promptStateSetToNoneEvent:Connect(a1.onPromptStateSetToNone)
    end

    PublishAssetAnalytics.sendPageLoad(PublishAssetAnalytics.Section.BuyCreationPage)
end

function v1.willUnmount(a1) -- Line: 183; upvalues: mutedError (val)
    if not a1.windowStateChangedConnection then
        mutedError("windowStateChangedConnection was not established")
    else
        a1.windowStateChangedConnection:Disconnect()
    end

    if a1.promptStateSetToNoneConnection then
        a1.promptStateSetToNoneConnection:Disconnect()
        return
    end

    mutedError("promptStateSetToNoneConnection was not established")
end

function v1:renderPromptBody()
    -- Line: 197
    -- upvalues: withStyle (val), Roact (val), u92 (val), ObjectViewport (val), LabeledTextBox (val)
    -- upvalues: RobloxTranslator (val), PublishInfoList (val), AvatarPartGrid (val)
    local u4 = self.props.humanoidModel == nil
    return withStyle(function(a1)
        -- Line: 199
        -- upvalues: Roact (upval), u92 (upval), ObjectViewport (upval), self (val), u4 (val), LabeledTextBox (upval)
        -- upvalues: RobloxTranslator (upval), PublishInfoList (upval), AvatarPartGrid (upval)
        return Roact.createFragment({
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = u92,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
            UIPadding = Roact.createElement(
                "UIPadding",
                {PaddingBottom = u92, PaddingTop = u92}
            ),
            EmbeddedPreview = Roact.createElement(
                ObjectViewport,
                {
                    useFullBodyCameraSettings = true,
                    fieldOfView = 30,
                    LayoutOrder = 1,
                    isHumanoidModel = true,
                    openPreviewView = self.openPreviewView,
                    model = self.props.humanoidModel,
                    isLoading = u4,
                }
            ),
            DescriptionInput = Roact.createElement(
                LabeledTextBox,
                {
                    LayoutOrder = 2,
                    centerText = false,
                    maxLength = 1000,
                    textBoxHeight = 104,
                    labelText = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Description"),
                    defaultText = self.state.description,
                    onTextUpdated = self.onDescriptionUpdated,
                    invalidInputText = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.InvalidDescription"),
                }
            ),
            InfoList = Roact.createElement(
                PublishInfoList,
                {
                    LayoutOrder = 3,
                    typeName = RobloxTranslator:FormatByKey("Feature.Catalog.Label.Body"),
                }
            ),
            AvatarPartGrid = Roact.createElement(
                AvatarPartGrid,
                {
                    LayoutOrder = 4,
                    humanoidModel = self.props.humanoidModel,
                    name = self.state.name,
                    screenSize = self.props.screenSize,
                }
            ),
        })
    end)
end

function v1.render(a1)
    -- Line: 244
    -- upvalues: Players (val), Roact (val), BasePublishPrompt (val), RobloxTranslator (val)
    assert(Players, "Players must not be nil")
    return Roact.createElement(
        BasePublishPrompt,
        {
            delayInputSeconds = 3,
            promptBody = a1:renderPromptBody(),
            screenSize = a1.props.screenSize,
            showingPreviewView = a1.state.showingPreviewView,
            closePreviewView = a1.closePreviewView,
            asset = a1.props.humanoidModel,
            nameLabel = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.BodyName"),
            defaultName = a1.state.name,
            titleText = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.BuyCreation"),
            onNameUpdated = a1.onNameUpdated,
            canSubmit = a1.canSubmit,
            onSubmit = a1.onSubmit,
            priceInRobux = a1.props.priceInRobux,
            showTopScrim = a1.state.showTopScrim,
        }
    )
end

if FFlagUseSignalsForPublishAssetPrompt then
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 282
        return {
            humanoidModel = a1.getHumanoidModel(a2),
            guid = a1.getGuid(a2),
            scopes = a1.getScopes(a2),
            priceInRobux = a1.getPriceInRobux(a2),
            SetPromptVisibility = a1.setPromptVisibility,
        }
    end)(v1))
end

return (RoactRodux.connect(
    function(a1) -- Line: 265
        return {
            humanoidModel = a1.promptRequest.promptInfo.humanoidModel,
            guid = a1.promptRequest.promptInfo.guid,
            scopes = a1.promptRequest.promptInfo.scopes,
            priceInRobux = a1.promptRequest.promptInfo.priceInRobux,
        }
    end,
    function(a1) -- Line: 274; upvalues: SetPromptVisibility (val)
        return {
            SetPromptVisibility = function(a1_2) -- Line: 276; upvalues: a1 (val), SetPromptVisibility (upval)
                a1(SetPromptVisibility(a1_2))
            end,
        }
    end
)(v1))
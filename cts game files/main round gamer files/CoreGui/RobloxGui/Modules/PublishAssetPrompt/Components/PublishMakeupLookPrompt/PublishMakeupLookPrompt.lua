-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishMakeupLookPrompt.PublishMakeupLookPrompt
-- Decompile time: 10.55 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local mutedError = require(CorePackages.Workspace.Packages.Loggers).mutedError
local Parent = script.Parent.Parent
local BasePublishPrompt = require(Parent.BasePublishPrompt)
local ObjectViewport = require(Parent.Common.ObjectViewport)
local LabeledTextBox = require(Parent.Common.LabeledTextBox)
local PublishInfoList = require(Parent.Common.PublishInfoList)
local MakeupPartGrid = require(Parent.Common.MakeupPartGrid)
local MakeupPreviewUtils = require(script.Parent.Parent.Parent.MakeupPreviewUtils)
local PurchasePrompt = require(CorePackages.Workspace.Packages.PurchasePrompt)
local PublishAssetAnalytics = PurchasePrompt.PublishAssetAnalytics
local Actions = script.Parent.Parent.Parent.Actions
local SetPromptVisibility = require(Actions.SetPromptVisibility)
local u91 = UDim.new(0, 20)
local v1 = Roact.PureComponent:extend("PublishMakeupLookPrompt")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    accessoryInstance = t.optional(t.union(t.instanceIsA("Folder"), t.instanceIsA("Decal"))),
    makeupEntries = t.optional(t.table),
    guid = t.any,
    scopes = t.any,
    priceInRobux = t.optional(t.number),
    SetPromptVisibility = t.callback,
})

function v1.init(a1)
    -- Line: 50
    -- upvalues: Players (val), PublishAssetAnalytics (val), PurchasePrompt (val), mutedError (val)
    local LocalPlayer = Players.LocalPlayer
    assert(LocalPlayer, "LocalPlayer must not be nil")

    a1:setState({
        showingPreviewView = false,
        isNameValid = true,
        isDescValid = true,
        showTopScrim = false,
        purchasePromptReady = true,
        name = LocalPlayer.Name .. "'s Makeup",
        description = LocalPlayer.Name .. "'s Makeup",
    })

    function a1.openPreviewView() -- Line: 65; upvalues: PublishAssetAnalytics (upval), a1 (val)
        PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Expand)
        a1:setState({showingPreviewView = true})
    end

    function a1.closePreviewView() -- Line: 70; upvalues: a1 (val)
        a1:setState({showingPreviewView = false})
    end

    function a1.canSubmit() -- Line: 74; upvalues: a1 (val)
        local isNameValid = a1.state.isNameValid

        if isNameValid then
            isNameValid = a1.state.isDescValid

            if isNameValid then
                isNameValid = false

                if a1.props.accessoryInstance ~= nil then
                    isNameValid = a1.state.purchasePromptReady
                end
            end
        end

        return isNameValid
    end

    function a1.onSubmit()
        -- Line: 81
        -- upvalues: PublishAssetAnalytics (upval), a1 (val), PurchasePrompt (upval), mutedError (upval)
        PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Buy)

        local v1 = {name = a1.state.name, description = a1.state.description}

        if PurchasePrompt.initiateAvatarCreationFeePurchase then
            PurchasePrompt.initiateAvatarCreationFeePurchase(v1, a1.props.guid, a1.state.previewModel, a1.props.priceInRobux)
            return
        end

        mutedError("PurchasePrompt.initiateAvatarCreationFeePurchase is not available")
    end

    function a1.onNameUpdated(a1_2, a2) -- Line: 101; upvalues: a1 (val), PublishAssetAnalytics (upval)
        a1:setState({name = a1_2, isNameValid = a2})

        if not a1.sentNameFieldTouched then
            a1.sentNameFieldTouched = true
            PublishAssetAnalytics.sendFieldTouched(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Name)
        end
    end

    function a1.onDescriptionUpdated(a1_2, a2) -- Line: 109; upvalues: a1 (val), PublishAssetAnalytics (upval)
        a1:setState({description = a1_2, isDescValid = a2})

        if not a1.sentDescriptionFieldTouched then
            a1.sentDescriptionFieldTouched = true
            PublishAssetAnalytics.sendFieldTouched(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.Description)
        end
    end

    function a1.onWindowStateChanged(a1_2) -- Line: 117; upvalues: a1 (val)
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

    function a1.onPromptStateSetToNone() -- Line: 131; upvalues: a1 (val)
        a1:setState({purchasePromptReady = true})
    end
end

function v1:updatePreviewModel() -- Line: 136; upvalues: MakeupPreviewUtils (val)
    local accessoryInstance = self.props.accessoryInstance

    if accessoryInstance and accessoryInstance:IsA("Folder") then
        local makeupEntries = self.props.makeupEntries
        task.spawn(function()
            -- Line: 144
            -- upvalues: MakeupPreviewUtils (upval), accessoryInstance (val), makeupEntries (val), self (val)
            local v1 = MakeupPreviewUtils.compositeMakeupFolder(accessoryInstance)
            local v2 = MakeupPreviewUtils.getFolderAccessories(accessoryInstance, makeupEntries)

            if not v1 and #v2 == 0 then
                return
            end

            if not self.isMounted then
                return
            end

            local v3 = MakeupPreviewUtils.createMakeupHeadPreview(v1, Enum.AvatarAssetType.FaceMakeup, v2)

            if v3 and self.isMounted then
                local previewModel = self.state.previewModel
                self:setState(
                    {previewModel = v3},
                    function() -- Line: 155; upvalues: previewModel (val)
                        if previewModel then
                            previewModel:Destroy()
                        end
                    end
                )
            end
        end)
    end
end

function v1.didMount(a1) -- Line: 164; upvalues: PurchasePrompt (val), mutedError (val), PublishAssetAnalytics (val)
    a1.isMounted = true
    a1:updatePreviewModel()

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

function v1.didUpdate(a1, a2) -- Line: 185
    if a2.accessoryInstance ~= a1.props.accessoryInstance then
        a1:updatePreviewModel()
    end
end

function v1.willUnmount(a1) -- Line: 191; upvalues: mutedError (val)
    a1.isMounted = false

    if a1.state.previewModel then
        a1.state.previewModel:Destroy()
    end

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
    -- Line: 211
    -- upvalues: Roact (val), u91 (val), ObjectViewport (val), LabeledTextBox (val), RobloxTranslator (val)
    -- upvalues: PublishInfoList (val), MakeupPartGrid (val)
    local previewModel = self.state.previewModel
    return Roact.createFragment({
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = u91,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {PaddingBottom = u91, PaddingTop = u91}
        ),
        EmbeddedPreview = Roact.createElement(
            ObjectViewport,
            {
                useFullBodyCameraSettings = false,
                fieldOfView = 30,
                LayoutOrder = 1,
                isMakeupPreview = true,
                openPreviewView = self.openPreviewView,
                model = previewModel,
                isLoading = previewModel == nil,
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
                typeName = RobloxTranslator:FormatByKey("Feature.Catalog.Label.Makeup"),
            }
        ),
        MakeupGrid = Roact.createElement(
            MakeupPartGrid,
            {
                LayoutOrder = 4,
                makeupFolder = self.props.accessoryInstance,
                makeupEntries = self.props.makeupEntries,
                name = self.state.name,
                screenSize = self.props.screenSize,
            }
        ),
    })
end

function v1.render(a1) -- Line: 258; upvalues: Roact (val), BasePublishPrompt (val), RobloxTranslator (val)
    return Roact.createElement(
        BasePublishPrompt,
        {
            isMakeupPreview = true,
            delayInputSeconds = 3,
            promptBody = a1:renderPromptBody(),
            screenSize = a1.props.screenSize,
            showingPreviewView = a1.state.showingPreviewView,
            closePreviewView = a1.closePreviewView,
            asset = a1.state.previewModel,
            nameLabel = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Name"),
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
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 296
        return {
            accessoryInstance = a1.getAccessoryInstance(a2),
            guid = a1.getGuid(a2),
            scopes = a1.getScopes(a2),
            priceInRobux = a1.getPriceInRobux(a2),
            makeupEntries = a1.getMakeupEntries(a2),
            SetPromptVisibility = a1.setPromptVisibility,
        }
    end)(v1))
end

return (RoactRodux.connect(
    function(a1) -- Line: 278
        return {
            accessoryInstance = a1.promptRequest.promptInfo.accessoryInstance,
            guid = a1.promptRequest.promptInfo.guid,
            scopes = a1.promptRequest.promptInfo.scopes,
            priceInRobux = a1.promptRequest.promptInfo.priceInRobux,
            makeupEntries = a1.promptRequest.promptInfo.makeupEntries,
        }
    end,
    function(a1) -- Line: 288; upvalues: SetPromptVisibility (val)
        return {
            SetPromptVisibility = function(a1_2) -- Line: 290; upvalues: a1 (val), SetPromptVisibility (upval)
                a1(SetPromptVisibility(a1_2))
            end,
        }
    end
)(v1))
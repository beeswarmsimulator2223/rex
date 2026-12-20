-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAssetPromptSingleStep
-- Decompile time: 15.46 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local ExperienceAuthService = game:GetService("ExperienceAuthService")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local LocalPlayer = Players.LocalPlayer
local NameTextBox = require(script.Parent.Common.NameTextBox)
local AssetDescriptionTextBox = require(script.Parent.AssetDescriptionTextBox)
local ImagePreview = require(script.Parent.ImagePreview)
local ObjectViewport = require(script.Parent.ObjectViewport)
local CloseOpenPrompt = require(script.Parent.Parent.Actions.CloseOpenPrompt)
local u97 = {
    [Enum.AssetType.TShirtAccessory] = true,
    [Enum.AssetType.ShirtAccessory] = true,
    [Enum.AssetType.PantsAccessory] = true,
    [Enum.AssetType.JacketAccessory] = true,
    [Enum.AssetType.SweaterAccessory] = true,
    [Enum.AssetType.ShortsAccessory] = true,
    [Enum.AssetType.LeftShoeAccessory] = true,
    [Enum.AssetType.RightShoeAccessory] = true,
    [Enum.AssetType.DressSkirtAccessory] = true,
    [Enum.AssetType.HairAccessory] = true,
}
local u123 = game:DefineFastFlag("SendConsentDeniedOnCancel", false)
local EngineFeature = game:GetEngineFeature("EnableImagePublish")
local v1 = Roact.PureComponent:extend("PublishAssetPromptSingleStep")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    assetInstance = t.Instance,
    assetType = t.enum(Enum.AssetType),
    guid = t.any,
    scopes = t.any,
    closePrompt = t.callback,
})

function v1:getDefaultText() -- Line: 88; upvalues: RobloxTranslator (val), LocalPlayer (val)
    if self.props.assetType == Enum.AssetType.Model then
        return RobloxTranslator:FormatByKey(
            "CoreScripts.PublishAssetPrompt.PackagesDefaultName",
            {RBX_NAME = LocalPlayer and LocalPlayer.Name or ""}
        )
    end

    return ""
end

function v1.init(a1) -- Line: 98; upvalues: ExperienceAuthService (val), Roact (val)
    a1.assetName = a1:getDefaultText()
    a1.assetDescription = a1:getDefaultText()
    a1.defaultName = a1.assetName

    a1:setState({isPublishNameValid = string.match(a1.assetName, "^%s*$") == nil})

    function a1.closePrompt() -- Line: 108; upvalues: a1 (val)
        a1.props.closePrompt()
    end

    function a1.denyAndClose() -- Line: 112; upvalues: ExperienceAuthService (upval), a1 (val)
        ExperienceAuthService:ScopeCheckUIComplete(
            a1.props.guid,
            a1.props.scopes,
            Enum.ScopeCheckResult.ConsentDenied,
            {}
        )

        a1.closePrompt()
    end

    function a1.confirmAndUpload() -- Line: 122; upvalues: a1 (val), ExperienceAuthService (upval)
        if not a1.state.isPublishNameValid then
            return
        end

        local v1 = {assetName = a1.assetName, assetDescription = a1.assetDescription}
        ExperienceAuthService:ScopeCheckUIComplete(a1.props.guid, a1.props.scopes, Enum.ScopeCheckResult.ConsentAccepted, v1)
        a1.closePrompt()
    end

    function a1.onAssetNameUpdated(a1_2, a2) -- Line: 141; upvalues: a1 (val)
        if a2 then
            a1.assetName = a1_2
        end

        a1:setState({isPublishNameValid = a2})
    end

    function a1.onAssetDescriptionUpdated(a1_2) -- Line: 150; upvalues: a1 (val)
        a1.assetDescription = a1_2
    end

    a1.nameTextBoxRef = Roact.createRef()
    a1.descriptionTextBoxRef = Roact.createRef()
end

function v1.renderMiddle(a1, a2)
    -- Line: 158
    -- upvalues: withStyle (val), EngineFeature (val), Roact (val), RoactGamepad (val), ImagePreview (val)
    -- upvalues: ObjectViewport (val), normalizeFontFace (val), NameTextBox (val), AssetDescriptionTextBox (val)
    return withStyle(function(a1_2)
        -- Line: 159
        -- upvalues: EngineFeature (upval), a1 (val), Roact (upval), RoactGamepad (upval), ImagePreview (upval)
        -- upvalues: ObjectViewport (upval), normalizeFontFace (upval), a2 (val), NameTextBox (upval)
        -- upvalues: AssetDescriptionTextBox (upval)
        local Theme = a1_2.Theme
        local v1 = EngineFeature

        if v1 then
            v1 = false

            if a1.props.assetType == Enum.AssetType.Image then
                v1 = a1.props.assetInstance:IsA("Decal")
            end
        end

        local createElement = Roact.createElement
        local Frame = RoactGamepad.Focusable.Frame
        local v2 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 150),
            defaultChild = a1.nameTextBoxRef,
        }
        v2[Roact.Ref] = a1.middleContentRef
        local v3 = {
            UISizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MinSize = Vector2.new(200, 200)}
            ),
        }
        local createElement_3 = Roact.createElement
        local v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -50)}
        local v5 = {}
        local createElement_4 = Roact.createElement
        local v6 = {BackgroundTransparency = 1, Size = UDim2.new(0.4, 0, 1, 0)}
        local v7 = {
            ImagePreview = if not v1 then
                nil
            else
                Roact.createElement(
                    ImagePreview,
                    {
                        autoRotateSeconds = 6,
                        imageContent = a1.props.assetInstance.TextureContent,
                    }
                ),
        }
        local v8 = not v1
            and Roact.createElement(
                ObjectViewport,
                {model = a1.props.assetInstance}
            )
            or nil
        v7.ObjectViewport = v8
        v5.ViewportParent = createElement_4("Frame", v6, v7)
        v5.NameDescriptionFields = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.6, -10, 1, 0),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
            },
            {
                NameLabel = Roact.createElement(
                    "TextLabel",
                    {
                        TextSize = 12,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 15),
                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                        Text = a2.name,
                        TextColor3 = Theme.TextDefault.Color,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
                NameInput = Roact.createElement(
                    NameTextBox,
                    {
                        Size = UDim2.new(1, 0, 0, 30),
                        Position = UDim2.new(0, 0, 0, 15),
                        onNameUpdated = a1.onAssetNameUpdated,
                        nameTextBoxRef = a1.nameTextBoxRef,
                        NextSelectionDown = a1.descriptionTextBoxRef,
                        defaultName = a1.defaultName,
                    }
                ),
                DescriptionLabel = Roact.createElement(
                    "TextLabel",
                    {
                        TextSize = 12,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 15),
                        Position = UDim2.new(0, 0, 0, 60),
                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                        Text = a2.description,
                        TextColor3 = Theme.TextDefault.Color,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
                DescriptionInput = Roact.createElement(
                    AssetDescriptionTextBox,
                    {
                        Size = UDim2.new(1, 0, 0, 80),
                        Position = UDim2.new(0, 0, 0, 75),
                        onAssetDescriptionUpdated = a1.onAssetDescriptionUpdated,
                        descriptionTextBoxRef = a1.descriptionTextBoxRef,
                        NextSelectionUp = a1.nameTextBoxRef,
                        defaultDescription = a1.assetDescription,
                    }
                ),
            }
        )
        v3.TopSection = createElement_3("Frame", v4, v5)
        v3.Disclaimer = Roact.createElement(
            "TextLabel",
            {
                TextSize = 12,
                BackgroundTransparency = 1,
                TextWrapped = true,
                Size = UDim2.new(1, 0, 0, 50),
                TextYAlignment = Enum.TextYAlignment.Center,
                Text = a2.disclaimer,
                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                TextColor3 = Theme.TextEmphasis.Color,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
            }
        )

        return createElement(Frame, v2, v3)
    end)
end

function v1:renderAlertLocalized(a2)
    -- Line: 257
    -- upvalues: Roact (val), InteractiveAlert (val), u123 (val), ButtonType (val)
    local createElement = Roact.createElement
    local v1 = {isMiddleContentFocusable = true, title = a2.title}
    local v2 = {}
    local v3 = {}
    local v4 = {isDefaultChild = true}
    local v5 = {}
    local denyAndClose = if not u123 then self.closePrompt else self.denyAndClose
    v5.onActivated = denyAndClose
    v5.text = a2.cancel
    v4.props = v5
    v5 = {
        isDefaultChild = false,
        buttonType = ButtonType.PrimarySystem,
        props = {
            isDelayedInput = true,
            enableInputDelayed = true,
            delayInputSeconds = 6,
            onActivated = self.confirmAndUpload,
            text = a2.submit,
            isDisabled = not self.state.isPublishNameValid,
        },
    }
    v3[1] = v4
    v3[2] = v5
    v2.buttons = v3
    v1.buttonStackInfo = v2

    function v1.middleContent() -- Line: 283; upvalues: self (val), a2 (val)
        return self:renderMiddle(a2)
    end

    v1.screenSize = self.props.screenSize
    v1.defaultChildRef = self.props.defaultChildRef

    return (createElement(InteractiveAlert, v1))
end

local function IsLayeredClothingType(a1) -- Line: 294; upvalues: u97 (val)
    if u97[a1] == true then
        return true
    end

    return false
end

local function GetLocalizedStringsForAssetType(a1) -- Line: 302; upvalues: RobloxTranslator (val), u97 (val)
    local v1 = {
        name = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Name"),
        description = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Description"),
        invalidName = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.InvalidName"),
        invalidDescription = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.InvalidDescription"),
        cancel = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Cancel"),
        submit = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Submit"),
    }

    if not (u97[a1] ~= true) then
        v1.title = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.TitleTextClothing")
        v1.disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.DisclaimerAvatar")

        return v1
    end

    if a1 == Enum.AssetType.EmoteAnimation then
        v1.title = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.TitleTextEmote")
        v1.disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.DisclaimerEmote")

        return v1
    end

    if a1 == Enum.AssetType.Model then
        v1.title = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.TitleTextModel")
        v1.disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.DisclaimerModel")

        return v1
    end

    if a1 == Enum.AssetType.Package then
        v1.title = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.TitleTextPackage")
        v1.disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.DisclaimerModel")

        return v1
    end

    if a1 == Enum.AssetType.Image then
        v1.title = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.TitleTextImage")
        v1.disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.DisclaimerImage")
    end

    return v1
end

function v1.render(a1) -- Line: 334; upvalues: GetLocalizedStringsForAssetType (val)
    return a1:renderAlertLocalized((GetLocalizedStringsForAssetType(a1.props.assetType)))
end

if FFlagUseSignalsForPublishAssetPrompt then
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 356
        return {
            assetInstance = a1.getAssetInstance(a2),
            assetType = a1.getAssetType(a2),
            guid = a1.getGuid(a2),
            scopes = a1.getScopes(a2),
            closePrompt = a1.closeOpenPrompt,
        }
    end)(v1))
end

return (RoactRodux.connect(
    function(a1) -- Line: 339
        return {
            assetInstance = a1.promptRequest.promptInfo.assetInstance,
            assetType = a1.promptRequest.promptInfo.assetType,
            guid = a1.promptRequest.promptInfo.guid,
            scopes = a1.promptRequest.promptInfo.scopes,
        }
    end,
    function(a1) -- Line: 348; upvalues: CloseOpenPrompt (val)
        return {
            closePrompt = function() -- Line: 350; upvalues: a1 (val), CloseOpenPrompt (upval)
                return a1(CloseOpenPrompt())
            end,
        }
    end
)(v1))
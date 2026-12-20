-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.TryOnButton
-- Decompile time: 5.95 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Parent = script.Parent.Parent
local Colors = require(Parent.Colors)
local Constants = require(Parent.Constants)
local SetTryingOnInfo = require(Parent.Actions.SetTryingOnInfo)
local TryOnItem = require(Parent.Thunks.TryOnItem)
local getSelectionImageObjectRounded = require(Parent.getSelectionImageObjectRounded)
local TryOn = require(script.Parent.Common.ControllerShortcutKeycodes).TryOn
local v1 = Roact.PureComponent:extend("TryOnButton")

function v1.init(a1)
    -- Line: 22
    -- upvalues: getSelectionImageObjectRounded (val), ContextActionService (val), TryOn (val)
    a1.selectedImage = getSelectionImageObjectRounded()
    ContextActionService:BindCoreAction(
        "TryOnGamepadShortcut",
        function(a1_2, a2, a3) -- Line: 25; upvalues: a1 (val)
            if a2 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            a1:activateButton()

            return Enum.ContextActionResult.Sink
        end,
        false,
        TryOn
    )
end

function v1:activateButton() -- Line: 34; upvalues: Constants (val)
    if not self.props.showTryOn then
        return
    end

    local assetInfo = self.props.assetInfo
    local tryOnItem = self.props.tryOnItem
    local takeOffItem = self.props.takeOffItem
    local tryingOn = self.props.tryingOnInfo.tryingOn
    local partOfBundleAndOffsale = self.props.partOfBundleAndOffsale
    local bundleId = self.props.bundleId
    local localPlayerModel = assetInfo

    if localPlayerModel then
        localPlayerModel = self.props.localPlayerModel

        if localPlayerModel then
            localPlayerModel = false

            if Constants.LayeredAssetTypes[assetInfo.assetTypeId] ~= nil then
                localPlayerModel = self.props.localPlayerModel.Humanoid.RigType
                    == Enum.HumanoidRigType.R6
            end
        end
    end

    if not localPlayerModel then
        if tryingOn then
            takeOffItem()
            return
        end

        tryOnItem(true, assetInfo.assetId, assetInfo.assetTypeId, partOfBundleAndOffsale, bundleId)
    end
end

function v1.willUnmount(a1) -- Line: 61; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("TryOnGamepadShortcut")
end

function v1.render(a1)
    -- Line: 65
    -- upvalues: Constants (val), Roact (val), Colors (val), RobloxTranslator (val), AppFonts (val)
    local tryingOn = a1.props.tryingOnInfo.tryingOn
    local showTryOn = a1.props.showTryOn
    local locale = a1.props.locale
    local assetInfo = a1.props.assetInfo
    local tryOnButtonRef = a1.props.tryOnButtonRef
    local localPlayerModel = assetInfo

    if localPlayerModel then
        localPlayerModel = a1.props.localPlayerModel

        if localPlayerModel then
            localPlayerModel = false

            if Constants.LayeredAssetTypes[assetInfo.assetTypeId] ~= nil then
                localPlayerModel = a1.props.localPlayerModel.Humanoid.RigType
                    == Enum.HumanoidRigType.R6
            end
        end
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Image = "rbxasset://textures/ui/InspectMenu/Button_outline.png",
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(0.5, -32, 0, 44),
        Visible = showTryOn,
        ImageTransparency = if not localPlayerModel then 0 else 0.5,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(5, 5, 120, 20),
    }
    local v2 = {
        SelectionGainedImage = Roact.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Visible = false,
                Image = "rbxasset://textures/ui/InspectMenu/Button_white.png",
                Size = UDim2.new(1, 0, 1, 0),
                ImageColor3 = Colors.Pumice,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = RobloxTranslator:FormatByKeyForLocale(if not tryingOn then "InGame.InspectMenu.Action.TryOn" else "InGame.InspectMenu.Action.TakeOff", locale),
        Font = AppFonts.default:getDefault(),
        TextSize = 16,
        TextColor3 = Colors.White,
        TextTransparency = if not localPlayerModel then 0 else 0.5,
        SelectionImageObject = a1.selectedImage,
        ZIndex = 2,
    }

    v3[Roact.Event.SelectionGained] = function(a1) -- Line: 114; upvalues: Colors (upval)
        a1.Parent.SelectionGainedImage.Visible = true
        a1.TextColor3 = Colors.Carbon
    end

    v3[Roact.Event.SelectionLost] = function(a1) -- Line: 118; upvalues: Colors (upval)
        a1.Parent.SelectionGainedImage.Visible = false
        a1.TextColor3 = Colors.White
    end

    v3[Roact.Ref] = tryOnButtonRef

    v3[Roact.Event.Activated] = function() -- Line: 123; upvalues: a1 (val)
        a1:activateButton()
    end

    v2.TryOnTextKey = createElement_3("TextButton", v3)

    return createElement("ImageLabel", v1, v2)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 130
        return {
            locale = a1.locale,
            view = a1.view,
            assetInfo = a1.assets[a1.detailsInformation.assetId],
            bundleInfo = a1.bundles,
            tryingOnInfo = a1.tryingOnInfo,
        }
    end,
    function(a1) -- Line: 140; upvalues: TryOnItem (val), SetTryingOnInfo (val)
        return {
            tryOnItem = function(a1_2, a2, a3, a4, a5) -- Line: 142; upvalues: a1 (val), TryOnItem (upval)
                a1(TryOnItem(a1_2, a2, a3, a4, a5))
            end,
            takeOffItem = function() -- Line: 145; upvalues: a1 (val), SetTryingOnInfo (upval)
                a1(SetTryingOnInfo(false, nil, nil))
            end,
        }
    end
)(v1)
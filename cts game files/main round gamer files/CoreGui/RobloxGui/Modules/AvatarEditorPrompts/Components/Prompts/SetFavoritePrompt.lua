-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.SetFavoritePrompt
-- Decompile time: 5.48 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local LoadableImage = UIBlox.App.Loading.LoadableImage
local Parent = script.Parent.Parent.Parent
local PerformSetFavorite = require(Parent.Thunks.PerformSetFavorite)
local SignalSetFavoritePermissionDenied = require(Parent.Thunks.SignalSetFavoritePermissionDenied)
local u73 = game:DefineFastFlag("CloseFavoritePromptWithB", false)
local v1 = Roact.PureComponent:extend("SetFavoritePrompt")
v1.validateProps = t.strictInterface({
    itemId = t.integer,
    itemType = t.enum(Enum.AvatarItemType),
    itemName = t.string,
    shouldFavorite = t.boolean,
    screenSize = t.Vector2,
    performSetFavorite = t.callback,
    signalSetFavoritePermissionDenied = t.callback,
})

function v1.init(a1)
    -- Line: 42
    -- upvalues: Roact (val), LoadableImage (val), u73 (val), GuiService (val), ContextActionService (val)
    function a1.renderAlertMiddleContent() -- Line: 43; upvalues: a1 (val), Roact (upval), LoadableImage (upval)
        local v1 = nil

        if a1.props.itemType == Enum.AvatarItemType.Asset then
            v1 = "Asset"
        elseif a1.props.itemType == Enum.AvatarItemType.Bundle then
            v1 = "BundleThumbnail"
        end

        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 150)},
            {
                Thumnail = Roact.createElement(
                    LoadableImage,
                    {
                        BackgroundTransparency = 1,
                        useShimmerAnimationWhileLoading = true,
                        showFailedStateWhenLoadingFailed = true,
                        Position = UDim2.fromScale(0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Size = UDim2.fromOffset(150, 150),
                        Image = "rbxthumb://type=" .. v1 .. "&id=" .. a1.props.itemId .. "&w=150&h=150",
                    }
                ),
            }
        )
    end

    if u73 then
        a1.menuKey = "favorite_prompt_" .. a1.props.itemId
        GuiService:SetMenuIsOpen(true, a1.menuKey)

        local menuKey_2 = a1.menuKey
        local ButtonB = Enum.KeyCode.ButtonB
        local Escape = Enum.KeyCode.Escape

        ContextActionService:BindCoreAction(
            menuKey_2,
            function(a1_2, a2, a3) -- Line: 73; upvalues: a1 (val)
                if a2 ~= Enum.UserInputState.End then
                    return Enum.ContextActionResult.Pass
                end

                a1.props.signalSetFavoritePermissionDenied()

                return Enum.ContextActionResult.Sink
            end,
            false,
            ButtonB,
            Escape
        )
    end
end

function v1.willUnmount(a1) -- Line: 83; upvalues: u73 (val), GuiService (val), ContextActionService (val)
    if u73 then
        GuiService:SetMenuIsOpen(false, a1.menuKey)
        ContextActionService:UnbindCoreAction(a1.menuKey)
    end
end

function v1.render(a1)
    -- Line: 90
    -- upvalues: RobloxTranslator (val), Roact (val), InteractiveAlert (val), ButtonType (val)
    local v1, v2

    if not a1.props.shouldFavorite then
        v1 = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.UnfavouriteItemPromptTitle")
        v2 = RobloxTranslator:FormatByKey(
            "CoreScripts.AvatarEditorPrompts.UnfavouriteItemPromptText",
            {RBX_NAME = a1.props.itemName}
        )
    else
        v1 = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.FavouriteItemPromptTitle")
        v2 = RobloxTranslator:FormatByKey(
            "CoreScripts.AvatarEditorPrompts.FavouriteItemPromptText",
            {RBX_NAME = a1.props.itemName}
        )
    end

    return Roact.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            title = v1,
            bodyText = v2,
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalSetFavoritePermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.FavouriteItemPromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            isDelayedInput = true,
                            enableInputDelayed = true,
                            delayInputSeconds = 3,
                            onActivated = a1.props.performSetFavorite,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.FavouriteItemPromptYes"),
                        },
                    },
                },
            },
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.props.screenSize,
            middleContent = a1.renderAlertMiddleContent,
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 137
        return {
            itemId = a1.promptInfo.itemId,
            itemType = a1.promptInfo.itemType,
            itemName = a1.promptInfo.itemName,
            shouldFavorite = a1.promptInfo.shouldFavorite,
            screenSize = a1.screenSize,
        }
    end,
    function(a1) -- Line: 147; upvalues: PerformSetFavorite (val), SignalSetFavoritePermissionDenied (val)
        return {
            performSetFavorite = function() -- Line: 149; upvalues: a1 (val), PerformSetFavorite (upval)
                return a1(PerformSetFavorite)
            end,
            signalSetFavoritePermissionDenied = function() -- Line: 153; upvalues: a1 (val), SignalSetFavoritePermissionDenied (upval)
                return a1(SignalSetFavoritePermissionDenied)
            end,
        }
    end
)(v1)
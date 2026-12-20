-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.SaveAvatarPrompt
-- Decompile time: 5.94 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local HumanoidViewport = require(Parent_2.HumanoidViewport)
local ItemsList = require(Parent_2.ItemsList)
local SignalSaveAvatarPermissionDenied = require(Parent.Thunks.SignalSaveAvatarPermissionDenied)
local PerformSaveAvatar = require(Parent.Thunks.PerformSaveAvatar)
local GetConformedHumanoidDescription = require(Parent.GetConformedHumanoidDescription)
local v1 = Roact.PureComponent:extend("SaveAvatarPrompt")
v1.validateProps = t.strictInterface({
    gameName = t.string,
    screenSize = t.Vector2,
    humanoidDescription = t.instanceOf("HumanoidDescription"),
    rigType = t.enum(Enum.HumanoidRigType),
    performSaveAvatar = t.callback,
    signalSaveAvatarPermissionDenied = t.callback,
})

function v1.init(a1) -- Line: 47; upvalues: Roact (val), ItemsList (val), HumanoidViewport (val)
    a1.mounted = false
    a1:setState({getConformedDescriptionFailed = false, itemListScrollable = false})

    a1.middleContentRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(UDim2.new(1, 0, 0, 200))
    a1.contentSize = v1
    a1.updateContentSize = v2

    function a1.onAlertSizeChanged(a1_2) -- Line: 59; upvalues: a1 (val)
        local AbsoluteSize = a1_2.AbsoluteSize

        if not a1.middleContentRef:getValue() then
            return
        end

        local Y = a1.middleContentRef:getValue().AbsoluteSize.Y
        local v1 = AbsoluteSize.Y - Y
        local v2 = a1.props.screenSize.Y - 60 - v1
        local v3 = a1.middleContentRef:getValue().AbsoluteSize.X / 2 - 10 + 80

        if v3 < v2 then
            v2 = v3
        end

        if Y ~= v2 then
            a1.updateContentSize(UDim2.new(1, 0, 0, v2))
        end
    end

    function a1.itemListScrollableUpdated(a1_2, a2) -- Line: 82; upvalues: a1 (val)
        if a2 == a1.contentSize:getValue().Y.Offset then
            a1:setState({itemListScrollable = a1_2})
        end
    end

    function a1.retryLoadDescription() -- Line: 90; upvalues: a1 (val)
        a1:setState({getConformedDescriptionFailed = false})
        a1:getConformedHumanoidDescription()
    end

    function a1.renderAlertMiddleContent()
        -- Line: 98
        -- upvalues: a1 (val), Roact (upval), ItemsList (upval), HumanoidViewport (upval)
        local conformedHumanoidDescription = a1.state.conformedHumanoidDescription
        local getConformedDescriptionFailed = a1.state.getConformedDescriptionFailed
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, Size = a1.contentSize}
        v1[Roact.Ref] = a1.middleContentRef

        return createElement(
            "Frame",
            v1,
            {
                ItemsListFrame = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(0.45, 1)},
                    {
                        ItemsList = Roact.createElement(
                            ItemsList,
                            {
                                humanoidDescription = conformedHumanoidDescription,
                                retryLoadDescription = a1.retryLoadDescription,
                                loadingFailed = getConformedDescriptionFailed,
                                itemListScrollableUpdated = a1.itemListScrollableUpdated,
                            }
                        ),
                    }
                ),
                HumanoidViewportFrame = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.55, 1),
                        Position = UDim2.fromScale(0.45, 0),
                    },
                    {
                        UIPadding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 5),
                                PaddingRight = UDim.new(0, 5),
                            }
                        ),
                        HumanoidViewport = Roact.createElement(
                            HumanoidViewport,
                            {
                                humanoidDescription = conformedHumanoidDescription,
                                loadingFailed = getConformedDescriptionFailed,
                                retryLoadDescription = a1.retryLoadDescription,
                                rigType = a1.props.rigType,
                            }
                        ),
                    }
                ),
                UISizeConstraint = Roact.createElement(
                    "UISizeConstraint",
                    {MaxSize = a1.contentMaxSize}
                ),
            }
        )
    end
end

function v1.render(a1)
    -- Line: 146
    -- upvalues: Roact (val), InteractiveAlert (val), RobloxTranslator (val), ButtonType (val)
    return Roact.createElement(
        InteractiveAlert,
        {
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.SaveAvatarPromptTitle"),
            bodyText = RobloxTranslator:FormatByKey(
                "CoreScripts.AvatarEditorPrompts.SaveAvatarPromptText",
                {RBX_NAME = a1.props.gameName}
            ),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalSaveAvatarPermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.SaveAvatarPromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = a1.props.performSaveAvatar,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.SaveAvatarPromptYes"),
                        },
                    },
                },
            },
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.props.screenSize,
            middleContent = a1.renderAlertMiddleContent,
            onAbsoluteSizeChanged = a1.onAlertSizeChanged,
            isMiddleContentFocusable = a1.state.itemListScrollable,
        }
    )
end

function v1.getConformedHumanoidDescription(a1, a2) -- Line: 179; upvalues: GetConformedHumanoidDescription (val)
    (GetConformedHumanoidDescription(a2, true)):andThen(
        function(a1_2) -- Line: 181; upvalues: a1 (val)
            if not a1.mounted then
                return
            end

            a1:setState({conformedHumanoidDescription = a1_2})
        end,
        function(a1_2) -- Line: 189; upvalues: a1 (val)
            if not a1.mounted then
                return
            end

            a1:setState({getConformedDescriptionFailed = true})
        end
    )
end

function v1.didMount(a1) -- Line: 200
    a1.mounted = true
    a1:getConformedHumanoidDescription(a1.props.humanoidDescription)
end

function v1.didUpdate(a1, a2, a3) -- Line: 206; upvalues: Roact (val)
    if a1.props.humanoidDescription ~= a2.humanoidDescription then
        a1:setState({getConformedDescriptionFailed = false, conformedHumanoidDescription = Roact.None})
        a1:getConformedHumanoidDescription(a1.props.humanoidDescription)
    end
end

function v1.willUnmount(a1) -- Line: 217
    a1.mounted = false
end

return RoactRodux.connect(
    function(a1) -- Line: 221
        return {
            gameName = a1.gameName,
            screenSize = a1.screenSize,
            humanoidDescription = a1.promptInfo.humanoidDescription,
            rigType = a1.promptInfo.rigType,
        }
    end,
    function(a1) -- Line: 230; upvalues: SignalSaveAvatarPermissionDenied (val), PerformSaveAvatar (val)
        return {
            signalSaveAvatarPermissionDenied = function() -- Line: 232; upvalues: a1 (val), SignalSaveAvatarPermissionDenied (upval)
                return a1(SignalSaveAvatarPermissionDenied)
            end,
            performSaveAvatar = function() -- Line: 236; upvalues: a1 (val), PerformSaveAvatar (upval)
                return a1(PerformSaveAvatar)
            end,
        }
    end
)(v1)
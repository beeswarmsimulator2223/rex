-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.PromptWithAvatarViewport
-- Decompile time: 5.07 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local InteractiveAlert = require(CorePackages.Packages.UIBlox).App.Dialog.Alert.InteractiveAlert
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local HumanoidViewport = require(Parent_2.HumanoidViewport)
local GetConformedHumanoidDescription = require(Parent.GetConformedHumanoidDescription)
local v1 = Roact.PureComponent:extend("PromptWithAvatarViewport")
v1.validateProps = t.strictInterface({
    humanoidDescription = t.instanceOf("HumanoidDescription"),
    rigType = t.enum(Enum.HumanoidRigType),
    title = t.string,
    bodyText = t.optional(t.string),
    buttonStackInfo = t.table,
    screenSize = t.Vector2,
})

function v1.init(a1) -- Line: 41; upvalues: Roact (val)
    a1.mounted = false
    a1.middleContentRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(UDim2.new(1, 0, 0, 200))
    a1.contentSize = v1
    a1.updateContentSize = v2

    a1:setState({getConformedDescriptionFailed = false})

    function a1.onAlertSizeChanged(a1_2) -- Line: 52; upvalues: a1 (val)
        local AbsoluteSize = a1_2.AbsoluteSize

        if not a1.middleContentRef:getValue() then
            return
        end

        local Y = a1.middleContentRef:getValue().AbsoluteSize.Y
        local v1 = AbsoluteSize.Y - Y
        local v2 = a1.props.screenSize.Y - 60 - v1
        local v3 = a1.middleContentRef:getValue().AbsoluteSize.X - 20

        if v3 < v2 then
            v2 = v3
        end

        if Y ~= v2 then
            a1.updateContentSize(UDim2.new(1, 0, 0, v2))
        end
    end

    function a1.retryLoadDescription() -- Line: 74; upvalues: a1 (val)
        a1:setState({getConformedDescriptionFailed = false})
        a1:getConformedHumanoidDescription()
    end
end

function v1:renderAlertMiddleContent() -- Line: 83; upvalues: Roact (val), HumanoidViewport (val)
    local conformedHumanoidDescription = self.state.conformedHumanoidDescription
    local getConformedDescriptionFailed = self.state.getConformedDescriptionFailed
    local createElement = Roact.createElement
    local v1 = {BackgroundTransparency = 1, Size = self.contentSize}
    v1[Roact.Ref] = self.middleContentRef

    return createElement(
        "Frame",
        v1,
        {
            HumanoidViewport = Roact.createElement(
                HumanoidViewport,
                {
                    humanoidDescription = conformedHumanoidDescription,
                    loadingFailed = getConformedDescriptionFailed,
                    retryLoadDescription = self.retryLoadDescription,
                    rigType = self.props.rigType,
                }
            ),
        }
    )
end

function v1.render(a1) -- Line: 102; upvalues: Roact (val), InteractiveAlert (val)
    return Roact.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            title = a1.props.title,
            bodyText = a1.props.bodyText,
            buttonStackInfo = a1.props.buttonStackInfo,
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.props.screenSize,
            middleContent = function() -- Line: 109; upvalues: a1 (val)
                return a1:renderAlertMiddleContent()
            end,
            onAbsoluteSizeChanged = a1.onAlertSizeChanged,
        }
    )
end

function v1.getConformedHumanoidDescription(a1, a2) -- Line: 117; upvalues: GetConformedHumanoidDescription (val)
    (GetConformedHumanoidDescription(a2, true)):andThen(
        function(a1_2) -- Line: 119; upvalues: a1 (val)
            if not a1.mounted then
                return
            end

            a1:setState({conformedHumanoidDescription = a1_2})
        end,
        function(a1_2) -- Line: 127; upvalues: a1 (val)
            if not a1.mounted then
                return
            end

            a1:setState({getConformedDescriptionFailed = true})
        end
    )
end

function v1.didMount(a1) -- Line: 138
    a1.mounted = true
    a1:getConformedHumanoidDescription(a1.props.humanoidDescription)
end

function v1.didUpdate(a1, a2, a3) -- Line: 144; upvalues: Roact (val)
    if a2.humanoidDescription ~= a1.props.humanoidDescription then
        a1:setState({getConformedDescriptionFailed = false, conformedHumanoidDescription = Roact.None})
        a1:getConformedHumanoidDescription(a1.props.humanoidDescription)
    end
end

function v1.willUnmount(a1) -- Line: 155
    a1.mounted = false
end

return (RoactRodux.connect(
    function(a1) -- Line: 159
        return {screenSize = a1.screenSize}
    end,
    nil
)(v1))
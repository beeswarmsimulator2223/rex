-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.Toast
-- Decompile time: 9.57 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local SlidingDirection = require(Parent_2.Core.Animation.Enum.SlidingDirection)
local SlidingContainer = require(Parent_2.Core.Animation.SlidingContainer)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local StateTable = require(Parent_2.StateTable.StateTable)
local ButtonType = require(Parent.Button.Enum.ButtonType)
local AnimationState = require(Parent_4.Enum.AnimationState)
local InformativeToast = require(Parent_4.InformativeToast)
local InteractiveToast = require(Parent_4.InteractiveToast)
local ToastContainer = require(Parent_4.ToastContainer)
local v1 = Roact.PureComponent:extend("Toast")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    duration = t.optional(t.number),
    layoutOrder = t.optional(t.integer),
    position = t.optional(t.UDim2),
    show = t.optional(t.boolean),
    size = t.optional(t.UDim2),
    springOptions = t.optional(t.table),
    toastContent = t.strictInterface({
        buttonText = t.optional(t.string),
        iconColorStyle = t.optional(validateColorInfo),
        iconImage = t.optional(t.union(t.table, t.string, t.callback)),
        iconSize = t.optional(t.Vector2),
        iconChildren = t.optional(t.table),
        onActivated = t.optional(t.callback),
        onAppeared = t.optional(t.callback),
        onDismissed = t.optional(t.callback),
        swipeUpDismiss = t.optional(t.boolean),
        toastSubtitle = t.optional(t.string),
        sequenceNumber = t.optional(t.integer),
        toastTitle = t.string,
        buttonType = t.optional(ButtonType.isEnumValue),
        onTouchSwipeUp = t.optional(t.callback),
    }),
})
v1.defaultProps = {show = true, anchorPoint = Vector2.new(0.5, 0), position = UDim2.new(0.5, 0, 0, 20)}

local function toastContentEqual(a1, a2) -- Line: 90
    if a1.iconColorStyle == a2.iconColorStyle
        and a1.iconImage == a2.iconImage
        and a1.iconSize == a2.iconSize
        and a1.iconChildren == a2.iconChildren
        and a1.onActivated == a2.onActivated
        and a1.onDismissed == a2.onDismissed
        and a1.sequenceNumber == a2.sequenceNumber
        and a1.swipeUpDismiss == a2.swipeUpDismiss
        and a1.toastSubtitle == a2.toastSubtitle
        and a1.toastTitle == a2.toastTitle then
        return true
    end

    return false
end

function v1.init(a1)
    -- Line: 108
    -- upvalues: AnimationState (val), Roact (val), InteractiveToast (val), InformativeToast (val), StateTable (val)
    a1.isMounted = false
    a1.currentToastContent = a1.props.toastContent

    function a1.onActivated() -- Line: 113; upvalues: a1 (val)
        a1.stateTable.events.Activated({activated = true})
    end

    function a1.onAppeared() -- Line: 119; upvalues: a1 (val)
        if a1.currentToastContent.onAppeared then
            a1.currentToastContent.onAppeared()
        end

        local duration = a1.props.duration

        if duration and duration > 0 then
            local currentToastContent = a1.currentToastContent
            delay(
                duration,
                function() -- Line: 126; upvalues: currentToastContent (val), a1 (upval)
                    if currentToastContent == a1.currentToastContent then
                        a1.stateTable.events.AutoDismiss()
                    end
                end
            )
        end
    end

    function a1.onComplete() -- Line: 134; upvalues: a1 (val), AnimationState (upval)
        local duration = a1.props.duration

        if a1.state.currentState == AnimationState.Appearing and duration and duration <= 0 then
            a1.stateTable.events.AutoDismiss()
            return
        end

        a1.stateTable.events.AnimationComplete()
    end

    function a1.onDisappeared() -- Line: 144; upvalues: a1 (val)
        if not a1.state.context.activated then
            if a1.currentToastContent.onDismissed then
                a1.currentToastContent.onDismissed()
            end

            return
        end

        if not a1.currentToastContent.onActivated then
            return
        end

        a1.currentToastContent.onActivated()
    end

    function a1.onTouchSwipe(a1_2, a2) -- Line: 156; upvalues: a1 (val)
        if a2 == Enum.SwipeDirection.Up then
            a1.stateTable.events.ForceDismiss()

            if a1.currentToastContent.onTouchSwipeUp then
                a1.currentToastContent.onTouchSwipeUp()
            end
        end
    end

    function a1.renderInteractiveToast(a1) -- Line: 165; upvalues: Roact (upval), InteractiveToast (upval)
        return Roact.createElement(InteractiveToast, a1)
    end

    function a1.renderInformativeToast(a1) -- Line: 169; upvalues: Roact (upval), InformativeToast (upval)
        return Roact.createElement(InformativeToast, a1)
    end

    function a1.setContext(a1, a2, a3) -- Line: 173
        return a3
    end

    function a1.updateToastContent() -- Line: 177; upvalues: a1 (val)
        if a1.currentToastContent ~= a1.props.toastContent then
            a1.currentToastContent = a1.props.toastContent

            if a1.props.show then
                a1.stateTable.events.ForceAppear({activated = false})
            end
        end
    end

    local Disappeared = AnimationState.Disappeared
    a1.state = {currentState = Disappeared, context = {activated = false}}
    local v1 = string.format("Animated(%s)", (tostring(a1)))
    local new = StateTable.new
    local v2 = {}
    v2[AnimationState.Appearing] = {
        AnimationComplete = {nextState = AnimationState.Appeared, action = a1.onAppeared},
        AutoDismiss = {nextState = AnimationState.Disappearing, action = a1.onAppeared},
        ContentChanged = {nextState = AnimationState.Disappearing},
        ForceDismiss = {nextState = AnimationState.Disappearing},
    }
    v2[AnimationState.Appeared] = {
        Activated = {nextState = AnimationState.Disappearing, action = a1.setContext},
        AutoDismiss = {nextState = AnimationState.Disappearing},
        ContentChanged = {nextState = AnimationState.Disappearing},
        ForceDismiss = {nextState = AnimationState.Disappearing},
    }
    v2[AnimationState.Disappearing] = {
        AnimationComplete = {nextState = AnimationState.Disappeared, action = a1.onDisappeared},
    }
    v2[AnimationState.Disappeared] = {
        ContentChanged = {nextState = AnimationState.Appearing, action = a1.updateToastContent},
        ForceAppear = {nextState = AnimationState.Appearing, action = a1.setContext},
    }
    a1.stateTable = new(
        v1,
        Disappeared,
        {},
        v2
    )

    a1.stateTable:onStateChange(function(a1_2, a2, a3) -- Line: 220; upvalues: a1 (val)
        if a1.isMounted and a1_2 ~= a2 then
            a1:setState({currentState = a2, context = a3})
        end
    end)
end

function v1:isShowing() -- Line: 230; upvalues: AnimationState (val)
    local v1 = true

    if self.state.currentState ~= AnimationState.Appearing then
        v1 = self.state.currentState == AnimationState.Appeared
    end

    return v1
end

function v1.render(a1)
    -- Line: 234
    -- upvalues: Roact (val), SlidingContainer (val), SlidingDirection (val), ToastContainer (val)
    local onActivated = a1.currentToastContent.onActivated
    local swipeUpDismiss = a1.currentToastContent.swipeUpDismiss

    if swipeUpDismiss == nil then
        swipeUpDismiss = true
    end

    local createElement = Roact.createElement
    local v1 = {
        show = a1:isShowing(),
        layoutOrder = a1.props.layoutOrder,
        onComplete = a1.onComplete,
        slidingDirection = SlidingDirection.Down,
        springOptions = a1.props.springOptions,
    }
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        anchorPoint = a1.props.anchorPoint,
        buttonText = a1.currentToastContent.buttonText,
        position = a1.props.position,
        size = a1.props.size,
        iconColorStyle = a1.currentToastContent.iconColorStyle,
        iconImage = a1.currentToastContent.iconImage,
        iconSize = a1.currentToastContent.iconSize,
        iconChildren = a1.currentToastContent.iconChildren,
    }
    v3.onActivated = onActivated and a1.onActivated
    v3.onTouchSwipe = swipeUpDismiss and a1.onTouchSwipe
    local renderInteractiveToast = onActivated and a1.renderInteractiveToast
        or a1.renderInformativeToast
    v3.renderToast = renderInteractiveToast
    v3.toastSubtitle = a1.currentToastContent.toastSubtitle
    v3.toastTitle = a1.currentToastContent.toastTitle
    v3.buttonType = a1.currentToastContent.buttonType
    v2.ToastContainer = createElement_2(ToastContainer, v3)

    return createElement(SlidingContainer, v1, v2)
end

function v1.didMount(a1) -- Line: 267
    a1.isMounted = true

    if a1.props.show then
        a1.stateTable.events.ForceAppear({activated = false})
    end
end

function v1.willUnmount(a1) -- Line: 276
    a1.isMounted = false
end

function v1.didUpdate(a1, a2, a3) -- Line: 280; upvalues: toastContentEqual (val), AnimationState (val)
    if a2.show ~= a1.props.show then
        if not a1.props.show then
            a1.stateTable.events.ForceDismiss()
        else
            a1.stateTable.events.ForceAppear({activated = false})
        end
    end

    if not toastContentEqual(a2.toastContent, a1.props.toastContent) then
        a1.stateTable.events.ContentChanged({activated = false})
    end

    if a3.currentState ~= a1.state.currentState
        and a1.state.currentState == AnimationState.Disappeared then
        a1.updateToastContent()
    end
end

return v1
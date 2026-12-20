-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.ScrollView
-- Decompile time: 35.61 ms

local v1
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local console = LuauPolyfill.console
local setTimeout = LuauPolyfill.setTimeout
local HttpService = game:GetService("HttpService")
local u19 = {}
u19.Value = {
    new = function(...) -- Line: 37
        return {
            setOffset = function(a1, a2) -- Line: 40
            end,
            interpolate = function(a1, ...) -- Line: 43
            end,
        }
    end,
}

function u19.attachNativeEvent(...) -- Line: 49
    return nil
end

local u23 = {}

function u23.get(...) -- Line: 58
    return {height = 100}
end

local u25 = nil
u25 = {
    OS = "roblox",
    select = function(a1) -- Line: 68; upvalues: u25 (ref)
        return a1[u25.OS]
    end,
}
local React = require(Parent.React)
local u32 = {}

function u32.findNodeHandle(...) -- Line: 84
    return nil
end

local ScrollViewStickyHeader = require(script.Parent.ScrollViewStickyHeader)
local StyleSheet = require(Parent_2.StyleSheet.StyleSheet)
local View = require(script.Parent.Parent.View.View)
local u50 = {}

function u50.measureLayout(...) -- Line: 103
end

local u52 = {}

function u52.addListener(...) -- Line: 109
    return nil
end

local u54 = {}

function u54.beginScroll(...) -- Line: 116
    warn("FrameRateLogger.beginScroll not implemented")
end

function u54.endScroll(...) -- Line: 119
    warn("FrameRateLogger.endScroll not implemented")
end

local u57 = {}

function u57.blurTextInput(...) -- Line: 125
    warn("TextInputState.blurTextInput not implemented")
end

function u57.currentlyFocusedInput(...) -- Line: 128
    warn("TextInputState.currentlyFocusedInput not implemented")
    return nil
end

function u57.isTextInput(...) -- Line: 132
    warn("TextInputState.isTextInput not implemented")
    return nil
end

local function v2() -- Line: 138
    warn("dismissKeyboard not implemented")
end

local function v3(a1) -- Line: 142
    return a1
end

local invariant = require(Parent_2.jsUtils.invariant)
local processDecelerationRate = require(script.Parent.processDecelerationRate)

local function v4(a1) -- Line: 152
    return {outer = a1, inner = a1}
end

local setAndForwardRef = require(script.Parent.Parent.Parent.Utilities.setAndForwardRef)
local ScrollViewContext = require(script.Parent.ScrollViewContext)
local default = ScrollViewContext.default
local HORIZONTAL = ScrollViewContext.HORIZONTAL
local VERTICAL = ScrollViewContext.VERTICAL

require(script.Parent.ScrollViewStickyHeader)

local default_2 = require(script.Parent.ScrollViewCommands).default
local ScrollContentViewNativeComponent = require(script.Parent.ScrollContentViewNativeComponent)
local ScrollViewNativeComponent = require(script.Parent.ScrollViewNativeComponent)
local u110 = nil

if u25.OS ~= "android" then
    v1 = {
        NativeHorizontalScrollViewTuple = {ScrollViewNativeComponent, ScrollContentViewNativeComponent},
    }
    v1.NativeVerticalScrollViewTuple = {ScrollViewNativeComponent, ScrollContentViewNativeComponent}
else
    v1 = {
        NativeHorizontalScrollViewTuple = {"Frame", "Frame"},
        NativeVerticalScrollViewTuple = {ScrollViewNativeComponent, View},
    }
end

local NativeHorizontalScrollViewTuple = v1.NativeHorizontalScrollViewTuple
local NativeVerticalScrollViewTuple = v1.NativeVerticalScrollViewTuple
local u136 = React.Component:extend("ScrollView")
u136.Context = default

function u136.init(a1, a2)
    -- Line: 951
    -- upvalues: Map (val), React (val), setAndForwardRef (val), u32 (val), default_2 (val), Boolean (val), u50 (val)
    -- upvalues: invariant (val), u25 (ref), Array (val), Object (val), console (val), u23 (val), setTimeout (val)
    -- upvalues: u54 (val), u57 (val), u19 (val)
    a1.props = a2
    a1._scrollAnimatedValueAttachment = nil
    a1._stickyHeaderRefs = Map.new()
    a1._headerLayoutYs = Map.new()
    a1._keyboardWillOpenTo = nil
    a1._additionalScrollOffset = 0
    a1._isTouching = false
    a1._lastMomentumScrollBeginTime = 0
    a1._lastMomentumScrollEndTime = 0
    a1._observedScrollSinceBecomingResponder = false
    a1._becameResponderWhileAnimating = false
    a1._preventNegativeScrollOffset = nil
    a1._animated = nil
    a1._subscriptionKeyboardWillShow = nil
    a1._subscriptionKeyboardWillHide = nil
    a1._subscriptionKeyboardDidShow = nil
    a1._subscriptionKeyboardDidHide = nil
    a1.state = {}
    a1._listLayoutRef = React.createRef()
    a1._setNativeRef = setAndForwardRef({
        getForwardedRef = function() -- Line: 984; upvalues: a1 (val)
            return a1.props.scrollViewRef
        end,
        setLocalRef = function(a1_2) -- Line: 987; upvalues: a1 (val)
            a1._scrollViewRef = a1_2

            if a1_2 ~= nil then
                a1_2.getScrollResponder = a1.getScrollResponder
                a1_2.getScrollableNode = a1.getScrollableNode
                a1_2.getInnerViewNode = a1.getInnerViewNode
                a1_2.getInnerViewRef = a1.getInnerViewRef
                a1_2.getNativeScrollRef = a1.getNativeScrollRef
                a1_2.scrollTo = a1.scrollTo
                a1_2.scrollToEnd = a1.scrollToEnd
                a1_2.flashScrollIndicators = a1.flashScrollIndicators
                a1_2.scrollResponderZoomTo = a1.scrollResponderZoomTo
                a1_2.scrollResponderScrollNativeHandleToKeyboard = a1.scrollResponderScrollNativeHandleToKeyboard
            end

            return nil
        end,
    })

    function a1.getScrollResponder() -- Line: 1021; upvalues: a1 (val)
        return a1
    end

    function a1.getScrollableNode() -- Line: 1026; upvalues: u32 (upval), a1 (val)
        return u32:findNodeHandle(a1._scrollViewRef)
    end

    function a1.getInnerViewNode() -- Line: 1030; upvalues: u32 (upval), a1 (val)
        return u32:findNodeHandle(a1._innerViewRef)
    end

    function a1.getInnerViewRef() -- Line: 1034; upvalues: a1 (val)
        return a1._innerViewRef
    end

    function a1.getNativeScrollRef() -- Line: 1038; upvalues: a1 (val)
        return a1._scrollViewRef
    end

    function a1.scrollTo(a1_2) -- Line: 1053; upvalues: a1 (val), default_2 (upval), Boolean (upval)
        local x = nil
        local y = nil
        local animated = nil

        if a1_2 ~= nil then
            y = a1_2.y
            x = a1_2.x
            animated = a1_2.animated
        end

        if a1._scrollViewRef ~= nil and a1._scrollViewRef._nativeRef.current ~= nil then
            local scrollTo = default_2.scrollTo
            local _scrollViewRef = a1._scrollViewRef
            local v1 = Boolean.toJSBoolean(y) and y or 0

            scrollTo(_scrollViewRef, Boolean.toJSBoolean(x) and x or 0, v1, not not animated)
        end
    end

    function a1.scrollToEnd(a1_2) -- Line: 1101; upvalues: a1 (val), default_2 (upval)
        local animated = false

        if a1_2 ~= nil then
            animated = a1_2.animated
        end

        local v1 = animated ~= false

        if a1._scrollViewRef == nil then
            return
        end

        default_2.scrollToEnd(a1._scrollViewRef, v1)
    end

    function a1.flashScrollIndicators() -- Line: 1117; upvalues: a1 (val), default_2 (upval)
        if a1._scrollViewRef == nil then
            return
        end

        default_2.flashScrollIndicators(a1._scrollViewRef)
    end

    function a1.scrollResponderScrollNativeHandleToKeyboard(a1_2, a2, a3)
        -- Line: 1134
        -- upvalues: a1 (val), Boolean (upval), u50 (upval), u32 (upval)
        -- types: a2: number?, a3: boolean?
        a1._additionalScrollOffset = Boolean.toJSBoolean(a2) and a2 or 0
        a1._preventNegativeScrollOffset = Boolean.toJSBoolean(a3)

        if a1._innerViewRef == nil then
            return
        end

        if typeof(a1_2) == "number" then
            u50:measureLayout(a1_2, u32:findNodeHandle(a1), a1._textInputFocusError, a1._inputMeasureAndScrollToKeyboard)
            return
        end

        a1_2:measureLayout(a1._innerViewRef, a1._inputMeasureAndScrollToKeyboard, a1._textInputFocusError)
    end

    function a1.scrollResponderZoomTo(a1_2, a2)
        -- Line: 1170
        -- upvalues: invariant (upval), u25 (upval), Array (upval), Object (upval), a1 (val), console (upval)
        -- upvalues: default_2 (upval)
        -- types: a1_2: table, a2: boolean?
        invariant(u25.OS == "ios", "zoomToRect is not implemented")

        if Array.indexOf(Object.keys(a1_2), "animated") ~= -1 then
            a1._animated = a1_2.animated
            a1_2.animated = nil
        elseif typeof(a2) ~= "nil" then
            console.warn("`scrollResponderZoomTo` `animated` argument is deprecated. Use `options.animated` instead")
        end

        if a1._scrollViewRef == nil then
            return
        end

        default_2.zoomToRect(a1._scrollViewRef, a1_2, a2 ~= false)
    end

    function a1._inputMeasureAndScrollToKeyboard(a1_2, a2, a3, a4)
        -- Line: 1204
        -- upvalues: u23 (upval), a1 (val), setTimeout (upval)
        -- types: a1_2: number, a2: number, a3: number, a4: number
        local height = (u23:get("window")).height

        local function scrollTextInputIntoVisibleRect()
            -- Line: 1206
            -- upvalues: a1 (upval), height (ref), a2 (val), a4 (val)
            if a1._keyboardWillOpenTo ~= nil then
                height = a1._keyboardWillOpenTo.endCoordinates.screenY
            end

            local v1 = a2 - height + a4 + a1._additionalScrollOffset

            if a1._preventNegativeScrollOffset == true then
                v1 = math.max(0, v1)
            end

            a1.scrollTo({x = 0, animated = true, y = v1})

            a1._additionalScrollOffset = 0
            a1._preventNegativeScrollOffset = false
        end

        if a1._keyboardWillOpenTo ~= nil then
            scrollTextInputIntoVisibleRect()
        else
            setTimeout(
                function() -- Line: 1232; upvalues: scrollTextInputIntoVisibleRect (val)
                    scrollTextInputIntoVisibleRect()
                end,
                0
            )
        end
    end

    function a1._handleScroll(a1_2) -- Line: 1240; upvalues: a1 (val), u25 (upval), console (upval)
        if _G.__DEV__
            and a1.props.onScroll
            and a1.props.scrollEventThrottle == nil
            and u25.OS == "ios" then
            console.log("You specified `onScroll` on a <ScrollView> but not `scrollEventThrottle`. You will only receive one event. Using `16` you get all the events but be aware that it may cause frame drops, use a bigger number if you don't need as much precision.")
        end

        a1._observedScrollSinceBecomingResponder = true

        if a1.props.onScroll then
            a1.props.onScroll(a1_2)
        end
    end

    function a1._handleLayout(a1_2) -- Line: 1259; upvalues: a1 (val)
        if a1.props.invertStickyHeaders == true then
            a1:setState({layoutHeight = a1_2.AbsoluteWindowSize.Y})
        end

        if a1.props.onLayout then
            a1.props.onLayout(a1_2)
        end
    end

    function a1._overrideAutomaticCanvasSize(a1_2, a2) -- Line: 1273; upvalues: a1 (val)
        if a1._scrollViewRef == nil then
            return
        end

        local current = a1._scrollViewRef._nativeRef.current

        if current == nil then
            return
        end

        if a1.props.AutomaticCanvasSize ~= Enum.AutomaticSize.XY
            and a1.props.AutomaticCanvasSize ~= nil then
            if a1.props.AutomaticCanvasSize == Enum.AutomaticSize.X then
                current.CanvasSize = UDim2.new(0, a1_2, 0, current.AbsoluteCanvasSize.Y)
                return
            end

            if a1.props.AutomaticCanvasSize == Enum.AutomaticSize.Y then
                current.CanvasSize = UDim2.new(0, current.AbsoluteCanvasSize.X, 0, a2)
            end

            return
        end

        current.CanvasSize = UDim2.new(0, a1_2, 0, a2)
    end

    function a1._handleContentOnLayout(a1_2) -- Line: 1292; upvalues: a1 (val)
        local X = a1_2.AbsoluteSize.X
        local Y = a1_2.AbsoluteSize.Y

        if a1.props.overrideAutomaticCanvasSize then
            a1._overrideAutomaticCanvasSize(X, Y)
        end

        if a1.props.onContentSizeChange then
            a1.props.onContentSizeChange(X, Y)
        end
    end

    a1._scrollViewRef = nil
    a1._innerViewRef = nil
    a1._setInnerViewRef = setAndForwardRef({
        getForwardedRef = function() -- Line: 1307; upvalues: a1 (val)
            return a1.props.innerViewRef
        end,
        setLocalRef = function(a1_2) -- Line: 1310; upvalues: a1 (val)
            a1._innerViewRef = a1_2
            return nil
        end,
    })

    function a1.scrollResponderKeyboardWillShow(a1_2) -- Line: 1346; upvalues: a1 (val)
        a1._keyboardWillOpenTo = a1_2

        if a1.props.onKeyboardWillShow then
            a1.props.onKeyboardWillShow(a1_2)
        end
    end

    function a1.scrollResponderKeyboardWillHide(a1_2) -- Line: 1353; upvalues: a1 (val)
        a1._keyboardWillOpenTo = nil

        if a1.props.onKeyboardWillHide then
            a1.props.onKeyboardWillHide(a1_2)
        end
    end

    function a1.scrollResponderKeyboardDidShow(a1_2) -- Line: 1360; upvalues: Boolean (upval), a1 (val)
        if Boolean.toJSBoolean(a1_2) then
            a1._keyboardWillOpenTo = a1_2
        end

        if a1.props.onKeyboardDidShow then
            a1.props.onKeyboardDidShow(a1_2)
        end
    end

    function a1.scrollResponderKeyboardDidHide(a1_2) -- Line: 1371; upvalues: a1 (val)
        a1._keyboardWillOpenTo = nil

        if a1.props.onKeyboardDidHide then
            a1.props.onKeyboardDidHide(a1_2)
        end
    end

    function a1._handleMomentumScrollBegin(a1_2) -- Line: 1381; upvalues: a1 (val)
        a1._lastMomentumScrollBeginTime = os.clock() * 1000

        if a1.props.onMomentumScrollBegin then
            a1.props.onMomentumScrollBegin(a1_2)
        end
    end

    function a1._handleMomentumScrollEnd(a1_2) -- Line: 1391; upvalues: u54 (upval), a1 (val)
        u54:endScroll()

        a1._lastMomentumScrollEndTime = os.clock() * 1000

        if a1.props.onMomentumScrollEnd then
            a1.props.onMomentumScrollEnd(a1_2)
        end
    end

    function a1._handleScrollBeginDrag(a1_2) -- Line: 1406; upvalues: u54 (upval), u25 (upval), a1 (val)
        u54:beginScroll()

        if u25.OS == "android" and a1.props.keyboardDismissMode == "on-drag" then
            warn("dismissKeyboard not implemented")
        end

        if a1.props.onScrollBeginDrag then
            a1.props.onScrollBeginDrag(a1_2)
        end
    end

    function a1._handleScrollEndDrag(a1_2, a2) -- Line: 1419; upvalues: a1 (val), Boolean (upval), u54 (upval)
        if not a1:_isAnimating() then
            if not Boolean.toJSBoolean(nil) or (nil).x == 0 and (nil).y == 0 then
                u54:endScroll()
            end
        end

        if a1.props.onScrollEndDrag then
            a1.props.onScrollEndDrag(a1_2, a2)
        end
    end

    function a1._isAnimating() -- Line: 1439; upvalues: a1 (val)
        return os.clock() * 1000 - a1._lastMomentumScrollEndTime < 16
    end

    function a1._handleResponderGrant(a1_2) -- Line: 1449; upvalues: a1 (val)
        a1._observedScrollSinceBecomingResponder = false

        if a1.props.onResponderGrant then
            a1.props.onResponderGrant(a1_2)
        end

        a1._becameResponderWhileAnimating = a1:_isAnimating()
    end

    function a1._handleResponderReject() -- Line: 1467
    end

    function a1._handleResponderRelease(a1_2) -- Line: 1472; upvalues: a1 (val), console (upval), u57 (upval)
        a1._isTouching = #a1_2.nativeEvent.touches ~= 0

        if a1.props.onResponderRelease then
            a1.props.onResponderRelease(a1_2)
        end

        if typeof(a1_2.target) == "number" then
            if _G.__DEV__ then
                console.error("Did not expect event target to be a number. Should have been a native component")
            end

            return
        end

        local v1 = u57:currentlyFocusedInput()

        if a1.props.keyboardShouldPersistTaps ~= true
            and a1.props.keyboardShouldPersistTaps ~= "always"
            and a1:_keyboardIsDismissible()
            and a1_2.target ~= v1
            and not a1._observedScrollSinceBecomingResponder
            and not a1._becameResponderWhileAnimating then
            u57:blurTextInput(v1)
        end
    end

    function a1._handleResponderTerminationRequest() -- Line: 1515; upvalues: a1 (val)
        return not a1._observedScrollSinceBecomingResponder
    end

    function a1._handleScrollShouldSetResponder() -- Line: 1522; upvalues: a1 (val)
        if a1.props.disableScrollViewPanResponder == true then
            return false
        end

        return a1._isTouching
    end

    function a1._handleStartShouldSetResponder(a1_2) -- Line: 1555; upvalues: a1 (val), u57 (upval)
        if a1.props.disableScrollViewPanResponder == true then
            return false
        end

        local v1 = u57:currentlyFocusedInput()

        if a1.props.keyboardShouldPersistTaps == "handled"
            and a1:_keyboardIsDismissible()
            and a1_2.target ~= v1 then
            return true
        end

        return false
    end

    function a1._handleStartShouldSetResponderCapture(a1_2)
        -- Line: 1584
        -- upvalues: a1 (val), Boolean (upval), console (upval), u57 (upval)
        if a1:_isAnimating() then
            return true
        end

        if a1.props.disableScrollViewPanResponder == true then
            return false
        end

        local keyboardShouldPersistTaps = a1.props.keyboardShouldPersistTaps
        local v1 = not Boolean.toJSBoolean(keyboardShouldPersistTaps)
            or keyboardShouldPersistTaps == "never"

        if typeof(a1_2.target) == "number" then
            if _G.__DEV__ then
                console.error("Did not expect event target to be a number. Should have been a native component")
            end

            return false
        end

        if v1
            and a1:_keyboardIsDismissible()
            and a1_2.target ~= nil
            and not Boolean.toJSBoolean(u57:isTextInput(a1_2.target)) then
            return true
        end

        return false
    end

    function a1._keyboardIsDismissible() -- Line: 1627; upvalues: u57 (upval), a1 (val), u25 (upval)
        local v1 = u57:currentlyFocusedInput()
        local v2 = false

        if v1 ~= nil then
            v2 = u57:isTextInput(v1)
        end

        local v3 = true

        if a1._keyboardWillOpenTo == nil then
            v3 = u25.OS == "android"
        end

        return v2 and v3
    end

    function a1._handleTouchEnd(a1_2, a2) -- Line: 1650; upvalues: a1 (val); types: a2: userdata
        a1._isTouching = false

        if a1.props.onTouchEnd then
            a1.props.onTouchEnd(a1_2, a2)
        end
    end

    function a1._handleTouchCancel(a1_2, a2) -- Line: 1666; upvalues: a1 (val); types: a2: userdata
        a1._isTouching = false

        if a1.props.onTouchCancel then
            a1.props.onTouchCancel(a1_2, a2)
        end
    end

    function a1._handleTouchStart(a1_2, a2) -- Line: 1685; upvalues: a1 (val); types: a2: userdata
        a1._isTouching = true

        if a1.props.onTouchStart then
            a1.props.onTouchStart(a1_2, a2)
        end
    end

    function a1._handleTouchMove(a1_2, a2) -- Line: 1703; upvalues: a1 (val); types: a2: userdata
        if a1.props.onTouchMove then
            a1.props.onTouchMove(a1_2, a2)
        end
    end

    a1._scrollAnimatedValue = u19.Value.new(if not a1.props.contentOffset then 0 else if not Boolean.toJSBoolean(a1.props.contentOffset.y) then 0 else a1.props.contentOffset.y)

    a1._scrollAnimatedValue:setOffset(if not a1.props.contentInset then 0 else if not Boolean.toJSBoolean(a1.props.contentInset.top) then 0 else a1.props.contentInset.top)
end

function u136.componentDidMount(a1) -- Line: 1721; upvalues: console (val), Boolean (val), u52 (val)
    if typeof(a1.props.keyboardShouldPersistTaps) == "boolean" then
        console.warn((("'keyboardShouldPersistTaps={%s}' is deprecated. "):format(if a1.props.keyboardShouldPersistTaps ~= true then "false" else "true")) .. ("Use 'keyboardShouldPersistTaps=\"%s\"' instead"):format(if not Boolean.toJSBoolean(a1.props.keyboardShouldPersistTaps) then "never" else "always"))
    end

    a1._keyboardWillOpenTo = nil
    a1._additionalScrollOffset = 0
    a1._subscriptionKeyboardWillShow = u52:addListener("keyboardWillShow", a1.scrollResponderKeyboardWillShow)
    a1._subscriptionKeyboardWillHide = u52:addListener("keyboardWillHide", a1.scrollResponderKeyboardWillHide)
    a1._subscriptionKeyboardDidShow = u52:addListener("keyboardDidShow", a1.scrollResponderKeyboardDidShow)
    a1._subscriptionKeyboardDidHide = u52:addListener("keyboardDidHide", a1.scrollResponderKeyboardDidHide)

    a1:_updateAnimatedNodeAttachment()
end

function u136.componentDidUpdate(a1, a2) -- Line: 1743; upvalues: Boolean (val)
    local top = if not a2.contentInset then 0 else a2.contentInset.top
    local top_2 = if not a1.props.contentInset then 0 else a1.props.contentInset.top

    if top ~= top_2 then
        a1._scrollAnimatedValue:setOffset(Boolean.toJSBoolean(top_2) and top_2 or 0)
    end

    a1:_updateAnimatedNodeAttachment()
end

function u136.componentWillUnmount(a1) -- Line: 1753
    if a1._subscriptionKeyboardWillShow ~= nil then
        a1._subscriptionKeyboardWillShow:remove()
    end

    if a1._subscriptionKeyboardWillHide ~= nil then
        a1._subscriptionKeyboardWillHide:remove()
    end

    if a1._subscriptionKeyboardDidShow ~= nil then
        a1._subscriptionKeyboardDidShow:remove()
    end

    if a1._subscriptionKeyboardDidHide ~= nil then
        a1._subscriptionKeyboardDidHide:remove()
    end

    if a1._scrollAnimatedValueAttachment then
        a1._scrollAnimatedValueAttachment:detach()
    end
end

function u136._textInputFocusError() -- Line: 1772; upvalues: console (val)
    console.warn("Error measuring text field.")
end

function u136._getKeyForIndex(a1, a2) -- Line: 1776
    local v1 = a2[a1]

    if v1 then
        return v1.key
    end

    return v1
end

function u136:_updateAnimatedNodeAttachment() -- Line: 1781; upvalues: u19 (val)
    if self._scrollAnimatedValueAttachment then
        self._scrollAnimatedValueAttachment:detach()
    end

    if self.props.stickyHeaderIndices and #self.props.stickyHeaderIndices > 0 then
        self._scrollAnimatedValueAttachment = u19:attachNativeEvent(
            self._scrollViewRef,
            "onScroll",
            {{nativeEvent = {contentOffset = {y = self._scrollAnimatedValue}}}}
        )
    end
end

function u136:_setStickyHeaderRef(a2, a3) -- Line: 1794; upvalues: Boolean (val); types: self: table, a2: string
    if Boolean.toJSBoolean(a3) then
        self._stickyHeaderRefs:set(a2, a3)
        return
    end

    self._stickyHeaderRefs:delete(a2)
end

function u136:_onStickyHeaderLayout(a2, a3, a4) -- Line: 1802; upvalues: React (val), Array (val), Boolean (val)
    local stickyHeaderIndices = self.props.stickyHeaderIndices

    if not stickyHeaderIndices then
        return
    end

    local v1 = React.Children.toArray(self.props.children)

    if a4 ~= self._getKeyForIndex(a2, v1) then
        return
    end

    local y = a3.nativeEvent.layout.y
    self._headerLayoutYs:set(a4, y)

    local v2 = stickyHeaderIndices[Array.indexOf(stickyHeaderIndices, a2) - 1]

    if v2 ~= nil then
        local v3 = self._stickyHeaderRefs:get((self._getKeyForIndex(v2, v1)))

        if Boolean.toJSBoolean(v3) and v3.setNextHeaderY then
            v3:setNextHeaderY(y)
        end
    end
end

function u136.render(a1)
    -- Line: 1825
    -- upvalues: NativeHorizontalScrollViewTuple (ref), NativeVerticalScrollViewTuple (ref), Array (val)
    -- upvalues: invariant (val), HttpService (val), React (val), Boolean (val), ScrollViewStickyHeader (val)
    -- upvalues: default (val), HORIZONTAL (val), VERTICAL (val), Object (val), u25 (ref), u110 (ref), StyleSheet (val)
    -- upvalues: processDecelerationRate (val)
    local v1, v2 = table.unpack(if a1.props.horizontal ~= true then NativeVerticalScrollViewTuple else NativeHorizontalScrollViewTuple, 1, 2)
    local contentContainerStyle = a1.props.contentContainerStyle

    if _G.__DEV__ and a1.props.style ~= nil then
        local style = a1.props.style
        local v3 = Array.filter(
            {"alignItems", "justifyContent"},
            function(a1) -- Line: 1837; upvalues: style (val)
                local v1 = false

                if type(style) == "table" then
                    v1 = style[a1] ~= nil
                end

                return v1
            end
        )

        invariant(#v3 == 0, "ScrollView child layout (" .. (HttpService:JSONEncode(v3)) .. ") must be applied through the contentContainerStyle prop.")
    end

    local v4 = if a1.props.onContentSizeChange ~= nil then
        {onLayout = a1._handleContentOnLayout}
    else
        nil
    local stickyHeaderIndices = a1.props.stickyHeaderIndices
    local children = a1.props.children

    if stickyHeaderIndices ~= nil and #stickyHeaderIndices > 0 then
        local u62 = React.Children.toArray(a1.props.children)
        children = Array.map(
            u62,
            function(a1_2, a2)
                -- Line: 1861
                -- upvalues: Boolean (upval), Array (upval), stickyHeaderIndices (val), a1 (val)
                -- upvalues: ScrollViewStickyHeader (upval), React (upval), u62 (val)
                local v1

                if not ((if not Boolean.toJSBoolean(a1_2) then
                    -1
                else
                    Array.indexOf(stickyHeaderIndices, a2))
                    > -1) then
                    return a1_2
                end

                local key = a1_2.key

                return (React.createElement(
                    if not a1.props.StickyHeaderComponent then ScrollViewStickyHeader else a1.props.StickyHeaderComponent,
                    {
                        Name = "StickyHeaderComponent",
                        key = key,
                        nativeID = "StickyHeader-" .. tostring(key),
                        ref = function(a1_2) -- Line: 1873; upvalues: a1 (upval), key (val)
                            return a1:_setStickyHeaderRef(key, a1_2)
                        end,
                        nextHeaderLayoutY = a1._headerLayoutYs:get((a1._getKeyForIndex(stickyHeaderIndices[v1 + 1], u62))),
                        onLayout = function(a1_2) -- Line: 1877; upvalues: a1 (upval), a2 (val), key (val)
                            return a1:_onStickyHeaderLayout(a2, a1_2, key)
                        end,
                        scrollAnimatedValue = a1._scrollAnimatedValue,
                        inverted = a1.props.invertStickyHeaders,
                        hiddenOnScroll = a1.props.stickyHeaderHiddenOnScroll,
                        scrollViewHeight = a1.state.layoutHeight,
                    },
                    a1_2
                ))
            end
        )
    end

    local v5 = React.createElement(
        default.Provider,
        {value = if a1.props.horizontal ~= true then VERTICAL else HORIZONTAL},
        React.createElement(
            "UIListLayout",
            {
                key = "layout",
                ref = a1._listLayoutRef,
                Name = if not a1.props.horizontal then "VerticalLayout" else "HorizontalLayout",
                FillDirection = if not a1.props.horizontal then
                    Enum.FillDirection.Vertical
                else
                    Enum.FillDirection.Horizontal,
                VerticalAlignment = if not a1.props.horizontal then
                    if not a1.props.layoutStyle then
                        Enum.VerticalAlignment.Top
                    else
                        a1.props.layoutStyle.VerticalAlignment
                else
                    Enum.VerticalAlignment.Center,
                HorizontalAlignment = if not a1.props.horizontal then
                    Enum.HorizontalAlignment.Center
                else
                    if not a1.props.layoutStyle then
                        Enum.HorizontalAlignment.Left
                    else
                        a1.props.layoutStyle.HorizontalAlignment,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        children
    )
    local v6 = Array.isArray(stickyHeaderIndices) and #stickyHeaderIndices > 0
    local createElement_3 = React.createElement
    local assign = Object.assign
    local v7 = {ref = a1._setInnerViewRef}
    local v8 = {collapsable = false, style = contentContainerStyle}
    local v9 = if not a1.props.horizontal then
        UDim2.new(1, 0, 0, 0)
    else
        UDim2.new(0, 0, 1, 0)
    v8.Size = v9
    v8.AutomaticSize = if not a1.props.horizontal then
        Enum.AutomaticSize.Y
    else
        Enum.AutomaticSize.X
    v8.removeClippedSubviews = if u25.OS ~= "android" then
        a1.props.removeClippedSubviews
    else
        if not v6 then a1.props.removeClippedSubviews else false
    local v10 = createElement_3(
        v2,
        assign(
            {},
            v4,
            v7,
            v8
        ),
        v5
    )
    local alwaysBounceHorizontal = if a1.props.alwaysBounceHorizontal == nil then
        a1.props.horizontal
    else
        a1.props.alwaysBounceHorizontal
    local alwaysBounceVertical = if a1.props.alwaysBounceVertical == nil then
        not a1.props.horizontal
    else
        a1.props.alwaysBounceVertical
    local baseHorizontal = if a1.props.horizontal ~= true then
        u110.baseVertical
    else
        u110.baseHorizontal
    local assign_2 = Object.assign
    v7 = table.clone(a1.props)
    v8 = {
        alwaysBounceHorizontal = alwaysBounceHorizontal,
        alwaysBounceVertical = alwaysBounceVertical,
        style = StyleSheet.compose(baseHorizontal, a1.props.style),
        onContentSizeChange = Object.None,
        onLayout = a1._handleLayout,
        onMomentumScrollBegin = a1._handleMomentumScrollBegin,
        onMomentumScrollEnd = a1._handleMomentumScrollEnd,
        onResponderGrant = a1._handleResponderGrant,
        onResponderReject = a1._handleResponderReject,
        onResponderRelease = a1._handleResponderRelease,
        onResponderTerminationRequest = a1._handleResponderTerminationRequest,
        onScrollBeginDrag = a1._handleScrollBeginDrag,
        onScrollEndDrag = a1._handleScrollEndDrag,
        onScrollShouldSetResponder = a1._handleScrollShouldSetResponder,
        onStartShouldSetResponder = a1._handleStartShouldSetResponder,
        onStartShouldSetResponderCapture = a1._handleStartShouldSetResponderCapture,
        onTouchEnd = a1._handleTouchEnd,
        onTouchMove = a1._handleTouchMove,
        onTouchStart = a1._handleTouchStart,
        onTouchCancel = a1._handleTouchCancel,
        onScroll = a1._handleScroll,
    }
    v8.scrollEventThrottle = if not v6 then a1.props.scrollEventThrottle else 1
    v8.sendMomentumEvents = if a1.props.onMomentumScrollBegin then
        true
    else
        not not a1.props.onMomentumScrollEnd
    v8.snapToStart = a1.props.snapToStart ~= false
    v8.snapToEnd = a1.props.snapToEnd ~= false
    local select = u25.select
    local v11 = {}
    local v12 = false

    if a1.props.pagingEnabled == true then
        v12 = false

        if a1.props.snapToInterval == nil then
            v12 = a1.props.snapToOffsets == nil
        end
    end

    v11.ios = v12
    v12 = true

    if a1.props.pagingEnabled ~= true then
        v12 = true

        if a1.props.snapToInterval == nil then
            v12 = a1.props.snapToOffsets ~= nil
        end
    end

    v11.android = v12
    v8.pagingEnabled = select(v11)
    v8.AutomaticCanvasSize = if not a1.props.overrideAutomaticCanvasSize then
        nil
    else
        Enum.AutomaticSize.None
    local v13 = assign_2(v7, v8)
    local decelerationRate = a1.props.decelerationRate

    if decelerationRate ~= nil then
        v13.decelerationRate = processDecelerationRate(decelerationRate)
    end

    local refreshControl = a1.props.refreshControl

    if not Boolean.toJSBoolean(refreshControl) then
        v13.ref = a1._setNativeRef
        return React.createElement(v1, v13, v10)
    end

    if u25.OS ~= "ios" and u25.OS ~= "roblox" then
        if u25.OS ~= "android" then
            v13.ref = a1._setNativeRef
            return React.createElement(v1, v13, v10)
        end

        local style_2 = v13.style
        v12 = {outer = style_2, inner = style_2}

        return React.cloneElement(
            refreshControl,
            Object.assign({style = StyleSheet.compose(baseHorizontal, v12.outer)}),
            React.createElement(
                v1,
                Object.assign(
                    {},
                    v13,
                    {
                        style = StyleSheet.compose(baseHorizontal, v12.inner),
                        ref = a1._setNativeRef,
                    }
                ),
                v10
            )
        )
    end

    return React.createElement(
        v1,
        Object.assign(
            table.clone(v13),
            {ref = a1._setNativeRef}
        ),
        refreshControl,
        v10
    )
end

u110 = (StyleSheet.create({
    baseVertical = {ScrollingDirection = Enum.ScrollingDirection.Y},
    baseHorizontal = {ScrollingDirection = Enum.ScrollingDirection.X},
}))
local v5 = React.forwardRef(function(a1, a2) -- Line: 2056; upvalues: React (val), u136 (val), Object (val)
    return React.createElement(
        u136,
        Object.assign(
            table.clone(a1),
            {scrollViewRef = a2}
        )
    )
end)
v5.Context = default
v5.displayName = "ScrollView"

return v5
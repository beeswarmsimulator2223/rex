-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.SectionList
-- Decompile time: 4.02 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local React = require(Parent.React)
local VirtualizedSectionList = require(script.Parent.VirtualizedSectionList)

require(Parent_2.Components.ScrollView.ScrollView)

local v2 = React.PureComponent:extend("SectionList")

function v2.init(a1, a2) -- Line: 195
    a1.props = a2

    function a1._captureRef(a1_2) -- Line: 197; upvalues: a1 (val)
        a1._wrapperListRef = a1_2
    end
end

function v2:scrollToLocation(a2) -- Line: 212
    if self._wrapperListRef ~= nil then
        self._wrapperListRef:scrollToLocation(a2)
    end
end

function v2:recordInteraction() -- Line: 225
    local _wrapperListRef = if not self._wrapperListRef then
        self._wrapperListRef
    else
        self._wrapperListRef:getListRef()

    if _wrapperListRef then
        _wrapperListRef:recordInteraction()
    end
end

function v2:flashScrollIndicators() -- Line: 237
    local _wrapperListRef = if not self._wrapperListRef then
        self._wrapperListRef
    else
        self._wrapperListRef:getListRef()

    if _wrapperListRef then
        _wrapperListRef:flashScrollIndicators()
    end
end

function v2:getScrollResponder() -- Line: 247; upvalues: Boolean (val)
    local _wrapperListRef = if not self._wrapperListRef then
        self._wrapperListRef
    else
        self._wrapperListRef:getListRef()

    if Boolean.toJSBoolean(_wrapperListRef) then
        return _wrapperListRef:getScrollResponder()
    end

    return nil
end

function v2:getScrollableNode() -- Line: 255; upvalues: Boolean (val)
    local _wrapperListRef = if not self._wrapperListRefthen then
        self._wrapperListRef
    else
        self._wrapperListRef:getListRef()

    if Boolean.toJSBoolean(_wrapperListRef) then
        return _wrapperListRef:getScrollableNode()
    end

    return nil
end

function v2:setNativeProps(a2) -- Line: 263; upvalues: Boolean (val)
    local _wrapperListRef = if not self._wrapperListRef then
        self._wrapperListRef
    else
        self._wrapperListRef:getListRef()

    if Boolean.toJSBoolean(_wrapperListRef) then
        _wrapperListRef:setNativeProps(a2)
    end
end

function v2.render(a1) -- Line: 270; upvalues: Object (val), React (val), VirtualizedSectionList (val)
    local stickySectionHeadersEnabled = a1.props.stickySectionHeadersEnabled
    return React.createElement(
        VirtualizedSectionList,
        Object.assign(
            {},
            Object.assign(
                {},
                a1.props,
                {stickySectionHeadersEnabled = Object.None}
            ),
            {
                stickySectionHeadersEnabled = if stickySectionHeadersEnabled == nil then false else stickySectionHeadersEnabled,
                ref = a1._captureRef,
                getItemCount = function(a1) -- Line: 282
                    return #a1
                end,
                getItem = function(a1, a2) -- Line: 285
                    return a1[a2]
                end,
            }
        )
    )
end

v1.default = v2

return v1
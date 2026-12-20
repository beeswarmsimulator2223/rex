-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.asFocusable
-- Decompile time: 9.56 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local FocusContext = require(script.Parent.FocusContext)
local FocusNode = require(script.Parent.FocusNode)
local getEngineInterface = require(script.Parent.getEngineInterface)
local FocusControllerInternalApi = require(script.Parent.FocusControllerInternalApi)
local u32 = {
    parentFocusNode = Cryo.None,
    parentNeighbors = Cryo.None,
    focusController = Cryo.None,
    onFocusGained = Cryo.None,
    onFocusLost = Cryo.None,
    onFocusChanged = Cryo.None,
    inputBindings = Cryo.None,
    innerRef = Cryo.None,
    restorePreviousChildFocus = Cryo.None,
    defaultChild = Cryo.None,
}
local u43 = {}
local u73 = t.intersection(
    t.interface({
        parentFocusNode = t.optional(t.table),
        focusController = t.optional(t.table),
        innerRef = t.optional(t.table),
        restorePreviousChildFocus = t.boolean,
        inputBindings = t.table,
        defaultChild = t.optional(t.table),
        onFocusGained = t.optional(t.callback),
        onFocusLost = t.optional(t.callback),
        onFocusChanged = t.optional(t.callback),
    }),
    function(a1) -- Line: 34
        if a1.focusController ~= nil and a1.parentFocusNode ~= nil then
            return false, "Cannot attach a new focusController beneath an existing one"
        end

        return true
    end
)
local u74 = {restorePreviousChildFocus = false, inputBindings = {}}

return function(a1)
    -- Line: 69
    -- upvalues: Roact (val), u73 (val), u74 (val), u43 (val), FocusNode (val), getEngineInterface (val)
    -- upvalues: FocusControllerInternalApi (val), Cryo (val), u32 (val), FocusContext (val)
    local v1 = ("Focusable(%s)"):format((tostring(a1)))
    local u13 = Roact.Component:extend(v1)
    u13.validateProps = u73
    u13.defaultProps = u74

    function u13.init(a1)
        -- Line: 79
        -- upvalues: Roact (upval), u43 (upval), FocusNode (upval), getEngineInterface (upval)
        a1.focused = false
        a1.defaultRef = Roact.createRef()
        local parentNeighbors = a1.props.parentNeighbors or u43
        local v1 = {
            needsDescendantAddedRefocusCounter = 0,
            needsDescendantRemovedRefocusCounter = 0,
            focusNode = FocusNode.new(a1.props, a1:getRef()),
            parentNeighbors = parentNeighbors,
        }
        local v2 = {}
        local NextSelectionLeft = a1.props.NextSelectionLeft or parentNeighbors.NextSelectionLeft
        v2.NextSelectionLeft = NextSelectionLeft
        local NextSelectionRight = a1.props.NextSelectionRight
            or parentNeighbors.NextSelectionRight
        v2.NextSelectionRight = NextSelectionRight
        local NextSelectionUp = a1.props.NextSelectionUp or parentNeighbors.NextSelectionUp
        v2.NextSelectionUp = NextSelectionUp
        local NextSelectionDown = a1.props.NextSelectionDown or parentNeighbors.NextSelectionDown
        v2.NextSelectionDown = NextSelectionDown
        v1.neighbors = v2

        a1:setState(v1)

        function a1.updateFocusedState(a1_2) -- Line: 97; upvalues: a1 (val)
            if not a1.focused and a1_2 then
                a1:gainFocus()
                return
            end

            if a1.focused and not a1_2 then
                a1:loseFocus()
            end
        end

        if a1:isRoot() then
            local u57 = false

            function a1.ancestryChanged(a1_2) -- Line: 111; upvalues: u57 (ref), a1 (val), getEngineInterface (upval)
                if not u57 and a1_2:IsDescendantOf(game) then
                    u57 = true
                    ;(a1:getFocusControllerInternal()):initialize((getEngineInterface(a1_2)))
                end
            end

            function a1.ancestryChangedListener(a1_2) -- Line: 121; upvalues: a1 (val), Roact (upval)
                a1.ancestryChanged(a1_2)

                local v1 = a1.props[Roact.Event.AncestryChanged]

                if v1 ~= nil then
                    v1(a1_2)
                end
            end

            function a1.refreshFocusOnDescendantAdded(a1_2) -- Line: 130; upvalues: a1 (val), Roact (upval)
                if a1:getFocusControllerInternal():needsDescendantAddedRefocus() then
                    a1:setState(function(a1) -- Line: 132
                        return {
                            needsDescendantAddedRefocusCounter = a1.needsDescendantAddedRefocusCounter + 1,
                        }
                    end)
                end

                local v1 = a1.props[Roact.Event.DescendantAdded]

                if v1 ~= nil then
                    v1(a1_2)
                end
            end

            function a1.refreshFocusOnDescendantRemoved(a1_2) -- Line: 145; upvalues: a1 (val), Roact (upval)
                if a1:getFocusControllerInternal():needsDescendantRemovedRefocus() then
                    a1:setState(function(a1) -- Line: 147
                        return {
                            needsDescendantRemovedRefocusCounter = a1.needsDescendantRemovedRefocusCounter + 1,
                        }
                    end)
                end

                local v1 = a1.props[Roact.Event.DescendantRemoving]

                if v1 ~= nil then
                    v1(a1_2)
                end
            end
        end
    end

    function u13.getDerivedStateFromProps(a1, a2) -- Line: 162; upvalues: u43 (upval)
        local neighbors = a2.neighbors or u43
        local parentNeighbors = a1.parentNeighbors or u43
        local NextSelectionLeft = a1.NextSelectionLeft or parentNeighbors.NextSelectionLeft
        local NextSelectionRight = a1.NextSelectionRight or parentNeighbors.NextSelectionRight
        local NextSelectionUp = a1.NextSelectionUp or parentNeighbors.NextSelectionUp
        local NextSelectionDown = a1.NextSelectionDown or parentNeighbors.NextSelectionDown

        if NextSelectionLeft == neighbors.NextSelectionLeft
            and NextSelectionRight == neighbors.NextSelectionRight
            and NextSelectionDown == neighbors.NextSelectionDown
            and NextSelectionUp == neighbors.NextSelectionUp then
            return nil
        end

        return {
            parentNeighbors = parentNeighbors,
            neighbors = {
                NextSelectionLeft = NextSelectionLeft,
                NextSelectionRight = NextSelectionRight,
                NextSelectionUp = NextSelectionUp,
                NextSelectionDown = NextSelectionDown,
            },
        }
    end

    function u13:gainFocus() -- Line: 195
        self.focused = true

        if self.props.onFocusGained ~= nil then
            self.props.onFocusGained()
        end

        if self.props.onFocusChanged ~= nil then
            self.props.onFocusChanged(true)
        end
    end

    function u13:loseFocus() -- Line: 207
        self.focused = false

        if self.props.onFocusLost ~= nil then
            self.props.onFocusLost()
        end

        if self.props.onFocusChanged ~= nil then
            self.props.onFocusChanged(false)
        end
    end

    function u13:isRoot() -- Line: 222
        local v1 = false

        if self.props.focusController ~= nil then
            v1 = self.props.parentFocusNode == nil
        end

        return v1
    end

    function u13:getFocusControllerInternal() -- Line: 226; upvalues: FocusControllerInternalApi (upval)
        return self.state.focusNode.focusController[FocusControllerInternalApi]
    end

    function u13:getRef() -- Line: 230
        return self.props.innerRef or self.defaultRef
    end

    function u13.render(a1_2)
        -- Line: 234
        -- upvalues: Roact (upval), Cryo (upval), u32 (upval), u43 (upval), FocusContext (upval), a1 (val)
        local v1
        local v2 = a1_2:getRef()
        local v3 = {
            NextSelectionLeft = v2,
            NextSelectionRight = v2,
            NextSelectionDown = v2,
            NextSelectionUp = v2,
            [Roact.Ref] = v2,
        }

        if not a1_2:isRoot() then
            v1 = Cryo.Dictionary.join(v3, a1_2.props.parentNeighbors or u43, a1_2.props, u32)
        else
            local v4 = {}
            v4[Roact.Event.AncestryChanged] = a1_2.ancestryChangedListener
            v4[Roact.Event.DescendantAdded] = a1_2.refreshFocusOnDescendantAdded
            v4[Roact.Event.DescendantRemoving] = a1_2.refreshFocusOnDescendantRemoved
            v1 = Cryo.Dictionary.join(v3, a1_2.props, v4, u32)
        end

        return Roact.createElement(
            FocusContext.Provider,
            {value = a1_2.state},
            Roact.createElement(a1, v1)
        )
    end

    function u13.didMount(a1) -- Line: 272
        a1.state.focusNode:attachToTree(a1.props.parentFocusNode, a1.updateFocusedState)

        if a1:isRoot() then
            a1.ancestryChanged(a1:getRef():getValue())
        end
    end

    function u13.didUpdate(a1, a2, a3) -- Line: 283
        a1.state.focusNode:updateNavProps(a1.props)

        local innerRef = a1.props.innerRef or a1.defaultRef

        if a1.state.focusNode.ref ~= innerRef then
            error("Cannot change the ref passed to a Focusable component", 0)
        end

        if a1.state.needsDescendantAddedRefocusCounter ~= a3.needsDescendantAddedRefocusCounter then
            a1:getFocusControllerInternal():descendantAddedRefocus()
        end

        if a1.state.needsDescendantRemovedRefocusCounter ~= a3.needsDescendantRemovedRefocusCounter then
            a1:getFocusControllerInternal():descendantRemovedRefocus()
        end
    end

    function u13.willUnmount(a1) -- Line: 305
        a1.state.focusNode:detachFromTree()

        if a1:isRoot() then
            a1:getFocusControllerInternal():teardown()
        end
    end

    return Roact.forwardRef(function(a1_2, a2)
        -- Line: 313
        -- upvalues: Roact (upval), FocusContext (upval), Cryo (upval), u32 (upval), a1 (val), u13 (val)
        return Roact.createElement(
            FocusContext.Consumer,
            {
                render = function(a1_3)
                    -- Line: 315
                    -- upvalues: a1_2 (val), Cryo (upval), u32 (upval), Roact (upval), a2 (val), a1 (upval), u13 (upval)
                    if a1_3 == nil and a1_2.focusController == nil then
                        return Roact.createElement(
                            a1,
                            (Cryo.Dictionary.join(
                                a1_2,
                                u32,
                                {[Roact.Ref] = a2}
                            ))
                        )
                    end

                    local join_2 = Cryo.Dictionary.join
                    local v1 = {parentFocusNode = a1_3 and a1_3.focusNode or nil}
                    v1.parentNeighbors = a1_3 and a1_3.neighbors or nil
                    v1.innerRef = a2

                    return Roact.createElement(u13, (join_2(a1_2, v1)))
                end,
            }
        )
    end)
end
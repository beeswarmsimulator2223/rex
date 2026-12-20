-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.edgeSwipeHandlers
-- Decompile time: 3.40 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DragIntent = require(Foundation.Enums.DragIntent)

require(Foundation.Enums.InternalDrawerSide)

local gestureInput = require(script.Parent.gestureInput)
local swipeMath = require(script.Parent.swipeMath)

return {
    onInputBegan = function(a1, a2) -- Line: 35; upvalues: gestureInput (val); types: a1: table, a2: userdata
        if not gestureInput.canBegin(a1.gesture, a2) then
            return false
        end

        local current = a1.latest.current

        if current.isOpen then
            return false
        end

        local current_2 = a1.edgeRef.current

        if current_2 == nil then
            return false
        end

        local Position = a2.Position

        if not gestureInput.isInside(current_2, Position)
            or gestureInput.isForeignHit(current_2, gestureInput.topGuiAt(current_2, Position), nil) then
            return false
        end

        a1.gesture = gestureInput.beginGesture(a2, os.clock())
        current.onPress()

        return true
    end,
    onInputChanged = function(a1, a2) -- Line: 61; upvalues: gestureInput (val), swipeMath (val); types: a1: table, a2: userdata
        local gesture = a1.gesture

        if gesture ~= nil and gestureInput.matchesMove(a2, gesture.input) then
            local current = a1.latest.current
            local v1, v2, v3 = gestureInput.move(gesture, a2, swipeMath.openSign(current.side))

            if v1 then
                current.onClaim()
            end

            if not v2 then
                return
            end

            gestureInput.setProgressIfChanged(gesture, current.setDrag, swipeMath.progress(swipeMath.distanceAlong(swipeMath.openSign(current.side), gesture.startX, v3), current.travel))
        end
    end,
    onInputEnded = function(a1, a2)
        -- Line: 81
        -- upvalues: gestureInput (val), DragIntent (val), swipeMath (val)
        -- types: a1: table, a2: userdata
        local gesture = a1.gesture

        if gesture ~= nil and gestureInput.matchesRelease(a2, gesture.input) then
            a1.gesture = nil
            local current = a1.latest.current

            if gesture.intent ~= DragIntent.Claim then
                current.onPressEnd()
                return true
            end

            if not swipeMath.shouldCommit(gesture, swipeMath.openSign(current.side), current.travel, current.distanceFraction, current.velocityThreshold, os.clock()) then
                current.onDragCancel()
            else
                current.onCommit()
            end

            return true
        end

        return false
    end,
    reset = function(a1) -- Line: 110; upvalues: DragIntent (val); types: a1: table
        local gesture = a1.gesture
        a1.gesture = nil

        if gesture == nil then
            return
        end

        local current = a1.latest.current

        if gesture.intent == DragIntent.Claim then
            current.onDragCancel()
            return
        end

        current.onPressEnd()
    end,
}
-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.dismissSwipeHandlers
-- Decompile time: 6.26 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DragIntent = require(Foundation.Enums.DragIntent)

require(Foundation.Enums.InternalDrawerSide)

local contentLock = require(script.Parent.contentLock)
local gestureInput = require(script.Parent.gestureInput)
local swipeMath = require(script.Parent.swipeMath)

local function showCapture(a1, a2) -- Line: 38; types: a1: table, a2: boolean
    local current = a1.captureRef.current

    if current ~= nil then
        current.Visible = a2
    end
end

local function releaseLock(a1) -- Line: 45; types: a1: table
    local unlock = a1.unlock
    a1.unlock = nil

    task.defer(function() -- Line: 49; upvalues: unlock (val), a1 (val)
        if unlock ~= nil then
            unlock()
        end

        local current = a1.captureRef.current

        if current ~= nil then
            current.Visible = false
        end
    end)
end

local function claim(a1) -- Line: 57; upvalues: contentLock (val); types: a1: table
    a1.latest.current.onClaim()

    a1.unlock = contentLock.lock(a1.panelRef.current, a1.backdropRef.current, a1.scrollingFrameRef.current)
    local current = a1.captureRef.current

    if current ~= nil then
        current.Visible = true
    end
end

return {
    onInputBegan = function(a1, a2) -- Line: 65; upvalues: gestureInput (val); types: a1: table, a2: userdata
        if not gestureInput.canBegin(a1.gesture, a2) then
            return false
        end

        local current = a1.panelRef.current

        if current == nil then
            return false
        end

        local current_2 = a1.backdropRef.current
        local Position = a2.Position
        local v1 = gestureInput.isInside(current, Position)
        local v2 = false

        if current_2 ~= nil then
            v2 = gestureInput.isInside(current_2, Position)
        end

        if not v1 and not v2 then
            return false
        end

        if gestureInput.isForeignHit(current, gestureInput.topGuiAt(current, Position, current_2), current_2) then
            return false
        end

        a1.gesture = gestureInput.beginGesture(a2, os.clock())

        return true
    end,
    onInputChanged = function(a1, a2)
        -- Line: 89
        -- upvalues: gestureInput (val), swipeMath (val), contentLock (val)
        -- types: a1: table, a2: userdata
        local gesture = a1.gesture

        if gesture ~= nil and gestureInput.matchesMove(a2, gesture.input) then
            local current = a1.latest.current
            local v1, v2, v3 = gestureInput.move(gesture, a2, swipeMath.closeSign(current.side))

            if v1 then
                a1.latest.current.onClaim()

                a1.unlock = contentLock.lock(a1.panelRef.current, a1.backdropRef.current, a1.scrollingFrameRef.current)
                local current_2 = a1.captureRef.current

                if current_2 ~= nil then
                    current_2.Visible = true
                end
            end

            if not v2 then
                return
            end

            gestureInput.setProgressIfChanged(gesture, current.setDrag, 1 - swipeMath.progress(swipeMath.distanceAlong(swipeMath.closeSign(current.side), gesture.startX, v3), current.travel))
        end
    end,
    onInputEnded = function(a1, a2)
        -- Line: 108
        -- upvalues: gestureInput (val), DragIntent (val), swipeMath (val)
        -- types: a1: table, a2: userdata
        local gesture = a1.gesture

        if gesture ~= nil and gestureInput.matchesRelease(a2, gesture.input) then
            a1.gesture = nil

            if gesture.intent ~= DragIntent.Claim then
                return true
            end

            local unlock = a1.unlock
            a1.unlock = nil

            task.defer(function() -- Line: 49; upvalues: unlock (val), a1 (val)
                if unlock ~= nil then
                    unlock()
                end

                local current = a1.captureRef.current

                if current ~= nil then
                    current.Visible = false
                end
            end)

            local current = a1.latest.current

            if not current.isOpen then
                return true
            end

            current.onRelease((swipeMath.shouldCommit(gesture, swipeMath.closeSign(current.side), current.travel, current.distanceFraction, current.velocityThreshold, os.clock())))

            return true
        end

        return false
    end,
    reset = function(a1) -- Line: 138; upvalues: DragIntent (val); types: a1: table
        local gesture = a1.gesture
        a1.gesture = nil

        if gesture ~= nil and gesture.intent == DragIntent.Claim then
            local unlock = a1.unlock
            a1.unlock = nil

            task.defer(function() -- Line: 49; upvalues: unlock (val), a1 (val)
                if unlock ~= nil then
                    unlock()
                end

                local current = a1.captureRef.current

                if current ~= nil then
                    current.Visible = false
                end
            end)

            a1.latest.current.onCancel()
        end
    end,
}
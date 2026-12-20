-- Script path: game:GetService("CorePackages").Packages._Index.InputHandlers.InputHandlers.handleInput
-- Decompile time: 3.27 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.FocusNavigation)

local Heartbeat = require(script.Parent.Heartbeat)

local function cancellableDelay(a1, a2) -- Line: 28
    local u2 = false
    task.delay(
        a1,
        function() -- Line: 30; upvalues: u2 (ref), a2 (val)
            if not u2 then
                a2()
            end
        end
    )

    return {
        cancel = function() -- Line: 36; upvalues: u2 (ref)
            u2 = true
        end,
    }
end

return function(a1) -- Line: 42; upvalues: cancellableDelay (val), Heartbeat (val); types: a1: table
    local hold = a1.hold
    local u2 = nil
    local u3 = nil
    local u4 = false

    local function clearHeldState() -- Line: 49; upvalues: u2 (ref), u3 (ref), u4 (ref)
        if u2 then
            u2.cancel()

            u2 = nil
        end

        if u3 then
            u3:Disconnect()

            u3 = nil
        end

        u4 = false
    end

    return function(a1_2)
        -- Line: 61
        -- upvalues: u4 (ref), a1 (val), u2 (ref), u3 (ref), hold (val), cancellableDelay (upval), Heartbeat (upval)
        local UserInputState
        local eventData = a1_2.eventData
        local immediateDispatch = eventData and eventData.immediateDispatch or false
        u4 = immediateDispatch or u4

        if (if not eventData then nil else eventData.UserInputState) == Enum.UserInputState.Begin then
            if a1.onPress then
                a1.onPress(a1_2)
            end

            if u2 then
                u2.cancel()

                u2 = nil
            end

            if u3 then
                u3:Disconnect()

                u3 = nil
            end

            u4 = false

            if hold then
                if not immediateDispatch then
                    u2 = cancellableDelay(
                        hold.durationSeconds,
                        function() -- Line: 81; upvalues: hold (upval), u4 (upval), u3 (upval)
                            if not hold.allowReleaseAfterHold then
                                u4 = false
                            end

                            hold.onComplete()

                            if u3 then
                                u3:Disconnect()

                                u3 = nil
                            end
                        end
                    )
                    u3 = if not hold.onStep then nil else Heartbeat:Connect(hold.onStep)
                else
                    hold.onComplete()
                end
            end

            if not immediateDispatch then
                u4 = true
            else
                if u2 then
                    u2.cancel()

                    u2 = nil
                end

                if u3 then
                    u3:Disconnect()

                    u3 = nil
                end

                u4 = false
            end
        end

        if UserInputState == Enum.UserInputState.End then
            if a1.onRelease and u4 then
                a1.onRelease(a1_2)
            end

            if u2 then
                u2.cancel()

                u2 = nil
            end

            if u3 then
                u3:Disconnect()

                u3 = nil
            end

            u4 = false
        end

        if UserInputState == Enum.UserInputState.Cancel then
            if u2 then
                u2.cancel()

                u2 = nil
            end

            if u3 then
                u3:Disconnect()

                u3 = nil
            end

            u4 = false
        end
    end
end
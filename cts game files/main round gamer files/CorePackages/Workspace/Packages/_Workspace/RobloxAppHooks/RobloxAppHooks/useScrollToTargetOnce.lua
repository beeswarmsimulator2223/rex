-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useScrollToTargetOnce
-- Decompile time: 28.65 ms

local Parent = (script:FindFirstAncestor("RobloxAppHooks")).Parent
local React = require(Parent.React)
local userScrollInput = require(script.Parent.userScrollInput)
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

return function(a1)
    -- Line: 25
    -- upvalues: React (val), UserInputService (val), userScrollInput (val), RunService (val)
    -- types: a1: table
    local enabled = a1.enabled
    local ready = a1.ready
    local scrollTo = a1.scrollTo
    local scrollingFrameRef = a1.scrollingFrameRef
    local targetRef = a1.targetRef
    local u9 = a1.scrollingDirection == Enum.ScrollingDirection.X
    local u12 = a1.timeout or 10
    local requestKey = a1.requestKey
    local u18 = React.useRef(enabled)
    local u22 = React.useRef(requestKey)
    local v1 = {enabled, ready, scrollTo, u9, u12, requestKey}

    React.useEffect(
        function()
            -- Line: 34
            -- upvalues: requestKey (val), u22 (val), u18 (val), enabled (val), UserInputService (upval)
            -- upvalues: userScrollInput (upval), ready (val), u9 (val), u12 (val), RunService (upval)
            -- upvalues: scrollingFrameRef (val), targetRef (val), scrollTo (val)
            if requestKey ~= u22.current then
                u22.current = requestKey
                u18.current = true
            end

            if not enabled then
                u18.current = false
            end

            if not u18.current then
                return nil
            end

            local u13 = {}
            local u14 = nil

            local function finish() -- Line: 57; upvalues: u18 (upval), u13 (val), u14 (ref)
                u18.current = false

                for i, j in u13 do
                    j:Disconnect()
                end

                if u14 then
                    task.cancel(u14)

                    u14 = nil
                end
            end

            table.insert(
                u13,
                (UserInputService.InputBegan:Connect(function(a1)
                    -- Line: 64
                    -- upvalues: userScrollInput (upval), u18 (upval), u13 (val), u14 (ref)
                    -- types: a1: userdata
                    if userScrollInput.isUserInput(a1) then
                        u18.current = false

                        for i, j in u13 do
                            j:Disconnect()
                        end

                        if u14 then
                            task.cancel(u14)

                            u14 = nil
                        end
                    end
                end))
            )

            table.insert(
                u13,
                (UserInputService.InputChanged:Connect(function(a1)
                    -- Line: 72
                    -- upvalues: userScrollInput (upval), u18 (upval), u13 (val), u14 (ref)
                    -- types: a1: userdata
                    if userScrollInput.isUserScroll(a1) then
                        u18.current = false

                        for i, j in u13 do
                            j:Disconnect()
                        end

                        if u14 then
                            task.cancel(u14)

                            u14 = nil
                        end
                    end
                end))
            )

            if ready then
                local function getAxis(a1) -- Line: 80; upvalues: u9 (upval); types: a1: userdata
                    if u9 then
                        return a1.X
                    end

                    return a1.Y
                end

                u14 = (task.spawn(function()
                    -- Line: 83
                    -- upvalues: u12 (upval), RunService (upval), scrollingFrameRef (upval), targetRef (upval)
                    -- upvalues: u9 (upval), u14 (ref), u18 (upval), u13 (val), scrollTo (upval)
                    local AbsoluteCanvasSize, AbsolutePosition, AbsolutePosition_2, AbsoluteSize, AbsoluteWindowSize,
                        CanvasPosition, X, X_2, X_3, X_4, X_5, X_6, current, current_2, v1, v2, v3, v4
                    local v5 = nil
                    local v6 = nil
                    local v7 = nil
                    local v8 = 0

                    while v8 < u12 do
                        v8 = v8 + RunService.Heartbeat:Wait()
                        current = scrollingFrameRef.current
                        current_2 = targetRef.current

                        if current and current_2 then
                            AbsolutePosition = current_2.AbsolutePosition
                            X = if not u9 then AbsolutePosition.Y else AbsolutePosition.X
                            AbsolutePosition_2 = current.AbsolutePosition
                            X_2 = if not u9 then AbsolutePosition_2.Y else AbsolutePosition_2.X
                            v3 = X - X_2
                            CanvasPosition = current.CanvasPosition
                            X_3 = if not u9 then CanvasPosition.Y else CanvasPosition.X
                            v2 = v3 + X_3
                            AbsoluteSize = current_2.AbsoluteSize
                            X_4 = if not u9 then AbsoluteSize.Y else AbsoluteSize.X
                            AbsoluteCanvasSize = current.AbsoluteCanvasSize
                            X_5 = if not u9 then AbsoluteCanvasSize.Y else AbsoluteCanvasSize.X
                            v4 = false

                            if X_4 > 0 then
                                v4 = false
                                AbsoluteWindowSize = current.AbsoluteWindowSize
                                X_6 = if not u9 then AbsoluteWindowSize.Y else AbsoluteWindowSize.X

                                if X_6 > 0 then
                                    v1 = X_5 + 1
                                    v4 = v2 + X_4 <= v1
                                end
                            end

                            if v4 and v2 == v5 and X_4 == v6 and X_5 == v7 then
                                u14 = nil
                                u18.current = false

                                for i, j in u13 do
                                    j:Disconnect()
                                end

                                if u14 then
                                    task.cancel(u14)

                                    u14 = nil
                                end

                                scrollTo(current, current_2)

                                return
                            end

                            if not v4 then
                                v5 = nil
                                v6 = nil
                                v7 = nil
                            else
                                v5 = v2
                                v6 = X_4
                                v7 = X_5
                            end

                            continue
                        end

                        v5 = nil
                        v6 = nil
                        v7 = nil
                    end

                    u14 = nil
                    u18.current = false

                    for k, n in u13 do
                        n:Disconnect()
                    end

                    if u14 then
                        task.cancel(u14)

                        u14 = nil
                    end
                end))
            end

            return function() -- Line: 48; upvalues: u13 (val), u14 (ref)
                for i, j in u13 do
                    j:Disconnect()
                end

                if u14 then
                    task.cancel(u14)

                    u14 = nil
                end
            end
        end,
        v1
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useChatScroll
-- Decompile time: 15.30 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local chatScroll = require(script.Parent.chatScroll)
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)

return function(a1)
    -- Line: 44
    -- upvalues: React (val), FFlagBuildExperienceChatAccordionScrollAnchor (val), chatScroll (val)
    -- types: a1: boolean?
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(true)
    local u16 = React.useRef(true)
    local u20 = React.useRef(false)
    local u24 = React.useRef(0)
    local u28 = React.useRef(false)
    local u32 = React.useRef(nil)
    local u36 = React.useRef(false)
    local u40 = React.useRef(Vector2.zero)
    local u44 = React.useRef(Vector2.zero)
    local u48 = React.useRef(nil)
    local u55 = {}

    if FFlagBuildExperienceChatAccordionScrollAnchor then
        u55 = React.useRef(nil)
    end

    local u59 = React.useRef(nil)
    local u67 = React.useCallback(
        function() -- Line: 64; upvalues: u20 (val), u36 (val), u32 (val)
            local current = u20.current

            if current and not u36.current and u32.current ~= nil then
                u32.current()
            end

            u36.current = current
        end,
        {}
    )
    local u74 = React.useCallback(
        function() -- Line: 72; upvalues: u8 (val), u55 (ref), u59 (val), u20 (val), u36 (val)
            local current = u8.current

            if current then
                current.canvasPosition:Disconnect()
                current.canvasSize:Disconnect()
                current.windowSize:Disconnect()

                u8.current = nil
            end

            u55.current = nil
            u59.current = nil
            u20.current = false
            u36.current = false
        end,
        {}
    )
    local v1 = {a1}
    local u87 = React.useCallback(
        function()
            -- Line: 86
            -- upvalues: u4 (val), a1 (val), u40 (val), u44 (val), u24 (val), chatScroll (upval), u59 (val), u12 (val)
            -- upvalues: u16 (val), u20 (val)
            local current = u4.current

            if current then
                if a1 then
                    u40.current = current.AbsoluteCanvasSize
                    u44.current = current.AbsoluteWindowSize
                end

                u24.current = chatScroll.getDistanceFromBottom(current)
                u59.current = Vector2.new(current.AbsoluteCanvasSize.Y, current.AbsoluteWindowSize.Y)
                u12.current = chatScroll.isScrolledToBottom(current)
                u16.current = chatScroll.isScrolledToTop(current)
                u20.current = chatScroll.isScrolledNearTop(current)
            end
        end,
        v1
    )
    local v2 = {u67, u87, a1}
    local u97 = React.useCallback(
        function()
            -- Line: 102
            -- upvalues: u4 (val), u59 (val), a1 (val), u40 (val), u44 (val), u48 (val), u55 (ref)
            -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (upval), u87 (val), u28 (val), u12 (val)
            -- upvalues: u67 (val)
            local current_3, v1, v2
            local current = u4.current

            if current ~= nil then
                local current_2 = u59.current

                if current_2 ~= nil then
                    if current_2.X == current.AbsoluteCanvasSize.Y
                        and current_2.Y == current.AbsoluteWindowSize.Y then
                        v1 = a1

                        if v1 then
                            v1 = false

                            if current ~= nil then
                                v1 = true

                                if current.AbsoluteCanvasSize == u40.current then
                                    v1 = current.AbsoluteWindowSize ~= u44.current
                                end
                            end
                        end

                        v2 = a1

                        if v2 then
                            v2 = false

                            if current ~= nil then
                                v2 = current.CanvasPosition == u48.current
                            end
                        end

                        current_3 = u55.current

                        if FFlagBuildExperienceChatAccordionScrollAnchor
                            and current_3 ~= nil
                            and current ~= nil
                            and 0.5
                                < (math.abs(current.CanvasPosition.Y - current_3.canvasPositionY)) then
                            u55.current = nil
                        end

                        u87()

                        if u28.current and not u12.current and not v1 and not v2 then
                            u28.current = false
                        end

                        u67()

                        return
                    end

                    return
                end
            end

            v1 = a1

            if v1 then
                v1 = false

                if current ~= nil then
                    v1 = true

                    if current.AbsoluteCanvasSize == u40.current then
                        v1 = current.AbsoluteWindowSize ~= u44.current
                    end
                end
            end

            v2 = a1

            if v2 then
                v2 = false

                if current ~= nil then
                    v2 = current.CanvasPosition == u48.current
                end
            end

            current_3 = u55.current

            if FFlagBuildExperienceChatAccordionScrollAnchor
                and current_3 ~= nil
                and current ~= nil
                and 0.5 < (math.abs(current.CanvasPosition.Y - current_3.canvasPositionY)) then
                u55.current = nil
            end

            u87()

            if u28.current and not u12.current and not v1 and not v2 then
                u28.current = false
            end

            u67()
        end,
        v2
    )
    local u102 = React.useCallback(
        function() -- Line: 144; upvalues: u4 (val)
            local current = u4.current
            local v1 = false

            if current ~= nil then
                v1 = current.AbsoluteCanvasSize.Y <= current.AbsoluteWindowSize.Y
            end

            return v1
        end,
        {}
    )
    local u107 = React.useCallback(
        function(a1) -- Line: 149; upvalues: u55 (ref), chatScroll (upval); types: a1: userdata
            local current = u55.current

            if current == nil then
                return false
            end

            if not current.instance:IsDescendantOf(a1) then
                u55.current = nil
                return false
            end

            local v1 = (chatScroll.getOffsetInViewport(a1, current.instance)) - current.offsetY

            if v1 == 0 then
                return true
            end

            local v2 = a1.CanvasPosition.Y + v1
            local v3 = chatScroll.getBottomCanvasPosition(a1)

            if not (v2 < 0) and not (v3 < v2) then
                current.canvasPositionY = v2
                a1.CanvasPosition = Vector2.new(0, v2)

                return true
            end

            u55.current = nil
            a1.CanvasPosition = Vector2.new(0, (math.clamp(v2, 0, v3)))

            return true
        end,
        {}
    )
    local v3 = {u107, u87}
    local u114 = React.useCallback(
        function()
            -- Line: 176
            -- upvalues: u4 (val), FFlagBuildExperienceChatAccordionScrollAnchor (upval), u107 (val), chatScroll (upval)
            -- upvalues: u24 (val), u87 (val)
            local current = u4.current

            if current then
                if not FFlagBuildExperienceChatAccordionScrollAnchor or not u107(current) then
                    chatScroll.syncScrollFromBottom(current, u24.current)
                end

                u87()
            end
        end,
        v3
    )
    local v4 = {a1, u87}
    local u121 = React.useCallback(
        function() -- Line: 186; upvalues: u4 (val), a1 (val), u48 (val), u87 (val)
            local current = u4.current

            if current then
                current.CanvasPosition = Vector2.new(0, 9007199254740992)

                if a1 then
                    u48.current = current.CanvasPosition
                    u87()
                end
            end
        end,
        v4
    )
    local v5 = {u114}
    local u127 = React.useCallback(
        function() -- Line: 197; upvalues: u12 (val), u114 (val)
            if u12.current then
                u114()
            end
        end,
        v5
    )
    local v6 = {u87}
    local u133 = React.useCallback(
        function() -- Line: 203; upvalues: u87 (val)
            u87()
        end,
        v6
    )
    local v7 = {u74, u121, u114, u67, u87, u97}
    local u144 = React.useCallback(
        function(a1)
            -- Line: 208
            -- upvalues: u4 (val), u74 (val), u28 (val), u121 (val), u87 (val), u114 (val), u67 (val)
            -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (upval), u55 (ref), u8 (val), u97 (val)
            -- types: a1: userdata?
            if u4.current == a1 then
                return
            end

            u74()

            u4.current = a1

            if not a1 then
                return
            end

            if not u28.current then
                u87()
                u114()
                task.defer(u114)
            else
                u121()
            end

            local function onScrollViewportChanged()
                -- Line: 228
                -- upvalues: u28 (upval), u121 (upval), u114 (upval), u87 (upval), u67 (upval)
                if not u28.current then
                    u114()
                    task.defer(u114)
                else
                    u121()
                end

                u87()
                u67()
            end

            local v1 = onScrollViewportChanged

            if FFlagBuildExperienceChatAccordionScrollAnchor then
                function v1()
                    -- Line: 241
                    -- upvalues: u55 (upval), u28 (upval), u121 (upval), u114 (upval), u87 (upval), u67 (upval)
                    u55.current = nil

                    if not u28.current then
                        u114()
                        task.defer(u114)
                    else
                        u121()
                    end

                    u87()
                    u67()
                end
            end

            u8.current = {
                canvasPosition = (a1:GetPropertyChangedSignal("CanvasPosition")):Connect(u97),
                canvasSize = (a1:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(onScrollViewportChanged),
                windowSize = (a1:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(v1),
            }
            u67()
        end,
        v7
    )
    local u149 = React.useCallback(
        function(a1)
            -- Line: 271
            -- upvalues: u4 (val), u28 (val), chatScroll (upval), u55 (ref)
            -- types: a1: userdata?
            local current = u4.current

            if current ~= nil and a1 ~= nil and a1:IsDescendantOf(current) then
                u28.current = false
                local u9 = {instance = a1}
                u9.offsetY = chatScroll.getOffsetInViewport(current, a1)
                u9.canvasPositionY = current.CanvasPosition.Y
                u55.current = u9

                task.delay(
                    0.25,
                    function() -- Line: 283; upvalues: u55 (upval), u9 (val)
                        if u55.current == u9 then
                            u55.current = nil
                        end
                    end
                )
            end
        end,
        {}
    )
    local v8 = {u121}
    local u155 = React.useCallback(
        function() -- Line: 290; upvalues: u55 (ref), u24 (val), u12 (val), u28 (val), u121 (val)
            u55.current = nil
            u24.current = 0
            u12.current = true
            u28.current = true

            u121()
        end,
        v8
    )
    local v9 = {u87}
    local u161 = React.useCallback(
        function() -- Line: 298; upvalues: u87 (val)
            u87()
        end,
        v9
    )
    local v10 = {u114}
    local u167 = React.useCallback(
        function() -- Line: 302; upvalues: u12 (val), u55 (ref), u24 (val), u114 (val)
            if u12.current then
                u55.current = nil
                u24.current = 0

                u114()
            end
        end,
        v10
    )
    local v11 = {u114}
    local u173 = React.useCallback(
        function() -- Line: 310; upvalues: u55 (ref), u24 (val), u12 (val), u114 (val)
            u55.current = nil
            u24.current = 0
            u12.current = true

            u114()
            task.defer(u114)
        end,
        v11
    )
    local v12 = {u67}
    local u179 = React.useCallback(
        function(a1) -- Line: 318; upvalues: u32 (val), u36 (val), u67 (val); types: a1: function?
            u32.current = a1
            u36.current = false

            task.defer(u67)
        end,
        v12
    )
    local v13 = {u74}

    React.useEffect(
        function() -- Line: 324; upvalues: u74 (val)
            return u74
        end,
        v13
    )

    return (React.useMemo(
        function()
            -- Line: 329
            -- upvalues: u144 (val), u149 (val), u155 (val), u127 (val), u133 (val), u161 (val), u167 (val), u173 (val)
            -- upvalues: u102 (val), u12 (val), u16 (val), u20 (val), u179 (val)
            return {
                setScrollingFrame = u144,
                anchorToInstance = u149,
                lockToBottom = u155,
                scrollToBottomIfNeeded = u127,
                captureDistanceFromBottom = u133,
                captureStickToBottomForSend = u161,
                scrollToBottomAfterSend = u167,
                scrollToBottomUnconditionally = u173,
                isViewportUnderfilled = u102,
                isAtBottomRef = u12,
                isAtTopRef = u16,
                isNearTopRef = u20,
                setOnScrolledToTop = u179,
            }
        end,
        {u144, u149, u155, u127, u133, u161, u167, u173, u102, u179}
    ))
end
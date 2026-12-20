-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useSnappingFeedImpressions
-- Decompile time: 12.61 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)

require(Parent.SduiCoreSystem)

local sendSduiFeedItemImpressions = require(SduiSharedContent.Components.sendSduiFeedItemImpressions)

local function overlaps(a1, a2, a3, a4) -- Line: 31; types: a1: userdata, a2: userdata, a3: userdata, a4: userdata
    local v1 = false

    if 0 < a4.X then
        v1 = false

        if 0 < a4.Y then
            v1 = false

            if a3.X < a2.X then
                v1 = false

                if a3.Y < a2.Y then
                    v1 = false

                    if a1.X < a3.X + a4.X then
                        v1 = a1.Y < a3.Y + a4.Y
                    end
                end
            end
        end
    end

    return v1
end

local function isFeedOnScreen(a1) -- Line: 41; types: a1: userdata?
    if a1 == nil then
        return false
    end

    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local AbsolutePosition_2, AbsoluteSize_2, v1
        local AbsolutePosition = a1.AbsolutePosition
        local v2 = AbsolutePosition + AbsoluteSize

        if not a1.Visible then
            return false
        end

        local v3 = nil
        local Parent = a1.Parent

        while Parent ~= nil do
            if not Parent:IsA("GuiObject") then
                if Parent:IsA("LayerCollector") then
                    if not Parent.Enabled then
                        return false
                    end

                    v3 = Parent
                    break
                end
            else
                if not Parent.Visible then
                    return false
                end

                if Parent:IsA("CanvasGroup") and 1 <= Parent.GroupTransparency then
                    return false
                end

                if Parent.ClipsDescendants then
                    AbsolutePosition_2 = Parent.AbsolutePosition
                    AbsoluteSize_2 = Parent.AbsoluteSize
                    v1 = false

                    if 0 < AbsoluteSize_2.X then
                        v1 = false

                        if 0 < AbsoluteSize_2.Y then
                            v1 = false

                            if AbsolutePosition_2.X < v2.X then
                                v1 = false

                                if AbsolutePosition_2.Y < v2.Y then
                                    v1 = false

                                    if AbsolutePosition.X
                                        < AbsolutePosition_2.X + AbsoluteSize_2.X then
                                        v1 = AbsolutePosition.Y
                                            < AbsolutePosition_2.Y + AbsoluteSize_2.Y
                                    end
                                end
                            end
                        end
                    end

                    if not v1 then
                        return false
                    end
                end
            end

            Parent = Parent.Parent
        end

        if v3 == nil then
            return false
        end

        local AbsoluteSize_3 = v3.AbsoluteSize

        if not (AbsoluteSize_3.X <= 0) and not (AbsoluteSize_3.Y <= 0) then
            local AbsolutePosition_3 = v3.AbsolutePosition
            local v4 = false

            if 0 < AbsoluteSize_3.X then
                v4 = false

                if 0 < AbsoluteSize_3.Y then
                    v4 = false

                    if AbsolutePosition_3.X < v2.X then
                        v4 = false

                        if AbsolutePosition_3.Y < v2.Y then
                            v4 = false

                            if AbsolutePosition.X < AbsolutePosition_3.X + AbsoluteSize_3.X then
                                v4 = AbsolutePosition.Y
                                    < AbsolutePosition_3.Y + AbsoluteSize_3.Y
                            end
                        end
                    end
                end
            end

            return v4
        end

        return false
    end

    return false
end

return function(a1)
    -- Line: 97
    -- upvalues: React (val), isFeedOnScreen (val), sendSduiFeedItemImpressions (val)
    -- types: a1: table
    local u4 = React.useRef(a1)
    u4.current = a1
    local u8 = React.useRef({})
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(nil)
    local u24 = React.useRef(true)
    local u28 = React.useRef(nil)
    local u33 = React.useCallback(
        function() -- Line: 110; upvalues: u20 (val)
            local current = u20.current

            if current ~= nil then
                u20.current = nil
                task.cancel(current)
            end
        end,
        {}
    )
    local v1 = {u33}
    local u39 = React.useCallback(
        function()
            -- Line: 118
            -- upvalues: u12 (val), u4 (val), u8 (val), u33 (val), isFeedOnScreen (upval), u20 (val), u28 (val)
            -- upvalues: u24 (val), sendSduiFeedItemImpressions (upval)
            local current = u12.current
            local current_2 = u4.current

            if current ~= nil
                and not u8.current[current]
                and current_2.feedItems[current] ~= nil then
                if not isFeedOnScreen(current_2.scrollingFrame) then
                    if u20.current == nil then
                        u20.current = task.delay(
                            0.25,
                            function() -- Line: 131; upvalues: u20 (upval), u28 (upval), u24 (upval)
                                u20.current = nil
                                local current = u28.current

                                if u24.current and current then
                                    current()
                                end
                            end
                        )
                    end

                    return
                end

                u12.current = nil
                u33()

                u8.current[current] = true
                local sduiContext = current_2.sduiContext

                sendSduiFeedItemImpressions(
                    sduiContext,
                    current_2.feedItems,
                    {current},
                    sduiContext.configKey or sduiContext.appPage
                )

                return
            end

            u12.current = nil
            u33()
        end,
        v1
    )
    u28.current = u39
    local u44 = React.useRef(a1.sduiContext.dataUpdatedTimestamp)
    local u49 = React.useCallback(
        function() -- Line: 158; upvalues: u4 (val), u44 (val), u8 (val)
            local dataUpdatedTimestamp = u4.current.sduiContext.dataUpdatedTimestamp

            if u44.current == dataUpdatedTimestamp then
                return false
            end

            u44.current = dataUpdatedTimestamp
            u8.current = {}

            return true
        end,
        {}
    )
    local v2 = {a1.sduiContext.dataUpdatedTimestamp, u49, u39}

    React.useEffect(
        function() -- Line: 171; upvalues: u49 (val), u12 (val), u16 (val), u39 (val)
            if u49() then
                u12.current = u16.current
                u39()
            end
        end,
        v2
    )

    v2 = {u33}
    React.useEffect(
        function() -- Line: 178; upvalues: u24 (val), u33 (val)
            u24.current = true
            return function() -- Line: 180; upvalues: u24 (upval), u33 (upval)
                u24.current = false
                u33()
            end
        end,
        v2
    )

    return React.useCallback(
        function(a1) -- Line: 186; upvalues: u49 (val), u16 (val), u12 (val), u39 (val); types: a1: number
            u49()

            u16.current = a1
            u12.current = a1

            u39()
        end,
        {u39, u49}
    )
end
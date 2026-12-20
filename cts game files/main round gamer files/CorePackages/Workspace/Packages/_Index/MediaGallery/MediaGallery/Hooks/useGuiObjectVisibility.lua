-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useGuiObjectVisibility
-- Decompile time: 6.35 ms

local RunService = game:GetService("RunService")
local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local getIsInstanceVisible = (require(Parent.VideoUtils)).getIsInstanceVisible
local MediaGalleryConstants = require(MediaGallery.MediaGalleryConstants)
local VIDEO_VISIBLE_PERCENT = MediaGalleryConstants.VIDEO_VISIBLE_PERCENT
local VISIBILITY_SCAN_DEBOUNCE_SEC = MediaGalleryConstants.VISIBILITY_SCAN_DEBOUNCE_SEC

return function(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: React (val), getIsInstanceVisible (val), VIDEO_VISIBLE_PERCENT (val), RunService (val)
    -- upvalues: VISIBILITY_SCAN_DEBOUNCE_SEC (val)
    -- types: a1: table, a2: boolean, a3: function?, a4: function?
    local u7 = React.useRef(nil)
    local v1 = {a2, a1, a3, a4}

    React.useEffect(
        function()
            -- Line: 32
            -- upvalues: a2 (val), a1 (val), getIsInstanceVisible (upval), VIDEO_VISIBLE_PERCENT (upval), u7 (val)
            -- upvalues: a4 (val), RunService (upval), a3 (val), VISIBILITY_SCAN_DEBOUNCE_SEC (upval)
            if a2 and a1.current then
                local current = a1.current
                local u5 = {}
                local u6 = nil
                local u7_2 = 0

                local function getViewportBounds() -- Line: 43
                    local CurrentCamera = workspace.CurrentCamera

                    if not CurrentCamera then
                        return nil
                    end

                    return {min = Vector2.new(0, 0), max = CurrentCamera.ViewportSize}
                end

                local function isVisible()
                    -- Line: 51
                    -- upvalues: getIsInstanceVisible (upval), current (val), VIDEO_VISIBLE_PERCENT (upval)
                    local CurrentCamera = workspace.CurrentCamera
                    local v1 = if CurrentCamera then
                        {min = Vector2.new(0, 0), max = CurrentCamera.ViewportSize}
                    else
                        nil

                    if not v1 then
                        return false
                    end

                    return getIsInstanceVisible(current, v1, VIDEO_VISIBLE_PERCENT)
                end

                local u11 = nil

                local function disconnectRenderStep() -- Line: 62; upvalues: u7 (upval), a4 (upval)
                    if u7.current then
                        u7.current:Disconnect()

                        u7.current = nil

                        if a4 then
                            a4()
                        end
                    end
                end

                local function disconnectLayoutSignals() -- Line: 72; upvalues: u5 (ref), u6 (ref)
                    for i, j in u5 do
                        j:Disconnect()
                    end

                    u5 = {}

                    if u6 then
                        task.cancel(u6)

                        u6 = nil
                    end
                end

                local function u14()
                    -- Line: 83
                    -- upvalues: u7 (upval), disconnectLayoutSignals (val), RunService (upval)
                    -- upvalues: getIsInstanceVisible (upval), current (val), VIDEO_VISIBLE_PERCENT (upval), a3 (upval)
                    -- upvalues: a4 (upval), u11 (ref)
                    if u7.current then
                        return
                    end

                    disconnectLayoutSignals()

                    u7.current = RunService.RenderStepped:Connect(function(a1)
                        -- Line: 90
                        -- upvalues: getIsInstanceVisible (upval), current (upval), VIDEO_VISIBLE_PERCENT (upval)
                        -- upvalues: a3 (upval), u7 (upval), a4 (upval), u11 (upval)
                        local CurrentCamera = workspace.CurrentCamera
                        local v1 = if CurrentCamera then
                            {min = Vector2.new(0, 0), max = CurrentCamera.ViewportSize}
                        else
                            nil

                        if if v1 then getIsInstanceVisible(current, v1, VIDEO_VISIBLE_PERCENT) else false then
                            if not a3 then
                                return
                            end

                            a3(a1)

                            return
                        end

                        if u7.current then
                            u7.current:Disconnect()

                            u7.current = nil

                            if a4 then
                                a4()
                            end
                        end

                        u11()
                    end)
                end

                function u11()
                    -- Line: 102
                    -- upvalues: u5 (ref), u6 (ref), u7_2 (ref), VISIBILITY_SCAN_DEBOUNCE_SEC (upval)
                    -- upvalues: getIsInstanceVisible (upval), current (val), VIDEO_VISIBLE_PERCENT (upval), u14 (ref)
                    if #u5 > 0 then
                        return
                    end

                    local function onLayoutChange()
                        -- Line: 107
                        -- upvalues: u6 (upval), u7_2 (upval), VISIBILITY_SCAN_DEBOUNCE_SEC (upval)
                        -- upvalues: getIsInstanceVisible (upval), current (upval), VIDEO_VISIBLE_PERCENT (upval)
                        -- upvalues: u14 (upval)
                        if u6 then
                            return
                        end

                        local v1 = math.max(0, u7_2 + VISIBILITY_SCAN_DEBOUNCE_SEC - (tick()))

                        if v1 > 0 then
                            u6 = task.delay(
                                v1,
                                function()
                                    -- Line: 113
                                    -- upvalues: u6 (upval), u7_2 (upval), getIsInstanceVisible (upval), current (upval)
                                    -- upvalues: VIDEO_VISIBLE_PERCENT (upval), u14 (upval)
                                    u6 = nil
                                    u7_2 = tick()
                                    local CurrentCamera = workspace.CurrentCamera
                                    local v1 = if CurrentCamera then
                                        {
                                            min = Vector2.new(0, 0),
                                            max = CurrentCamera.ViewportSize,
                                        }
                                    else
                                        nil

                                    if if v1 then
                                        getIsInstanceVisible(current, v1, VIDEO_VISIBLE_PERCENT)
                                    else
                                        false then
                                        u14()
                                    end
                                end
                            )
                            return
                        end

                        u7_2 = tick()
                        local CurrentCamera = workspace.CurrentCamera
                        local v2 = if CurrentCamera then
                            {min = Vector2.new(0, 0), max = CurrentCamera.ViewportSize}
                        else
                            nil

                        if if v2 then getIsInstanceVisible(current, v2, VIDEO_VISIBLE_PERCENT) else false then
                            u14()
                        end
                    end

                    u5 = {
                        (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(onLayoutChange),
                        ((current:GetPropertyChangedSignal("AbsoluteSize")):Connect(onLayoutChange)),
                    }
                end

                local CurrentCamera = workspace.CurrentCamera
                local v1 = if CurrentCamera then
                    {min = Vector2.new(0, 0), max = CurrentCamera.ViewportSize}
                else
                    nil

                if not (if v1 then getIsInstanceVisible(current, v1, VIDEO_VISIBLE_PERCENT) else false) then
                    u11()
                else
                    u14()
                end

                return function() -- Line: 140; upvalues: disconnectLayoutSignals (val), u7 (upval), a4 (upval)
                    disconnectLayoutSignals()

                    if u7.current then
                        u7.current:Disconnect()

                        u7.current = nil

                        if a4 then
                            a4()
                        end
                    end
                end
            end

            return nil
        end,
        v1
    )
end
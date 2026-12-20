-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarSlideIn
-- Decompile time: 25.31 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local GetInspectAvatarHeroStore = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)

require(Parent.EditProfileBackground)
require(script.Parent.Types)

local u41 = {rootHeight = 0, progress = 0, heroPosition = Vector2.zero, heroSize = Vector2.zero}

local function ease(a1) -- Line: 79; upvalues: TweenService (val); types: a1: number
    return TweenService:GetValue(a1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
end

local function panelTop(a1) -- Line: 83; types: a1: table
    return a1.heroPosition.Y + a1.heroSize.Y
end

return function(a1)
    -- Line: 87
    -- upvalues: RunService (val), UserInputService (val), React (val), u41 (val), HttpService (val), TweenService (val)
    -- upvalues: GetInspectAvatarHeroStore (val)
    -- types: a1: table
    local serviceOverrides = a1.serviceOverrides
    local runService = if not serviceOverrides then
        RunService
    else
        if not serviceOverrides.runService then RunService else serviceOverrides.runService
    local userInputService = if not serviceOverrides then
        UserInputService
    else
        if not serviceOverrides.userInputService then
            UserInputService
        else
            serviceOverrides.userInputService
    local clock = if not serviceOverrides then
        os.clock
    else
        if not serviceOverrides.clock then os.clock else serviceOverrides.clock
    local scene = a1.scene
    local u25 = React.useState(function() -- Line: 96; upvalues: a1 (val)
        return {isInstant = a1.reducedMotion == true, keepScroll = a1.keepScroll == true}
    end)
    local u29 = React.useRef(nil)
    local u33 = React.useRef(0)
    local u37 = React.useRef(nil)
    local u41_2, u42 = React.useBinding(u41)
    local v1, u47 = React.useState(false)
    local u51 = React.useRef(false)
    local u55 = React.useRef(false)
    local u59 = React.useRef(a1.onClosed)
    u59.current = a1.onClosed
    local u64 = React.useRef(nil)
    local v2 = {scene, runService, u42, u25}

    React.useEffect(
        function()
            -- Line: 115
            -- upvalues: scene (val), u51 (val), u55 (val), u59 (val), u25 (val), u64 (val), u41 (upval)
            -- upvalues: HttpService (upval), runService (val), u29 (val), u37 (val), u33 (val), TweenService (upval)
            -- upvalues: u42 (val)
            local u25_2

            if not scene then
                if u51.current and not u55.current then
                    u55.current = true
                    u59.current()
                end

                return nil
            end

            local viewportFrame = scene.viewportFrame
            local u19 = if not u25.keepScroll then
                viewportFrame:FindFirstAncestorWhichIsA("ScrollingFrame")
            else
                nil
            local current = u64.current

            if not current or current.scene ~= scene then
                u25_2 = {progress = 0, scene = scene}
                u25_2.startCanvas = if not u19 then
                    nil
                else
                    if not (0 < u19.CanvasPosition.Y) then nil else u19.CanvasPosition
            else
                u25_2 = current
            end

            u64.current = u25_2
            local u39 = u41
            local u46 = "InspectAvatarSlideIn_" .. HttpService:GenerateGUID(false)
            local u50 = if not u25.isInstant then 0.32 else 0.001
            local u54 = if not u25.isInstant then 0.26 else 0.001

            runService:BindToRenderStep(
                u46,
                Enum.RenderPriority.Last.Value,
                function(a1)
                    -- Line: 144
                    -- upvalues: u51 (upval), u29 (upval), u37 (upval), u33 (upval), u25_2 (val), u54 (val), u50 (val)
                    -- upvalues: TweenService (upval), u19 (val), viewportFrame (val), u39 (ref), u42 (upval)
                    -- upvalues: u55 (upval), u59 (upval)
                    -- types: a1: number
                    local current = u51.current
                    local current_2 = u29.current
                    local current_3 = u37.current

                    if not current_2 or not current_3 then
                        if not current then
                            u25_2.progress = math.min(1, u25_2.progress + a1 / u50)
                        else
                            u25_2.progress = math.max(0, u25_2.progress - a1 / u54)
                        end
                    elseif not current then
                        u25_2.progress = 1
                            - (1
                                - (1
                                    - math.clamp(current_2.offset / (math.max(1, u33.current)), 0, 1)))
                                ^ 0.3333333333333333
                    elseif not current then
                        u25_2.progress = math.min(1, u25_2.progress + a1 / u50)
                    else
                        u25_2.progress = math.max(0, u25_2.progress - a1 / u54)
                    end

                    local progress_3 = u25_2.progress
                    local Value = TweenService:GetValue(progress_3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
                    local startCanvas = u25_2.startCanvas

                    if u19 and startCanvas and not current then
                        u19.CanvasPosition = Vector2.new(startCanvas.X, startCanvas.Y * (1 - Value))

                        if Value >= 1 then
                            u25_2.startCanvas = nil
                        end
                    end

                    if current_3 then
                        local v1 = viewportFrame.AbsolutePosition - current_3.AbsolutePosition
                        local AbsoluteSize = viewportFrame.AbsoluteSize
                        local Y_3 = current_3.AbsoluteSize.Y
                        u33.current = math.max(0, Y_3 - (v1.Y + AbsoluteSize.Y))

                        if v1 ~= u39.heroPosition
                            or AbsoluteSize ~= u39.heroSize
                            or Y_3 ~= u39.rootHeight
                            or Value ~= u39.progress then
                            u39 = {
                                heroPosition = v1,
                                heroSize = AbsoluteSize,
                                rootHeight = Y_3,
                                progress = Value,
                            }
                            u42(u39)
                        end
                    end

                    if current and progress_3 <= 0 and not u55.current then
                        u55.current = true
                        u59.current()
                    end
                end
            )

            return function() -- Line: 196; upvalues: runService (upval), u46 (val)
                runService:UnbindFromRenderStep(u46)
            end
        end,
        v2
    )

    v2 = {scene}
    local v3 = React.useCallback(
        function() -- Line: 201; upvalues: u51 (val), u47 (val), scene (val), u55 (val), u59 (val)
            if u51.current then
                return
            end

            u51.current = true
            u47(true)

            if not scene then
                u55.current = true
                u59.current()
            end
        end,
        v2
    )
    local u88 = React.useRef(v3)
    u88.current = v3
    local v4 = {scene, clock}
    v2 = React.useCallback(
        function(a1, a2)
            -- Line: 216
            -- upvalues: scene (val), u51 (val), u29 (val), u64 (val), TweenService (upval), u33 (val), clock (val)
            -- types: a1: userdata?, a2: userdata
            if scene and not u51.current and not u29.current then
                local v1, v2

                if not (a2.UserInputType == Enum.UserInputType.Touch)
                    and a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                local current = u64.current

                if not current then
                    v2 = 0
                else
                    local progress = current.progress
                    v2 = (1
                        - TweenService:GetValue(progress, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out))
                        * u33.current
                end

                u29.current = {
                    velocity = 0,
                    input = a2,
                    isTouch = v1,
                    startY = a2.Position.Y,
                    startOffset = v2,
                    offset = v2,
                    lastY = a2.Position.Y,
                    lastTime = clock(),
                }
            end
        end,
        v4
    )
    local v5 = {userInputService, clock}

    React.useEffect(
        function() -- Line: 238; upvalues: u29 (val), clock (val), u33 (val), u88 (val), userInputService (val)
            local function isHandleInput(a1, a2, a3) -- Line: 239; types: a1: table, a2: userdata
                if a1.isTouch then
                    return a2 == a1.input
                end

                return a2.UserInputType == a3
            end

            local function letGo(a1)
                -- Line: 245
                -- upvalues: u29 (upval), clock (upval), u33 (upval), u88 (upval)
                -- types: a1: table
                u29.current = nil
                local velocity = if not (0.1 < clock() - a1.lastTime) then a1.velocity else 0
                local v1 = math.max(80, u33.current * 0.25)

                if not (a1.startOffset < a1.offset) then
                    if velocity >= 800 then
                        u88.current()
                    end
                elseif v1 <= a1.offset or velocity >= 800 then
                    u88.current()
                end
            end

            local u7 = userInputService.InputChanged:Connect(function(a1)
                -- Line: 254
                -- upvalues: u29 (upval), userInputService (upval), clock (upval), u33 (upval), u88 (upval)
                -- types: a1: userdata
                local current = u29.current

                if current then
                    local MouseMovement = Enum.UserInputType.MouseMovement
                    local v1 = if not current.isTouch then
                        a1.UserInputType == MouseMovement
                    else
                        a1 == current.input

                    if v1 then
                        if not current.isTouch
                            and not userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                            u29.current = nil
                            local velocity = if not (0.1 < clock() - current.lastTime) then
                                current.velocity
                            else
                                0
                            local v2 = math.max(80, u33.current * 0.25)

                            if not (current.startOffset < current.offset) then
                                if velocity >= 800 then
                                    u88.current()
                                end
                            elseif v2 <= current.offset or velocity >= 800 then
                                u88.current()
                            end

                            return
                        end

                        v1 = clock()
                        local Y = a1.Position.Y
                        local v3 = v1 - current.lastTime

                        if v3 > 0 then
                            current.velocity = (Y - current.lastY) / v3
                        end

                        current.lastY = Y
                        current.lastTime = v1
                        current.offset = math.max(0, current.startOffset + Y - current.startY)
                    end
                end
            end)
            local u13 = userInputService.InputEnded:Connect(function(a1)
                -- Line: 274
                -- upvalues: u29 (upval), clock (upval), u33 (upval), u88 (upval)
                -- types: a1: userdata
                local current = u29.current

                if current then
                    local MouseButton1 = Enum.UserInputType.MouseButton1

                    if if not current.isTouch then
                        a1.UserInputType == MouseButton1
                    else
                        a1 == current.input then
                        u29.current = nil
                        local velocity = if not (0.1 < clock() - current.lastTime) then
                            current.velocity
                        else
                            0
                        local v1 = math.max(80, u33.current * 0.25)

                        if not (current.startOffset < current.offset) then
                            if velocity >= 800 then
                                u88.current()
                            end
                        elseif v1 <= current.offset or velocity >= 800 then
                            u88.current()
                        end
                    end
                end
            end)
            local u19 = userInputService.WindowFocusReleased:Connect(function()
                -- Line: 281
                -- upvalues: u29 (upval), clock (upval), u33 (upval), u88 (upval)
                local current = u29.current

                if current then
                    u29.current = nil
                    local velocity = if not (0.1 < clock() - current.lastTime) then
                        current.velocity
                    else
                        0
                    local v1 = math.max(80, u33.current * 0.25)

                    if not (current.startOffset < current.offset) then
                        if velocity >= 800 then
                            u88.current()
                        end
                    elseif v1 <= current.offset or velocity >= 800 then
                        u88.current()
                    end
                end
            end)

            return function() -- Line: 287; upvalues: u7 (val), u13 (val), u19 (val), u29 (upval)
                u7:Disconnect()
                u13:Disconnect()
                u19:Disconnect()

                u29.current = nil
            end
        end,
        v5
    )

    v5 = {u41_2}
    local u112 = React.useMemo(
        function() -- Line: 295; upvalues: u41_2 (val)
            return {
                heroPosition = u41_2:map(function(a1) -- Line: 297; types: a1: table
                    return UDim2.fromOffset(a1.heroPosition.X, a1.heroPosition.Y)
                end),
                heroSize = u41_2:map(function(a1) -- Line: 300; types: a1: table
                    return UDim2.fromOffset(a1.heroSize.X, a1.heroSize.Y)
                end),
                panelPosition = u41_2:map(function(a1) -- Line: 303; types: a1: table
                    local v1 = a1.heroPosition.Y + a1.heroSize.Y
                    return UDim2.fromOffset(a1.heroPosition.X, v1 + (1 - a1.progress) * (math.max(0, a1.rootHeight - v1)))
                end),
                panelSize = u41_2:map(function(a1) -- Line: 308; types: a1: table
                    return UDim2.fromOffset(a1.heroSize.X, (math.max(0, a1.rootHeight - (a1.heroPosition.Y + a1.heroSize.Y))))
                end),
                chromeFade = u41_2:map(function(a1) -- Line: 311; types: a1: table
                    return a1.progress
                end),
            }
        end,
        v5
    )
    local userId = a1.userId
    local v6 = {scene, userId, u112}

    React.useEffect(
        function() -- Line: 318; upvalues: scene (val), GetInspectAvatarHeroStore (upval), u112 (val), userId (val)
            if not scene then
                return nil
            end

            local u4 = GetInspectAvatarHeroStore(false)
            local chromeFade = u112.chromeFade

            u4.setChromeFade(userId, chromeFade)

            return function() -- Line: 325; upvalues: u4 (val), userId (upval), chromeFade (val)
                if (u4.getChromeFades(false))[userId] == chromeFade then
                    u4.setChromeFade(userId, nil)
                end
            end
        end,
        v6
    )

    return {
        scene = scene,
        rootRef = u37,
        heroPosition = u112.heroPosition,
        heroSize = u112.heroSize,
        panelPosition = u112.panelPosition,
        panelSize = u112.panelSize,
        isClosing = v1,
        requestClose = v3,
        onHandleInputBegan = v2,
    }
end
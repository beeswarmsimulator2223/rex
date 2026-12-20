-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.ModelViewport
-- Decompile time: 46.22 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Motion = require(Parent.Motion)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local u18 = {}
u18[Enum.KeyCode.Left] = (Vector2.new(-1, 0))
u18[Enum.KeyCode.Right] = (Vector2.new(1, 0))
u18[Enum.KeyCode.Up] = (Vector2.new(0, -1))
u18[Enum.KeyCode.Down] = (Vector2.new(0, 1))

local function getCameraDistance(a1, a2, a3) -- Line: 43; types: a1: number, a2: vector, a3: userdata
    local v1 = if not (0 < a3.X) then
        1
    else
        if not (0 < a3.Y) then 1 else a3.X / a3.Y
    local v2 = math.atan((math.tan((math.rad(a1)) / 2)) * (math.min(1, v1)))

    return (math.max(a2.Magnitude / 2, 0.01)) / math.sin(v2)
end

return React.memo(function(a1)
    -- Line: 49
    -- upvalues: useTokens (val), Foundation (val), React (val), Motion (val), u18 (val), View (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local u11 = React.useRef(nil)
    local v3, v4 = Motion.useMotion({size = UDim2.fromScale(1, 1)})
    local u24 = React.useRef(v4)
    u24.current = v4
    local v5, u29 = React.useState(nil)
    local v6, u34 = React.useState(0)
    local model = a1.model
    local u37 = a1.fieldOfView or 30
    local u39 = a1.cameraDistanceScale or 1
    local u42 = a1.isInteractive == true
    local u46 = React.useRef({
        yaw = 0.3490658503988659,
        pitch = -0.2617993877991494,
        zoom = 1,
        center = Vector3.new(0, 0, 0),
        baseDistance = 0,
    })
    local u51 = React.useCallback(
        function() -- Line: 75; upvalues: u46 (val)
            local current = u46.current
            local camera = current.camera

            if camera == nil then
                return
            end

            camera.CFrame = CFrame.lookAt(current.center + (CFrame.fromEulerAnglesYXZ(current.pitch, current.yaw, 0)) * Vector3.new(0, 0, current.baseDistance * current.zoom), current.center)
        end,
        {}
    )
    local v7 = {model or false, u37, u39, u42, u51, v6}

    React.useEffect(
        function()
            -- Line: 86
            -- upvalues: u11 (val), model (val), u29 (val), u34 (val), u37 (val), u46 (val), u39 (val), u51 (val)
            -- upvalues: u42 (val)
            local current = u11.current

            if current ~= nil and model ~= nil then
                local u6 = model:Clone()

                if u6 == nil then
                    u29(model)

                    local u18 = (model:GetPropertyChangedSignal("Archivable")):Connect(function()
                        -- Line: 95
                        -- upvalues: u34 (upval)
                        u34(function(a1) -- Line: 96
                            return a1 + 1
                        end)
                    end)

                    return function() -- Line: 100; upvalues: u18 (val)
                        u18:Disconnect()
                    end
                end

                u29(nil)

                local WorldModel = Instance.new("WorldModel")
                WorldModel.Parent = current
                u6.Parent = WorldModel
                local Camera = Instance.new("Camera")
                Camera.CameraType = Enum.CameraType.Scriptable
                Camera.FieldOfView = u37
                Camera.Parent = WorldModel
                current.CurrentCamera = Camera
                local current_2 = u46.current
                current_2.camera = Camera

                if current_2.sourceModel ~= model then
                    current_2.yaw = 0.3490658503988659
                    current_2.pitch = -0.2617993877991494
                    current_2.zoom = 1
                    current_2.sourceModel = model
                end

                local BoundingBox_2, BoundingBox = u6:GetBoundingBox()
                local v1 = -BoundingBox_2.Position

                u6:TranslateBy(v1)

                current_2.center = Vector3.new(0, 0, 0)
                local u60 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 129
                    -- upvalues: current_2 (val), u37 (upval), BoundingBox (ref), current (val), u39 (upval)
                    -- upvalues: u51 (upval)
                    local v1 = BoundingBox
                    local AbsoluteSize = current.AbsoluteSize
                    local v2 = if not (0 < AbsoluteSize.X) then
                        1
                    else
                        if not (0 < AbsoluteSize.Y) then
                            1
                        else
                            AbsoluteSize.X / AbsoluteSize.Y
                    local v3 = math.atan((math.tan((math.rad(u37)) / 2)) * (math.min(1, v2)))
                    current_2.baseDistance = (math.max(v1.Magnitude / 2, 0.01))
                        / math.sin(v3)
                        * u39

                    u51()
                end)
                local v2 = BoundingBox
                local AbsoluteSize = current.AbsoluteSize
                local v3 = if not (0 < AbsoluteSize.X) then
                    1
                else
                    if not (0 < AbsoluteSize.Y) then 1 else AbsoluteSize.X / AbsoluteSize.Y
                local v4 = (math.atan((math.tan((math.rad(u37)) / 2)) * (math.min(1, v3))))
                current_2.baseDistance = (math.max(v2.Magnitude / 2, 0.01)) / math.sin(v4)
                    * u39

                u51()

                local u105 = false
                local u106 = nil
                local u107 = {}

                local function refreshPreview()
                    -- Line: 140
                    -- upvalues: u106 (ref), u105 (ref), model (upval), u6 (ref), WorldModel (val), BoundingBox (ref)
                    -- upvalues: current_2 (val), u37 (upval), current (val), u39 (upval), u51 (upval)
                    u106 = nil

                    if u105 then
                        return
                    end

                    local v1 = model:Clone()

                    if v1 == nil then
                        return
                    end

                    local BoundingBox_2, BoundingBox_3 = v1:GetBoundingBox()
                    v1:TranslateBy(-BoundingBox_2.Position)
                    u6:Destroy()

                    v1.Parent = WorldModel
                    local AbsoluteSize = current.AbsoluteSize
                    local v2 = if not (0 < AbsoluteSize.X) then
                        1
                    else
                        if not (0 < AbsoluteSize.Y) then
                            1
                        else
                            AbsoluteSize.X / AbsoluteSize.Y
                    local v3 = math.atan((math.tan((math.rad(u37)) / 2)) * (math.min(1, v2)))
                    current_2.baseDistance = (math.max(BoundingBox_3.Magnitude / 2, 0.01))
                        / math.sin(v3)
                        * u39

                    u51()
                end

                local function scheduleRefresh() -- Line: 157; upvalues: u105 (ref), u106 (ref), refreshPreview (val)
                    if not u105 and u106 == nil then
                        u106 = task.defer(refreshPreview)
                    end
                end

                local function observe(a1)
                    -- Line: 163
                    -- upvalues: u107 (val), scheduleRefresh (val)
                    -- types: a1: userdata
                    if u107[a1] == nil then
                        u107[a1] = (a1.Changed:Connect(scheduleRefresh))
                    end
                end

                local u154 = nil
                local u161 = nil

                if u42 then
                    local v5 = model

                    if u107[v5] == nil then
                        u107[v5] = (v5.Changed:Connect(scheduleRefresh))
                    end

                    for i, j in model:GetDescendants() do
                        if u107[j] == nil then
                            u107[j] = (j.Changed:Connect(scheduleRefresh))
                        end
                    end

                    u154 = model.DescendantAdded:Connect(function(a1)
                        -- Line: 175
                        -- upvalues: u107 (val), scheduleRefresh (val), u105 (ref), u106 (ref), refreshPreview (val)
                        if u107[a1] == nil then
                            u107[a1] = (a1.Changed:Connect(scheduleRefresh))
                        end

                        if not u105 then
                            if u106 ~= nil then
                                return
                            end

                            u106 = task.defer(refreshPreview)
                        end
                    end)
                    u161 = model.DescendantRemoving:Connect(function(a1)
                        -- Line: 179
                        -- upvalues: u107 (val), u105 (ref), u106 (ref), refreshPreview (val)
                        local v1 = u107[a1]

                        if v1 ~= nil then
                            v1:Disconnect()

                            u107[a1] = nil
                        end

                        if not u105 then
                            if u106 ~= nil then
                                return
                            end

                            u106 = task.defer(refreshPreview)
                        end
                    end)
                end

                return function()
                    -- Line: 189
                    -- upvalues: u105 (ref), u106 (ref), u154 (ref), u161 (ref), u107 (val), u60 (val), current_2 (val)
                    -- upvalues: WorldModel (val)
                    u105 = true

                    if u106 ~= nil then
                        task.cancel(u106)
                    end

                    if u154 then
                        u154:Disconnect()
                    end

                    if u161 then
                        u161:Disconnect()
                    end

                    for i, j in u107 do
                        j:Disconnect()
                    end

                    u60:Disconnect()

                    current_2.camera = nil
                    current_2.dragInput = nil
                    current_2.lastDragPosition = nil

                    WorldModel:Destroy()
                end
            end

            return nil
        end,
        v7
    )

    v7 = {u42, reducedMotion}
    React.useEffect(
        function() -- Line: 211; upvalues: u11 (val), u42 (val), u24 (val), Motion (upval), reducedMotion (val)
            local current = u11.current

            if current ~= nil and u42 then
                local Parent = current.Parent
                local u4 = false

                local function resizeViewport()
                    -- Line: 218
                    -- upvalues: Parent (val), u24 (upval), Motion (upval), u4 (ref), reducedMotion (upval)
                    local AbsoluteSize = Parent.AbsoluteSize

                    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                        u24.current(
                            Motion.createState(
                                {
                                    size = UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y),
                                },
                                {
                                    default = Motion.transition({
                                        duration = if not u4 then 0 else if reducedMotion then 0 else 0.25,
                                        easingStyle = Enum.EasingStyle.Quad,
                                    }),
                                }
                            )
                        )

                        u4 = true
                    end
                end

                resizeViewport()

                local u15 = (Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(resizeViewport)

                return function() -- Line: 233; upvalues: u15 (val)
                    u15:Disconnect()
                end
            end

            return nil
        end,
        v7
    )

    v7 = {u42}
    local v8 = React.useCallback(
        function(a1, a2) -- Line: 238; upvalues: u46 (val), u42 (val); types: a2: userdata
            local current = u46.current

            if u42 and current.dragInput == nil then
                if a2.UserInputType == Enum.UserInputType.MouseButton1
                    or a2.UserInputType == Enum.UserInputType.Touch then
                    current.dragInput = a2
                    current.lastDragPosition = a2.Position
                end
            end
        end,
        v7
    )
    local v9 = {u42, u51}

    React.useEffect(
        function() -- Line: 252; upvalues: u42 (val), u46 (val), u51 (val), u18 (upval)
            if not u42 then
                return nil
            end

            local UserInputService = game:GetService("UserInputService")
            local u11 = UserInputService.InputChanged:Connect(function(a1)
                -- Line: 257
                -- upvalues: u46 (upval), u51 (upval)
                -- types: a1: userdata
                local current = u46.current
                local dragInput = current.dragInput

                if dragInput ~= nil and current.lastDragPosition ~= nil then
                    local v1 = false

                    if dragInput.UserInputType == Enum.UserInputType.MouseButton1 then
                        v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
                    end

                    if not v1 and a1 ~= dragInput then
                        return
                    end

                    local v2 = a1.Position - current.lastDragPosition
                    current.lastDragPosition = a1.Position
                    current.yaw = current.yaw - v2.X * 0.01
                    current.pitch = math.clamp(current.pitch - v2.Y * 0.01, -1.4835298641951802, 1.4835298641951802)

                    u51()
                end
            end)
            local u17 = UserInputService.InputEnded:Connect(function(a1)
                -- Line: 278
                -- upvalues: u46 (upval)
                -- types: a1: userdata
                if u46.current.dragInput == a1 then
                    u46.current.dragInput = nil
                    u46.current.lastDragPosition = nil
                end
            end)
            local u22 = UserInputService.WindowFocusReleased:Connect(function() -- Line: 274; upvalues: u46 (upval)
                u46.current.dragInput = nil
                u46.current.lastDragPosition = nil
            end)
            local u27 = UserInputService.InputBegan:Connect(function(a1, a2)
                -- Line: 284
                -- upvalues: u18 (upval), u46 (upval), u51 (upval)
                -- types: a1: userdata, a2: boolean
                local v1 = u18[a1.KeyCode]

                if not a2 and v1 ~= nil then
                    local current = u46.current
                    current.yaw = current.yaw - v1.X * 0.2617993877991494
                    current.pitch = math.clamp(current.pitch - v1.Y * 0.2617993877991494, -1.4835298641951802, 1.4835298641951802)

                    u51()
                end
            end)

            return function() -- Line: 294; upvalues: u27 (val), u11 (val), u17 (val), u22 (val), u46 (upval)
                u27:Disconnect()
                u11:Disconnect()
                u17:Disconnect()
                u22:Disconnect()

                u46.current.dragInput = nil
                u46.current.lastDragPosition = nil
            end
        end,
        v9
    )

    v9 = {u42, u51}
    local v10 = React.useCallback(
        function(a1, a2) -- Line: 303; upvalues: u46 (val), u42 (val), u51 (val); types: a2: userdata
            local current = u46.current

            if u42
                and current.dragInput == nil
                and a2.UserInputType == Enum.UserInputType.MouseWheel then
                current.zoom = math.clamp(current.zoom - a2.Position.Z * 0.12, 0.4, 2.5)
                u51()
            end
        end,
        v9
    )
    local createElement = React.createElement
    local v11 = {}
    local size = a1.size or UDim2.fromScale(1, 1)
    v11.Size = size
    v11.backgroundStyle = if a1.backgroundTransparency == nil then
        nil
    else
        {
            Color3 = v2.Color.Surface.Surface_200.Color3,
            Transparency = a1.backgroundTransparency,
        }
    v11.LayoutOrder = a1.LayoutOrder
    v11.testId = a1.testId
    local v12 = {}

    if model == nil or v5 ~= model then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.Text,
            {
                tag = "size-full padding-small text-body-small text-wrap text-align-x-center content-default",
                Text = a1.unavailableText,
                testId = if a1.testId == nil then nil else ("%*.Unavailable"):format(a1.testId),
            }
        )
    end

    v12.Unavailable = v1
    local createElement_3 = React.createElement
    local v13 = {}
    local v14 = true

    if model ~= nil then
        v14 = v5 ~= model
    end

    v13.Visible = v14
    local size_2 = if not u42 then UDim2.fromScale(1, 1) else v3.size
    v13.Size = size_2
    v13.BackgroundColor3 = v2.Color.Surface.Surface_200.Color3
    local backgroundTransparency = a1.backgroundTransparency
        or v2.Color.Surface.Surface_200.Transparency
    v13.BackgroundTransparency = backgroundTransparency
    v13.BorderSizePixel = 0
    v13.Active = u42
    v13.ref = u11
    local Tag = React.Tag
    v13[Tag] = if a1.testId == nil then nil else ("data-testid=%*.Viewport"):format(a1.testId)
    v13[React.Event.InputBegan] = v8
    v13[React.Event.InputChanged] = v10
    v12.Viewport = createElement_3("ViewportFrame", v13)

    return createElement(View, v11, v12)
end)
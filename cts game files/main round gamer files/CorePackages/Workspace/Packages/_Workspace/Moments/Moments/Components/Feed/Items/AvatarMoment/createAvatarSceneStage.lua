-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.createAvatarSceneStage
-- Decompile time: 26.73 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local observeGuiOnScreen = require(script.Parent.observeGuiOnScreen)
local u24 = CFrame.new(0, 2000, 0)

local function saveCamera(a1) -- Line: 113; types: a1: userdata
    return {
        instance = a1,
        cframe = a1.CFrame,
        focus = a1.Focus,
        fieldOfView = a1.FieldOfView,
        fieldOfViewMode = a1.FieldOfViewMode,
        cameraType = a1.CameraType,
    }
end

local function guiToViewportY(a1) -- Line: 127; upvalues: GuiService (val); types: a1: number
    return a1 + GuiService:GetGuiInset().Y
end

local function getStudsPerPixel(a1, a2) -- Line: 132; types: a1: userdata, a2: number
    return 2 * (a1.Focus.Position - a1.CFrame.Position).Magnitude
        * math.tan((math.rad(a1.FieldOfView)) / 2)
        / a2
end

local function getCoverage(a1) -- Line: 137; types: a1: table
    local Y = a1.pager.AbsolutePosition.Y
    local Y_2 = a1.pager.AbsoluteSize.Y

    if Y_2 <= 0 then
        return 0
    end

    local Y_3 = a1.page.AbsolutePosition.Y

    return (math.clamp(((math.min(Y_3 + a1.page.AbsoluteSize.Y, Y + Y_2)) - (math.max(Y_3, Y))) / Y_2, 0, 1))
end

return function()
    -- Line: 148
    -- upvalues: Workspace (val), u24 (val), GuiService (val), RunService (val), observeGuiOnScreen (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}
    local u3 = 0
    local u4 = nil
    local u5 = nil
    local u6 = nil
    local u7 = nil
    local u8 = nil
    local u9 = false
    local u10 = nil
    local u11 = {}

    local function acquireCamera() -- Line: 162; upvalues: Workspace (upval), u6 (ref), u5 (ref), u7 (ref), u8 (ref)
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera == nil then
            local Camera = Instance.new("Camera")
            Camera.Name = "AvatarMomentCamera"
            Camera.Parent = Workspace
            Workspace.CurrentCamera = Camera
            u6 = Camera
            CurrentCamera = Camera
        end

        local v1 = CurrentCamera
        u5 = v1
        u7 = {
            instance = v1,
            cframe = v1.CFrame,
            focus = v1.Focus,
            fieldOfView = v1.FieldOfView,
            fieldOfViewMode = v1.FieldOfViewMode,
            cameraType = v1.CameraType,
        }
        u8 = nil
    end

    local function releaseCamera() -- Line: 178; upvalues: u7 (ref), u5 (ref), Workspace (upval), u8 (ref), u6 (ref)
        local v1 = u7
        local v2 = u5
        u7 = nil
        u5 = nil

        if v1 ~= nil
            and v2 ~= nil
            and v1.instance.Parent ~= nil
            and Workspace.CurrentCamera == v1.instance then
            if u8 == nil or v2.CFrame == u8 then
                v2.CFrame = v1.cframe
                v2.Focus = v1.focus
                v2.FieldOfView = v1.fieldOfView
                v2.FieldOfViewMode = v1.fieldOfViewMode
                v2.CameraType = v1.cameraType
            end
        end

        u8 = nil
        local v3 = u6
        u6 = nil

        if v3 ~= nil then
            if Workspace.CurrentCamera == v3 then
                Workspace.CurrentCamera = nil
            end

            v3:Destroy()
        end
    end

    local function moveToViewportFrame(a1) -- Line: 210; types: a1: table
        if a1.worldModel.Parent == nil then
            return
        end

        local root = a1.scene.root
        root:PivotTo(CFrame.identity)

        root.Parent = a1.worldModel
    end

    local function moveToWorkspace(a1) -- Line: 222; upvalues: Workspace (upval), u24 (upval); types: a1: table
        local root = a1.scene.root
        root.Parent = Workspace

        root:PivotTo(u24)
    end

    local function setOwner(a1)
        -- Line: 228
        -- upvalues: u4 (ref), releaseCamera (val), Workspace (upval), u6 (ref), u5 (ref), u7 (ref), u8 (ref)
        -- upvalues: u24 (upval)
        -- types: a1: table?
        if a1 == u4 then
            return
        end

        local v1 = u4
        u4 = a1

        if a1 == nil then
            releaseCamera()
        end

        if v1 ~= nil and v1.worldModel.Parent ~= nil then
            local root = v1.scene.root
            root:PivotTo(CFrame.identity)

            root.Parent = v1.worldModel
        end

        if a1 ~= nil then
            if v1 == nil then
                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera == nil then
                    local Camera = Instance.new("Camera")
                    Camera.Name = "AvatarMomentCamera"
                    Camera.Parent = Workspace
                    Workspace.CurrentCamera = Camera
                    u6 = Camera
                    CurrentCamera = Camera
                end

                local v2 = CurrentCamera
                u5 = v2
                u7 = {
                    instance = v2,
                    cframe = v2.CFrame,
                    focus = v2.Focus,
                    fieldOfView = v2.FieldOfView,
                    fieldOfViewMode = v2.FieldOfViewMode,
                    cameraType = v2.CameraType,
                }
                u8 = nil
            end

            local root_2 = a1.scene.root
            root_2.Parent = Workspace

            root_2:PivotTo(u24)
        end
    end

    local function updateWorkspaceCamera(a1, a2)
        -- Line: 249
        -- upvalues: u5 (ref), Workspace (upval), u24 (upval), u8 (ref)
        -- types: a1: table, a2: number
        local v1 = u5

        if v1 ~= nil and Workspace.CurrentCamera == v1 then
            local camera = a1.scene.camera
            local v2 = 0

            if a2 > 0 then
                v2 = (a1.page.AbsolutePosition.Y - a1.pager.AbsolutePosition.Y)
                    * (2 * (camera.Focus.Position - camera.CFrame.Position).Magnitude
                        * math.tan((math.rad(camera.FieldOfView)) / 2)
                        / a2)
            end

            v1.CameraType = Enum.CameraType.Scriptable
            v1.FieldOfViewMode = Enum.FieldOfViewMode.Vertical
            v1.FieldOfView = camera.FieldOfView
            v1.CFrame = u24 * camera.CFrame * CFrame.new(0, v2, 0)
            v1.Focus = u24 * camera.Focus
            u8 = v1.CFrame
        end
    end

    local function updateViewportCamera(a1, a2)
        -- Line: 271
        -- upvalues: GuiService (upval)
        -- types: a1: table, a2: number
        local camera = a1.scene.camera
        local viewportCamera = a1.viewportCamera
        local Y = a1.viewportFrame.AbsoluteSize.Y
        viewportCamera.FieldOfViewMode = Enum.FieldOfViewMode.Vertical

        if not (a2 <= 0) and not (Y <= 0) then
            viewportCamera.FieldOfView = math.deg((math.atan((math.tan((math.rad(camera.FieldOfView)) / 2)) * Y / a2)) * 2)
            local v1 = a1.viewportFrame.AbsolutePosition.Y
                - a1.page.AbsolutePosition.Y
            viewportCamera.CFrame = camera.CFrame
                * CFrame.new(0, -(a1.pager.AbsolutePosition.Y + GuiService:GetGuiInset().Y + v1 + Y / 2 - a2 / 2) * (2 * (camera.Focus.Position - camera.CFrame.Position).Magnitude * math.tan((math.rad(camera.FieldOfView)) / 2) / a2), 0)

            return
        end

        viewportCamera.FieldOfView = camera.FieldOfView
        viewportCamera.CFrame = camera.CFrame
    end

    local function setViewportFrameVisible(a1, a2) -- Line: 291; types: a1: table, a2: boolean
        if a1.viewportFrameVisible ~= a2 then
            a1.viewportFrameVisible = a2
            a1.viewportFrame.Visible = a2
        end
    end

    local function isCameraTakenOver() -- Line: 298; upvalues: u5 (ref), u8 (ref), Workspace (upval)
        local v1 = u5
        local v2 = false

        if v1 ~= nil then
            v2 = false

            if u8 ~= nil then
                v2 = true

                if Workspace.CurrentCamera == v1 then
                    v2 = v1.CFrame ~= u8
                end
            end
        end

        return v2
    end

    local function step()
        -- Line: 306
        -- upvalues: u5 (ref), u8 (ref), Workspace (upval), u9 (ref), u7 (ref), u1 (val), u2 (val), u0 (val), u4 (ref)
        -- upvalues: releaseCamera (val), u6 (ref), u24 (upval), updateViewportCamera (val), updateWorkspaceCamera (val)
        local Y_2, Y_3, Y_4, v1, v2, v3, v4
        local v5 = u5
        local v6 = false

        if v5 ~= nil then
            v6 = false

            if u8 ~= nil then
                v6 = true

                if Workspace.CurrentCamera == v5 then
                    v6 = v5.CFrame ~= u8
                end
            end
        end

        if v6 then
            u9 = true
            u7 = nil
        end

        local pager = nil
        v5 = -1
        local v7 = nil
        local v8 = nil

        for i, j in u1, v7, v8 do
            v3 = if not j.isOnScreen then nil else u2[j.pager]

            if v3 ~= nil and v5 < v3 then
                pager = j.pager
                v5 = v3
            end
        end

        local v9 = nil
        local coverage_2 = 0
        local coverage = 0
        local v10 = nil
        v3 = nil

        for k, n in u0, v10, v3 do
            if not n.presence.isOnScreen or n.pager ~= pager then
                v1 = 0
            else
                Y_2 = n.pager.AbsolutePosition.Y
                Y_3 = n.pager.AbsoluteSize.Y

                if not (Y_3 <= 0) then
                    Y_4 = n.page.AbsolutePosition.Y
                    v1 = math.clamp(((math.min(Y_4 + n.page.AbsoluteSize.Y, Y_2 + Y_3)) - (math.max(Y_4, Y_2))) / Y_3, 0, 1)
                else
                    v1 = 0
                end
            end

            n.coverage = v1

            if n == u4 then
                coverage = n.coverage
            end

            if coverage_2 < n.coverage then
                v9 = n
                coverage_2 = n.coverage
            end
        end

        local v11 = u4

        if v11 == nil or coverage <= 0 or coverage + 0.1 < coverage_2 then
            v11 = v9
        end

        if u9 then
            v11 = nil
        end

        if v11 ~= u4 then
            v3 = u4
            u4 = v11

            if v11 == nil then
                releaseCamera()
            end

            if v3 ~= nil and v3.worldModel.Parent ~= nil then
                local root = v3.scene.root
                root:PivotTo(CFrame.identity)

                root.Parent = v3.worldModel
            end

            if v11 ~= nil then
                if v3 == nil then
                    local CurrentCamera = Workspace.CurrentCamera

                    if CurrentCamera == nil then
                        local Camera = Instance.new("Camera")
                        Camera.Name = "AvatarMomentCamera"
                        Camera.Parent = Workspace
                        Workspace.CurrentCamera = Camera
                        u6 = Camera
                        CurrentCamera = Camera
                    end

                    v4 = CurrentCamera
                    u5 = v4
                    u7 = {
                        instance = v4,
                        cframe = v4.CFrame,
                        focus = v4.Focus,
                        fieldOfView = v4.FieldOfView,
                        fieldOfViewMode = v4.FieldOfViewMode,
                        cameraType = v4.CameraType,
                    }
                    u8 = nil
                end

                local root_2 = v11.scene.root
                root_2.Parent = Workspace

                root_2:PivotTo(u24)
            end
        end

        if coverage_2 <= 0 then
            u9 = false
        end

        local CurrentCamera_2 = Workspace.CurrentCamera
        local Y = if CurrentCamera_2 == nil then 0 else CurrentCamera_2.ViewportSize.Y
        v4 = nil
        v1 = nil

        for m, i5 in u0, v4, v1 do
            v2 = 0 < i5.coverage

            if i5.viewportFrameVisible ~= v2 then
                i5.viewportFrameVisible = v2
                i5.viewportFrame.Visible = v2
            end

            if i5 ~= u4 and 0 < i5.coverage then
                updateViewportCamera(i5, Y)
            end
        end

        if u4 ~= nil then
            updateWorkspaceCamera(u4, Y)
        end

        return coverage_2 > 0
    end

    local function stopRendering() -- Line: 366; upvalues: u10 (ref)
        if u10 ~= nil then
            u10:Disconnect()

            u10 = nil
        end
    end

    local function stopWatchingForMovement() -- Line: 373; upvalues: u11 (val)
        for i, j in u11 do
            j:Disconnect()
        end

        table.clear(u11)
    end

    local refresh = nil

    local function watchForMovement() -- Line: 385; upvalues: u10 (ref), u11 (val), u0 (val), refresh (ref)
        if u10 ~= nil then
            u10:Disconnect()

            u10 = nil
        end

        for i, j in u11 do
            j:Disconnect()
        end

        table.clear(u11)

        for k, n in u0 do
            if n.presence.isOnScreen then
                table.insert(u11, ((n.page:GetPropertyChangedSignal("AbsolutePosition")):Connect(refresh)))
                table.insert(u11, ((n.page:GetPropertyChangedSignal("AbsoluteSize")):Connect(refresh)))
                table.insert(u11, ((n.pager:GetPropertyChangedSignal("AbsoluteSize")):Connect(refresh)))
            end
        end
    end

    local function onRenderStepped() -- Line: 400; upvalues: step (val), watchForMovement (val)
        if not step() then
            watchForMovement()
        end
    end

    function refresh()
        -- Line: 406
        -- upvalues: u0 (val), step (val), u11 (val), u10 (ref), RunService (upval), onRenderStepped (val)
        -- upvalues: watchForMovement (val), u9 (ref), u4 (ref), releaseCamera (val)
        local v1 = false

        for i, j in u0 do
            if j.presence.isOnScreen then
                v1 = true
                break
            end
        end

        if v1 then
            if not step() then
                watchForMovement()
                return
            end

            for i6, i7 in u11 do
                i7:Disconnect()
            end

            table.clear(u11)

            if u10 ~= nil then
                return
            end

            u10 = RunService.RenderStepped:Connect(onRenderStepped)

            return
        end

        if u10 ~= nil then
            u10:Disconnect()

            u10 = nil
        end

        local v2 = u11

        for k, n in v2 do
            n:Disconnect()
        end

        table.clear(u11)

        u9 = false

        if u4 ~= nil then
            v2 = u4
            u4 = nil

            releaseCamera()

            if v2 ~= nil and v2.worldModel.Parent ~= nil then
                local root = v2.scene.root
                root:PivotTo(CFrame.identity)

                root.Parent = v2.worldModel
            end
        end

        for m, i5 in u0 do
            if i5.viewportFrameVisible ~= false then
                i5.viewportFrameVisible = false
                i5.viewportFrame.Visible = false
            end
        end
    end

    local function updatePagerOrder(a1) -- Line: 436; upvalues: u1 (val), u2 (val), u3 (ref); types: a1: userdata
        local v1 = 0

        for i, j in u1 do
            if j.pager == a1 and j.isOnScreen then
                v1 = v1 + 1
            end
        end

        if v1 == 0 then
            u2[a1] = nil
            return
        end

        if u2[a1] == nil then
            u3 = u3 + 1
            u2[a1] = u3
        end
    end

    local function retainPage(a1)
        -- Line: 451
        -- upvalues: u1 (val), observeGuiOnScreen (upval), updatePagerOrder (val), refresh (ref)
        -- types: a1: userdata
        local v1 = u1[a1]

        if v1 ~= nil then
            v1.refCount = v1.refCount + 1
            return v1
        end

        local v2 = a1:FindFirstAncestorWhichIsA("ScrollingFrame")
        local u9 = {isOnScreen = false, refCount = 1, page = a1}
        u9.pager = if v2 == nil then a1 else v2

        function u9.disconnectOnScreen() -- Line: 463
        end

        u1[a1] = u9
        u9.disconnectOnScreen = observeGuiOnScreen(
            a1,
            function(a1)
                -- Line: 466
                -- upvalues: u9 (val), updatePagerOrder (upval), refresh (upval)
                -- types: a1: boolean
                u9.isOnScreen = a1
                updatePagerOrder(u9.pager)
                refresh()
            end
        )

        return u9
    end

    local function releasePage(a1)
        -- Line: 474
        -- upvalues: u1 (val), updatePagerOrder (val), refresh (ref)
        -- types: a1: table
        a1.refCount = a1.refCount - 1

        if 0 < a1.refCount then
            return
        end

        a1.disconnectOnScreen()

        u1[a1.page] = nil
        updatePagerOrder(a1.pager)
        refresh()
    end

    return {
        trackPage = function(a1)
            -- Line: 485
            -- upvalues: retainPage (val), u1 (val), updatePagerOrder (val), refresh (ref)
            -- types: a1: userdata
            local u3 = retainPage(a1)
            local u4 = true

            return function()
                -- Line: 488
                -- upvalues: u4 (ref), u3 (val), u1 (upval), updatePagerOrder (upval), refresh (upval)
                if u4 then
                    u4 = false
                    u3.refCount = u3.refCount - 1

                    if 0 < u3.refCount then
                        return
                    end

                    u3.disconnectOnScreen()

                    u1[u3.page] = nil
                    updatePagerOrder(u3.pager)
                    refresh()
                end
            end
        end,
        register = function(a1)
            -- Line: 496
            -- upvalues: retainPage (val), u0 (val), refresh (ref), u4 (ref), releaseCamera (val), u1 (val)
            -- upvalues: updatePagerOrder (val)
            -- types: a1: table
            local Camera = Instance.new("Camera")
            Camera.Name = "AvatarMomentViewportCamera"
            Camera.Parent = a1.viewportFrame
            a1.viewportFrame.CurrentCamera = Camera
            Camera.CFrame = a1.scene.camera.CFrame
            Camera.FieldOfView = a1.scene.camera.FieldOfView
            a1.scene.root.Parent = a1.worldModel
            local u18 = retainPage(a1.page)
            local u19 = {
                coverage = 0,
                scene = a1.scene,
                page = a1.page,
                viewportFrame = a1.viewportFrame,
                worldModel = a1.worldModel,
                pager = u18.pager,
                presence = u18,
                viewportCamera = Camera,
            }

            table.insert(u0, u19)
            refresh()

            local u31 = true

            return function()
                -- Line: 521
                -- upvalues: u31 (ref), u4 (upval), u19 (val), releaseCamera (upval), u0 (upval), Camera (val)
                -- upvalues: u18 (val), u1 (upval), updatePagerOrder (upval), refresh (upval)
                if not u31 then
                    return
                end

                u31 = false

                if u4 == u19 then
                    u4 = nil
                    releaseCamera()
                end

                local v1 = table.find(u0, u19)

                if v1 ~= nil then
                    table.remove(u0, v1)
                end

                if u19.viewportFrame.CurrentCamera == Camera then
                    u19.viewportFrame.CurrentCamera = nil
                end

                Camera:Destroy()

                u18.refCount = u18.refCount - 1

                if not (0 < u18.refCount) then
                    u18.disconnectOnScreen()

                    u1[u18.page] = nil
                    updatePagerOrder(u18.pager)
                    refresh()
                end

                refresh()
            end
        end,
        getOwnerScene = function() -- Line: 545; upvalues: u4 (ref)
            if u4 ~= nil then
                return u4.scene
            end

            return nil
        end,
    }
end
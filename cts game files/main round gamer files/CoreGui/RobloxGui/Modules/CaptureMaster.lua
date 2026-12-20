-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CaptureMaster
-- Decompile time: 3.48 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CaptureNotification = require(RobloxGui.Modules.CaptureNotification)
local shouldSaveScreenshotToAlbum = require(RobloxGui.Modules.shouldSaveScreenshotToAlbum)
local u26 = {}
u26.__index = u26

function u26.new()
    -- Line: 21
    -- upvalues: u26 (val), shouldSaveScreenshotToAlbum (val), Roact (val), CaptureNotification (val)
    local v1 = {}
    setmetatable(v1, u26)

    v1.init = false
    v1.captureEvent = Instance.new("BindableEvent")
    v1.permissionEvent = Instance.new("BindableEvent")

    if shouldSaveScreenshotToAlbum() then
        v1.captureNotification = Roact.createElement(
            CaptureNotification,
            {permissionEvent = v1.permissionEvent}
        )
    end

    return v1
end

function u26:Start() -- Line: 36; upvalues: shouldSaveScreenshotToAlbum (val), Roact (val), CoreGui (val)
    if self.init then
        return
    end

    self.init = true

    if shouldSaveScreenshotToAlbum() then
        self.captureNotificationInstance = Roact.mount(self.captureNotification, CoreGui, "RobloxCaptureNotificationGui")
    end
end

local u30 = u26.new()

function u26:DismissNotification()
    -- Line: 50
    -- upvalues: u30 (val), shouldSaveScreenshotToAlbum (val), Roact (val), CaptureNotification (val)
    if not self.init then
        u30:Start()
        return
    end

    if shouldSaveScreenshotToAlbum() then
        Roact.update(
            self.captureNotificationInstance,
            Roact.createElement(
                CaptureNotification,
                {
                    permissionEvent = self.permissionEvent,
                    forceDismissToast = {
                        onDismissed = function() -- Line: 59; upvalues: Roact (upval), self (val), CaptureNotification (upval)
                            Roact.update(
                                self.captureNotificationInstance,
                                Roact.createElement(
                                    CaptureNotification,
                                    {permissionEvent = self.permissionEvent}
                                )
                            )
                        end,
                    },
                }
            )
        )
    end
end

function u26.ShowPermissionToast(a1) -- Line: 74; upvalues: u30 (val)
    if not a1.init then
        u30:Start()
    end

    a1.permissionEvent:Fire()
end

function u26.Capture(a1) -- Line: 81
    a1:DismissNotification()
    a1.captureEvent:Fire()
end

return u30
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.ViewportUtil
-- Decompile time: 3.52 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local ObservableValue = require(ChromeShared.Service.ChromeUtils).ObservableValue
local u25 = ObservableValue.new(Vector2.new(0, 0))
local u28 = ObservableValue.new(false)
local u29 = nil

function createViewportInfo(a1) -- Line: 25; upvalues: UserInputService (val); types: a1: userdata
    local v1 = a1.X < a1.Y
    local Platform = UserInputService:GetPlatform()
    local v2 = true

    if Platform ~= Enum.Platform.IOS then
        v2 = Platform == Enum.Platform.Android
    end

    return {
        size = a1,
        portraitOrientation = v1,
        tinyPortrait = v2 and v1 and a1.X < 360,
        isMobileDevice = v2,
    }
end

local u35 = ObservableValue.new(createViewportInfo(Vector2.zero))

function updateViewportSize(a1) -- Line: 39; upvalues: u25 (val), u35 (val); types: a1: userdata
    local v1 = Vector2.new(a1.X, a1.Y)
    u25:set(v1)
    u35:set((createViewportInfo(v1)))
end

function setCurrentCamera(a1)
    -- Line: 45
    -- upvalues: u29 (ref), UserInputService (val), u28 (val)
    -- types: a1: userdata?
    if u29 then
        pcall(function() -- Line: 47; upvalues: u29 (upval)
            u29:Disconnect()
        end)

        u29 = nil
    end

    if a1 then
        local Platform = UserInputService:GetPlatform()
        local v1 = true

        if Platform ~= Enum.Platform.IOS then
            v1 = Platform == Enum.Platform.Android
        end

        u28:set(v1)

        u29 = (a1:GetPropertyChangedSignal("ViewportSize")):Connect(function() -- Line: 56; upvalues: a1 (val)
            updateViewportSize(a1.ViewportSize)
        end)
        updateViewportSize(a1.ViewportSize)
    end
end

;(Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function() -- Line: 63; upvalues: Workspace (val)
    setCurrentCamera(Workspace.CurrentCamera)
end)

setCurrentCamera(Workspace.CurrentCamera)

return {
    screenSize = u25,
    mobileDevice = u28,
    viewport = u35,
    isSmallTouchScreen = function() -- Line: 72; upvalues: u25 (val), UserInputService (val)
        local v1 = u25:get()
        local TouchEnabled = UserInputService.TouchEnabled

        if TouchEnabled then
            TouchEnabled = true

            if not (v1.Y < 500) then
                TouchEnabled = v1.X < 700
            end
        end

        return TouchEnabled
    end,
}
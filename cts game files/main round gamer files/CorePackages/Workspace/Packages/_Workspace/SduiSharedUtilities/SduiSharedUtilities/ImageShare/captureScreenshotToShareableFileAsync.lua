-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.ImageShare.captureScreenshotToShareableFileAsync
-- Decompile time: 8.74 ms

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local screenshotInFlight = require(script.Parent.screenshotInFlight)

local function hideAppUi(a1) -- Line: 18; upvalues: CoreGui (val), UserInputService (val); types: a1: userdata?
    local u1 = {}

    local function hide(a1) -- Line: 20; upvalues: u1 (val); types: a1: userdata
        if a1.Enabled then
            a1.Enabled = false
            table.insert(u1, a1)
        end
    end

    local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

    if LuaAppScreenGui ~= nil and LuaAppScreenGui:IsA("ScreenGui") and LuaAppScreenGui.Enabled then
        LuaAppScreenGui.Enabled = false
        table.insert(u1, LuaAppScreenGui)
    end

    if a1 ~= nil then
        for i, j in CoreGui:GetChildren() do
            if j:IsA("ScreenGui")
                and j ~= a1
                and a1.DisplayOrder <= j.DisplayOrder
                and j.Enabled then
                j.Enabled = false
                table.insert(u1, j)
            end
        end
    end

    local MouseIconEnabled = UserInputService.MouseIconEnabled
    UserInputService.MouseIconEnabled = false

    return function() -- Line: 42; upvalues: u1 (val), UserInputService (upval), MouseIconEnabled (val)
        for i, j in u1 do
            if j.Parent ~= nil then
                j.Enabled = true
            end
        end

        UserInputService.MouseIconEnabled = MouseIconEnabled
    end
end

local function resumeOnce(a1) -- Line: 56; types: a1: function
    local u2 = coroutine.running()
    local u3 = false
    local u4 = false
    local u5 = nil

    local function settle(...) -- Line: 62; upvalues: u3 (ref), u4 (ref), u2 (val), u5 (ref)
        if u3 then
            return
        end

        u3 = true

        if u4 then
            task.defer(u2, ...)
            return
        end

        u5 = table.pack(...)
    end

    local u10 = task.delay(
        10,
        function() -- Line: 73; upvalues: a1 (val), settle (val)
            a1()
            settle(nil, "Timed out waiting for the screenshot")
        end
    )

    return settle,
        function() -- Line: 77; upvalues: u10 (val)
            pcall(task.cancel, u10)
        end,
        function() -- Line: 80; upvalues: u5 (ref), u4 (ref)
            local v1 = u5

            if v1 ~= nil then
                return table.unpack(v1, 1, v1.n)
            end

            u4 = true

            return coroutine.yield()
        end
end

local function takeCoreGuiScreenshotAsync(a1, a2, a3)
    -- Line: 92
    -- upvalues: screenshotInFlight (val), hideAppUi (val), RunService (val), resumeOnce (val), CoreGui (val)
    -- types: a1: userdata, a2: userdata?, a3: function?
    local u3 = nil
    local u4 = nil
    local u5 = nil
    local u6 = nil
    local u7 = false
    local u8 = false

    local function finishNativeCapture()
        -- Line: 106
        -- upvalues: u7 (ref), screenshotInFlight (upval), u3 (ref), u4 (ref)
        if not u7 then
            return
        end

        u7 = false
        screenshotInFlight.setInFlight(false)

        if u3 ~= nil then
            u3()
        end

        if u4 ~= nil then
            u4:Disconnect()
        end
    end

    local function throwIfCancelled() -- Line: 123; upvalues: a3 (val)
        if a3 ~= nil and a3() then
            error("The screenshot was cancelled")
        end
    end

    local success, err = pcall(function()
        -- Line: 129
        -- upvalues: screenshotInFlight (upval), a3 (val), u6 (ref), hideAppUi (upval), a2 (val), RunService (upval)
        -- upvalues: resumeOnce (upval), finishNativeCapture (val), u3 (ref), u4 (ref), a1 (val), u7 (ref)
        -- upvalues: CoreGui (upval), u5 (ref), u8 (ref)
        if screenshotInFlight.isInFlight() then
            error("A screenshot is already being saved")
        end

        if a3 ~= nil and a3() then
            error("The screenshot was cancelled")
        end

        u6 = hideAppUi(a2)
        RunService.RenderStepped:Wait()

        if a3 ~= nil and a3() then
            error("The screenshot was cancelled")
        end

        local u28, v1, v2 = resumeOnce(finishNativeCapture)
        u3 = v1
        u4 = a1:Connect(function(a1)
            -- Line: 141
            -- upvalues: u7 (upval), screenshotInFlight (upval), u3 (upval), u4 (upval), u28 (val)
            -- types: a1: string
            if u7 then
                u7 = false
                screenshotInFlight.setInFlight(false)

                if u3 ~= nil then
                    u3()
                end

                if u4 ~= nil then
                    u4:Disconnect()
                end
            end

            u28(a1, nil)
        end)
        u7 = true

        screenshotInFlight.setInFlight(true)
        CoreGui:TakeScreenshot()

        if a3 ~= nil then
            u5 = RunService.Heartbeat:Connect(function() -- Line: 153; upvalues: a3 (upval), u8 (upval), u28 (val)
                if a3() then
                    u8 = true
                    u28(nil, "The screenshot was cancelled")
                end
            end)
        end

        local v3, v4 = v2()

        if type(v3) ~= "string" or v3 == "" then
            error((tostring(v4 or "Screenshot failed")))
        end

        return v3
    end)

    if not u8 and u7 then
        u7 = false
        screenshotInFlight.setInFlight(false)

        if u3 ~= nil then
            u3()
        end

        if u4 ~= nil then
            u4:Disconnect()
        end
    end

    if u5 ~= nil then
        u5:Disconnect()
    end

    if u6 ~= nil then
        u6()
    end

    if not success then
        error(err)
    end

    return err
end

return function(a1) -- Line: 193; upvalues: takeCoreGuiScreenshotAsync (val); types: a1: table?
    return (takeCoreGuiScreenshotAsync(if a1 == nil then game.ScreenshotReady else if a1.screenshotReady == nil then game.ScreenshotReady else a1.screenshotReady, if a1 == nil then nil else a1.keepVisible, if a1 == nil then nil else a1.isCancelled))
end
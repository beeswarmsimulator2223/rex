-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Hooks.useHideForScreenshot
-- Decompile time: 4.17 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)
local u24 = game:DefineFastInt("AbuseReportMenuScreenshotReduceMotionWaitFrames", 20)
local u30 = game:DefineFastInt("AbuseReportMenuScreenshotWaitFrames", 10)
local FFlagIEMTabFocusNav = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagIEMTabFocusNav
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function v1() -- Line: 14; upvalues: UserGameSettings (val), u24 (val), u30 (val)
    if UserGameSettings.ReducedMotion then
        return u24
    end

    return u30
end

local function v2() -- Line: 21; upvalues: UserGameSettings (val), u24 (val), u30 (val)
    if UserGameSettings.ReducedMotion then
        return u24 / 60
    end

    return u30 / 60
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 28
    -- upvalues: React (val), FFlagIEMTabFocusNav (val), GuiService (val), RunService (val), UserGameSettings (val)
    -- upvalues: u24 (val), u30 (val)
    local u9, u10 = React.useState(false)
    local u16 = if not FFlagIEMTabFocusNav then nil else React.useRef(nil)
    local v1 = {a2}

    React.useEffect(
        function()
            -- Line: 38
            -- upvalues: a2 (val), u9 (val), FFlagIEMTabFocusNav (upval), u16 (val), GuiService (upval), u10 (val)
            -- upvalues: a1 (val), a3 (val), RunService (upval), a5 (val), UserGameSettings (upval), u24 (upval)
            -- upvalues: u30 (upval), a4 (val), a6 (val)
            if not a2 then
                if not u9 then
                    a6()
                end

                return
            end

            if u9 then
                if FFlagIEMTabFocusNav and u16.current and u16.current:IsDescendantOf(game) then
                    GuiService.SelectedCoreObject = u16.current
                    u16.current = nil
                end

                u10(false)

                return
            end

            if not a1 then
                return
            end

            if FFlagIEMTabFocusNav then
                u16.current = GuiService.SelectedCoreObject
            end

            u10(true)
            a3()

            local u29 = nil
            local u30_2 = 0
            local u31 = 0
            local u32 = nil
            local u34 = os.clock()
            u29 = (RunService.Heartbeat:Connect(function() -- Line: 60; upvalues: u30_2 (ref), a5 (upval), u29 (ref)
                if u30_2 ~= 1 then
                    u30_2 = u30_2 + 1
                    return
                end

                a5()
                u29:Disconnect()
            end))
            u32 = (RunService.Heartbeat:Connect(function()
                -- Line: 71
                -- upvalues: u34 (val), UserGameSettings (upval), u24 (upval), u30 (upval), u31 (ref), u32 (ref)
                -- upvalues: a4 (upval)
                local v1 = os.clock() - u34
                local v2 = if not UserGameSettings.ReducedMotion then u30 / 60 else u24 / 60

                if v2 <= v1 then
                    v1 = u31

                    if (if not UserGameSettings.ReducedMotion then u30 else u24) <= v1 then
                        u32:Disconnect()
                        a4()

                        return
                    end
                end

                u31 = u31 + 1
            end))
        end,
        v1
    )
end
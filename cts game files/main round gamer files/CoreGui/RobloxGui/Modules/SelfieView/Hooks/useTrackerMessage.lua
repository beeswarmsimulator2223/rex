-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Hooks.useTrackerMessage
-- Decompile time: 4.17 ms

local CorePackages = game:GetService("CorePackages")
local Packages = CorePackages.Packages
local React = require(Packages.React)
local LuauPolyfill = require(Packages.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local useTrackerMode = require(script.Parent.useTrackerMode)
local FaceChatUtils = require(script.Parent.Parent.Utils.FaceChatUtils)
local getTrackerMessageText = require(script.Parent.Parent.Utils.getTrackerMessageText)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local FFlagSelfieViewUseExtractedModules = require(script.Parent.Parent.Parent.Flags.FFlagSelfieViewUseExtractedModules)
local TrackerMode = Enum.TrackerMode

return function()
    -- Line: 30
    -- upvalues: React (val), FaceChatUtils (val), useTrackerMode (val), useLocalization (val)
    -- upvalues: FFlagSelfieViewUseExtractedModules (val), getTrackerMessageText (val), TrackerMode (val)
    -- upvalues: clearTimeout (val), setTimeout (val)
    local u5 = React.useRef(FaceChatUtils.getTrackerMode())
    local u7 = useTrackerMode()
    local u10 = useLocalization({
        controlMessageSound = "CoreScripts.TopBar.ControlMessageSound",
        controlMessageMotion = "CoreScripts.TopBar.ControlMessageMotion",
        controlMessageOn = "CoreScripts.TopBar.ControlMessageOn",
        controlMessageOff = "CoreScripts.TopBar.ControlMessageOff",
    })
    local u16, u17 = React.useState({visible = false, text = u10.controlMessageMotion, status = u10.controlMessageOff})
    local u21 = React.useRef(nil)

    local function u22()
        -- Line: 45
        -- upvalues: FFlagSelfieViewUseExtractedModules (upval), getTrackerMessageText (upval), u7 (val), u5 (val)
        -- upvalues: u10 (val), TrackerMode (upval)
        local controlMessageOn, controlMessageSound

        if FFlagSelfieViewUseExtractedModules then
            local v1 = getTrackerMessageText(u7, u5.current, u10)
            u5.current = u7

            return {visible = true, text = v1.text, status = v1.status}
        end

        local controlMessageMotion = u10.controlMessageMotion
        local controlMessageOff = u10.controlMessageOff

        if u7 == TrackerMode.None then
            controlMessageOn = u10.controlMessageOff
            controlMessageSound = if u5.current ~= TrackerMode.Audio then
                u10.controlMessageMotion
            else
                u10.controlMessageSound
        else
            controlMessageOn = u10.controlMessageOn
            controlMessageSound = if u7 == TrackerMode.AudioVideo then
                u10.controlMessageMotion
            else
                if u7 ~= TrackerMode.Video then
                    u10.controlMessageSound
                else
                    u10.controlMessageMotion
        end

        u5.current = u7

        return {visible = true, text = controlMessageSound, status = controlMessageOn}
    end

    local v1 = {u7}

    React.useEffect(
        function()
            -- Line: 88
            -- upvalues: u21 (val), clearTimeout (upval), u17 (val), u22 (val), setTimeout (upval), u16 (val)
            if u21.current then
                clearTimeout(u21.current)
            end

            u17((u22()))

            u21.current = setTimeout(
                function() -- Line: 94; upvalues: u17 (upval), u16 (upval)
                    u17({visible = false, text = u16.text, status = u16.status})
                end,
                2000
            )
        end,
        v1
    )

    return u16
end
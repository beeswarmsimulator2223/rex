-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Stores.GetUILessStore.createUILessStore
-- Decompile time: 2.26 ms

local UserInputService = game:GetService("UserInputService")
local CoreGuiCommon = script:FindFirstAncestor("CoreGuiCommon")
local Parent = CoreGuiCommon.Parent
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createEffect = Signals.createEffect
local LogTopBarToggled = (require(CoreGuiCommon.Telemetry)).LogTopBarToggled
local u29 = game:DefineFastFlag("EnableDesktopUILessMode", false)
local u35 = game:DefineFastString("AddUILessModeIxpLayer", "")

return function()
    -- Line: 25
    -- upvalues: createSignal (val), u29 (val), UserInputService (val), createEffect (val), LogTopBarToggled (val)
    -- upvalues: IXPServiceWrapper (val), u35 (val)
    local u9 = createSignal(u29 and UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse)
    local u16, v1 = createSignal(not u9(false))
    local u20 = createEffect(function(a1) -- Line: 31; upvalues: u9 (val), LogTopBarToggled (upval), u16 (val)
        if u9(false) then
            LogTopBarToggled(u16(a1))
        end
    end)

    if u9(false) then
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u35)
    end

    return {
        getUILessModeEnabled = u9,
        getUIVisible = u16,
        setUIVisible = v1,
        cleanup = function() -- Line: 37; upvalues: u20 (val)
            u20()
        end,
    }
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetTransparencyStore.createTransparencyStore
-- Decompile time: 8.23 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local FFlagExpChatDictationFadeOverride = require(ExpChat.Flags.FFlagExpChatDictationFadeOverride)

local function u14() -- Line: 28
end

return function()
    -- Line: 30
    -- upvalues: createSignal (val), Signals (val), FFlagExpChatDictationFadeOverride (val), u14 (val)
    local v1
    local v2, u3 = createSignal(0)
    local v3, u7 = createSignal(0)
    local u10, u11 = createSignal(false)
    local u14_2, u15 = createSignal(false)
    local u18, u19 = createSignal(false)
    local u22, u23 = createSignal(false)
    local v4 = Signals.createComputed(function(a1)
        -- Line: 38
        -- upvalues: u10 (val), u14_2 (val), u18 (val), FFlagExpChatDictationFadeOverride (upval), u22 (val)
        return u10(a1)
            or u14_2(a1) or u18(a1) or FFlagExpChatDictationFadeOverride and u22(a1)
    end)

    local function withResetAllTransparency(a1) -- Line: 50; upvalues: u3 (val), u7 (val)
        return function() -- Line: 51; upvalues: a1 (val), u3 (upval), u7 (upval)
            a1()
            u3(os.clock())
            u7(os.clock())
        end
    end

    local v5 = {
        getLastActivity = v2,
        getLastMessageActivity = v3,
        getIsTextBoxFocused = u10,
        getIsFocused = v4,
        resetAllTransparency = function() -- Line: 45; upvalues: u3 (val), u7 (val)
            u3(os.clock())
            u7(os.clock())
        end,
        resetTextTransparency = function() -- Line: 66; upvalues: u7 (val)
            u7(os.clock())
        end,
    }

    local function u32() -- Line: 69; upvalues: u11 (val)
        u11(true)
    end

    function v5.setTextboxFocus() -- Line: 51; upvalues: u32 (val), u3 (val), u7 (val)
        u32()
        u3(os.clock())
        u7(os.clock())
    end

    local function u34() -- Line: 72; upvalues: u11 (val)
        u11(false)
    end

    function v5.clearTextboxFocus() -- Line: 51; upvalues: u34 (val), u3 (val), u7 (val)
        u34()
        u3(os.clock())
        u7(os.clock())
    end

    local function u36() -- Line: 75; upvalues: u15 (val)
        u15(true)
    end

    function v5.setWindowFocusInput() -- Line: 51; upvalues: u36 (val), u3 (val), u7 (val)
        u36()
        u3(os.clock())
        u7(os.clock())
    end

    local function u38() -- Line: 78; upvalues: u15 (val)
        u15(false)
    end

    function v5.clearWindowFocusInput() -- Line: 51; upvalues: u38 (val), u3 (val), u7 (val)
        u38()
        u3(os.clock())
        u7(os.clock())
    end

    local function u40() -- Line: 81; upvalues: u19 (val)
        u19(true)
    end

    function v5.setContextMenuOpen() -- Line: 51; upvalues: u40 (val), u3 (val), u7 (val)
        u40()
        u3(os.clock())
        u7(os.clock())
    end

    local function u42() -- Line: 84; upvalues: u19 (val)
        u19(false)
    end

    function v5.clearContextMenuOpen() -- Line: 51; upvalues: u42 (val), u3 (val), u7 (val)
        u42()
        u3(os.clock())
        u7(os.clock())
    end

    if not FFlagExpChatDictationFadeOverride then
        v1 = u14
    else
        local function u45() -- Line: 88; upvalues: u23 (val)
            u23(true)
        end

        function v1() -- Line: 51; upvalues: u45 (val), u3 (val), u7 (val)
            u45()
            u3(os.clock())
            u7(os.clock())
        end
    end

    v5.setDictationActive = v1

    if not FFlagExpChatDictationFadeOverride then
        v1 = u14
    else
        local function u51() -- Line: 93; upvalues: u23 (val)
            u23(false)
        end

        function v1() -- Line: 51; upvalues: u51 (val), u3 (val), u7 (val)
            u51()
            u3(os.clock())
            u7(os.clock())
        end
    end

    v5.clearDictationActive = v1

    return v5
end
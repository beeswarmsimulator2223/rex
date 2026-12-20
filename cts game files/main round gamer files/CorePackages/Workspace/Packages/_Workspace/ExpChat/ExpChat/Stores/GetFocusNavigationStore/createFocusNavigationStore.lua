-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetFocusNavigationStore.createFocusNavigationStore
-- Decompile time: 3.46 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local createSignal = (require(Parent.Signals)).createSignal
local isSelectionWithinVisible = require(script.Parent.isSelectionWithinVisible)
local chatFocusRequestSignal = require(ExpChat.ShortcutNav.chatFocusRequestSignal)
local FFlagExpChatGenericChatFocus = require(ExpChat.Flags.FFlagExpChatGenericChatFocus)

return function()
    -- Line: 57
    -- upvalues: createSignal (val), isSelectionWithinVisible (val), GuiService (val)
    -- upvalues: FFlagExpChatGenericChatFocus (val), chatFocusRequestSignal (val), UserInputService (val)
    local v1, u3 = createSignal(false)
    local v2, v3 = createSignal(false)
    local v4, u11 = createSignal(nil)
    local v5, u15 = createSignal(nil)
    local v6, u19 = createSignal(nil)
    local u20 = nil
    local u21 = nil

    return {
        getChatInputBarFocused = v1,
        getIsChatFocused = function() -- Line: 71; upvalues: isSelectionWithinVisible (upval), GuiService (upval), u20 (ref)
            return isSelectionWithinVisible(GuiService.SelectedCoreObject, u20)
        end,
        getIsTabBarFocused = function() -- Line: 74; upvalues: isSelectionWithinVisible (upval), GuiService (upval), u21 (ref)
            return isSelectionWithinVisible(GuiService.SelectedCoreObject, u21)
        end,
        getIsTabBarVisible = v2,
        getTabNavFocusRequestTime = v4,
        getTabNavFocusTabName = v5,
        getChatInputBarFocusRequestTime = v6,
        focusChatInputBar = function()
            -- Line: 78
            -- upvalues: u3 (val), FFlagExpChatGenericChatFocus (upval), chatFocusRequestSignal (upval)
            u3(true)

            if FFlagExpChatGenericChatFocus then
                chatFocusRequestSignal:fire()
            end
        end,
        unfocusChatInputBar = function()
            -- Line: 86
            -- upvalues: u3 (val), FFlagExpChatGenericChatFocus (upval), UserInputService (upval), u20 (ref)
            -- upvalues: GuiService (upval)
            u3(false)

            if FFlagExpChatGenericChatFocus then
                local FocusedTextBox = UserInputService:GetFocusedTextBox()

                if FocusedTextBox ~= nil and u20 ~= nil and FocusedTextBox:IsDescendantOf(u20) then
                    FocusedTextBox:ReleaseFocus()
                end

                if GuiService.MenuIsOpen then
                    GuiService:SetMenuIsOpen(false, "ExperienceChat")
                end
            end
        end,
        setChatRoot = function(a1) -- Line: 116; upvalues: u20 (ref); types: a1: userdata?
            u20 = a1
        end,
        setTabBarRoot = function(a1) -- Line: 119; upvalues: u21 (ref); types: a1: userdata?
            u21 = a1
        end,
        setTabBarVisible = v3,
        requestTabNavFocus = function(a1, a2) -- Line: 123; upvalues: u15 (val), u11 (val); types: a1: string, a2: number?
            u15(a1)
            u11(a2 or os.clock())
        end,
        clearTabNavFocusRequest = function() -- Line: 127; upvalues: u15 (val), u11 (val)
            u15(nil)
            u11(nil)
        end,
        requestChatInputBarFocus = function(a1) -- Line: 131; upvalues: u19 (val); types: a1: number?
            u19(a1 or os.clock())
        end,
        clearChatInputBarFocusRequest = function() -- Line: 134; upvalues: u19 (val)
            u19(nil)
        end,
    }
end
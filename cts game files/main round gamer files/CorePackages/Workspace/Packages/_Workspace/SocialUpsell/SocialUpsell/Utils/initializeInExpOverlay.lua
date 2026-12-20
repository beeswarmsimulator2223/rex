-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Utils.initializeInExpOverlay
-- Decompile time: 2.58 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local InExpOverlay = require(SocialUpsell.Components.InExpOverlay)
local Constants = require(SocialUpsell.Constants)
local getOverlayStore = require(SocialUpsell.Store.getOverlayStore)
local u41 = nil
local u42 = nil

function mount()
    -- Line: 20
    -- upvalues: u41 (ref), u42 (ref), CoreGui (val), ReactRoblox (val), GuiService (val), Constants (val)
    -- upvalues: ContextActionService (val), React (val), InExpOverlay (val)
    if not u41 then
        if not u42 then
            u42 = Instance.new("Folder")
            u42.Name = "Overlay"
            u42.Parent = CoreGui
        end

        u41 = ReactRoblox.createRoot(u42)
    end

    GuiService:SetMenuIsOpen(true, Constants.OVERLAY_MENU_NAME)

    local OVERLAY_CORE_ACTION_NAME = Constants.OVERLAY_CORE_ACTION_NAME
    local ButtonB = Enum.KeyCode.ButtonB
    local Escape = Enum.KeyCode.Escape

    ContextActionService:BindCoreAction(
        OVERLAY_CORE_ACTION_NAME,
        function() -- Line: 33
        end,
        false,
        ButtonB,
        Escape
    )

    u41:render(
        (React.createElement(
            InExpOverlay,
            {gui = u42}
        ))
    )
end

function unmount() -- Line: 43; upvalues: u41 (ref), ContextActionService (val), Constants (val), GuiService (val)
    if u41 then
        u41:unmount()
        ContextActionService:UnbindCoreAction(Constants.OVERLAY_CORE_ACTION_NAME)
        GuiService:SetMenuIsOpen(false, Constants.OVERLAY_MENU_NAME)
    end
end

local u45 = nil

return function() -- Line: 52; upvalues: getOverlayStore (val), u45 (ref), Signals (val)
    local u2 = getOverlayStore(false)
    u45 = Signals.createEffect(function(a1) -- Line: 55; upvalues: u2 (val)
        if u2.getCurrentOverlayType(a1) then
            mount()
            return
        end

        unmount()
    end)
end
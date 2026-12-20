-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.QrCodePresenter
-- Decompile time: 6.97 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactRoblox = require(Parent_2.ReactRoblox)
local Foundation = require(Parent_2.Foundation)
local FFlagAccountSettingsQrDialogFocusNavigation = require(Parent_2.SharedFlags).FFlagAccountSettingsQrDialogFocusNavigation

require(Parent.AccountSettingsPage)

local u29 = nil
local u30 = nil

local function hide()
    -- Line: 54
    -- upvalues: u29 (ref), FFlagAccountSettingsQrDialogFocusNavigation (val), GuiService (val)
    local v1 = u29

    if not v1 then
        return
    end

    u29 = nil

    if v1.host then
        v1.host(nil)
    end

    if v1.root then
        v1.root:unmount()
    end

    if v1.teardownFocusNavigation then
        v1.teardownFocusNavigation()
    end

    if v1.container then
        v1.container:Destroy()
    end

    if FFlagAccountSettingsQrDialogFocusNavigation and v1.root then
        local previousSelection = v1.previousSelection

        if previousSelection
            and previousSelection:IsDescendantOf(game)
            and GuiService.SelectedCoreObject == nil then
            GuiService.SelectedCoreObject = previousSelection
        end
    end

    if v1.onClosed then
        v1.onClosed()
    end
end

return {
    show = function(a1, a2)
        -- Line: 99
        -- upvalues: u29 (ref), hide (val), GuiService (val), FFlagAccountSettingsQrDialogFocusNavigation (val)
        -- upvalues: u30 (ref), Parent (val), CoreGui (val), ReactRoblox (val), React (val), Foundation (val)
        -- upvalues: Parent_2 (val)
        -- types: a2: function?
        local v1 = u29
        hide()

        local u5 = {onClosed = a2}
        local previousSelection = if not v1 then
            GuiService.SelectedCoreObject
        else
            if not v1.host then GuiService.SelectedCoreObject else v1.previousSelection
        u5.previousSelection = previousSelection
        u29 = u5

        local function requestClose() -- Line: 115; upvalues: u29 (upval), u5 (val), hide (upval)
            task.defer(function() -- Line: 116; upvalues: u29 (upval), u5 (upval), hide (upval)
                if u29 == u5 then
                    hide()
                end
            end)
        end

        if FFlagAccountSettingsQrDialogFocusNavigation and u30 then
            local v2 = u30
            u5.host = v2

            v2({page = a1, onClose = requestClose, previousSelection = u5.previousSelection})

            return
        end

        local AccountSettingsQrDialog = require(Parent.AccountSettingsQrDialog)
        local Folder = Instance.new("Folder")
        Folder.Name = "AccountSettingsQrCode"
        Folder.Parent = CoreGui
        u5.container = Folder
        local v3 = ReactRoblox.createRoot(Folder)
        u5.root = v3
        local v4 = React.createElement(
            Foundation.FoundationProvider,
            {colorMode = Foundation.Enums.ColorMode.Dark},
            {
                QrDialog = React.createElement(
                    AccountSettingsQrDialog,
                    {page = a1, onClose = requestClose}
                ),
            }
        )

        if not FFlagAccountSettingsQrDialogFocusNavigation then
            v3:render(v4)
            return
        end

        local ReactFocusNavigation = require(Parent_2.ReactFocusNavigation)
        local FocusNavigationUtils = require(Parent_2.FocusNavigationUtils)
        local u68 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)

        function u5.teardownFocusNavigation() -- Line: 162; upvalues: u68 (val)
            u68:teardown()
        end

        v3:render(
            (React.createElement(
                ReactFocusNavigation.FocusNavigationContext.Provider,
                {value = u68},
                {
                    FocusRegistry = React.createElement(
                        FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider,
                        nil,
                        {Foundation = v4}
                    ),
                }
            ))
        )
    end,
    hide = hide,
    attachHost = function(a1) -- Line: 82; upvalues: u30 (ref), u29 (ref); types: a1: function
        u30 = a1
        return function() -- Line: 84; upvalues: u30 (upval), a1 (val), u29 (upval)
            if u30 == a1 then
                u30 = nil
            end

            local v1 = u29

            if v1 and v1.host == a1 then
                u29 = nil

                if v1.onClosed then
                    v1.onClosed()
                end
            end
        end
    end,
    restoreSelection = function(a1) -- Line: 48; upvalues: GuiService (val); types: a1: userdata?
        if a1 and a1:IsDescendantOf(game) and GuiService.SelectedCoreObject == nil then
            GuiService.SelectedCoreObject = a1
        end
    end,
}
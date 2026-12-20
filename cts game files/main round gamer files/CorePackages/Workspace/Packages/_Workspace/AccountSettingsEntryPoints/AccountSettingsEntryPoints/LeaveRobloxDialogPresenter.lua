-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.LeaveRobloxDialogPresenter
-- Decompile time: 10.12 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactRoblox = require(Parent_2.ReactRoblox)
local Foundation = require(Parent_2.Foundation)
local FocusNavigationUtils = require(Parent_2.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent_2.ReactFocusNavigation)
local LeaveRobloxDialog = require(Parent.LeaveRobloxDialog)
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local u28 = nil

local function unmount(a1) -- Line: 27; upvalues: u28 (ref); types: a1: table
    if u28 ~= a1 then
        return false
    end

    u28 = nil
    a1.dispose()

    return true
end

return {
    show = function(a1, a2)
        -- Line: 44
        -- upvalues: u28 (ref), CoreGui (val), ReactRoblox (val), ReactFocusNavigation (val), React (val)
        -- upvalues: Foundation (val), Provider (val), LeaveRobloxDialog (val)
        -- types: a1: function, a2: function
        local v1 = u28

        if v1 then
            local v2

            if u28 == v1 then
                u28 = nil
                v1.dispose()

                v2 = true
            else
                v2 = false
            end

            if v2 then
                v1.onCancel()
            end
        end

        local Folder = Instance.new("Folder")
        Folder.Name = "AccountSettingsLeaveRoblox"
        Folder.Parent = CoreGui
        local u21 = ReactRoblox.createRoot(Folder)
        local u28_2 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        local u29 = {}

        function u29.dispose() -- Line: 56; upvalues: u21 (val), u28_2 (val), Folder (val)
            u21:unmount()
            u28_2:teardown()
            Folder:Destroy()
        end

        u29.onCancel = a2
        u28 = u29

        local function answer(a1) -- Line: 65; upvalues: u29 (val), u28 (upval); types: a1: function
            task.defer(function() -- Line: 67; upvalues: u29 (upval), u28 (upval), a1 (val)
                local v1
                local v2 = u29

                if u28 == v2 then
                    u28 = nil
                    v2.dispose()

                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    a1()
                end
            end)
        end

        u21:render(
            (React.createElement(
                Foundation.FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {
                    FocusNavigationProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {value = u28_2},
                        {
                            FocusNavigationRegistryProvider = React.createElement(
                                Provider,
                                nil,
                                {
                                    LeaveRobloxDialog = React.createElement(
                                        LeaveRobloxDialog,
                                        {
                                            onContinue = function() -- Line: 83; upvalues: a1 (val), u29 (val), u28 (upval)
                                                local u0 = a1
                                                task.defer(function()
                                                    -- Line: 67
                                                    -- upvalues: u29 (upval), u28 (upval), u0 (val)
                                                    local v1
                                                    local v2 = u29

                                                    if u28 == v2 then
                                                        u28 = nil
                                                        v2.dispose()

                                                        v1 = true
                                                    else
                                                        v1 = false
                                                    end

                                                    if v1 then
                                                        u0()
                                                    end
                                                end)
                                            end,
                                            onCancel = function() -- Line: 86; upvalues: a2 (val), u29 (val), u28 (upval)
                                                local u0 = a2
                                                task.defer(function()
                                                    -- Line: 67
                                                    -- upvalues: u29 (upval), u28 (upval), u0 (val)
                                                    local v1
                                                    local v2 = u29

                                                    if u28 == v2 then
                                                        u28 = nil
                                                        v2.dispose()

                                                        v1 = true
                                                    else
                                                        v1 = false
                                                    end

                                                    if v1 then
                                                        u0()
                                                    end
                                                end)
                                            end,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ))
        )
    end,
    hide = function() -- Line: 37; upvalues: u28 (ref)
        local v1 = u28

        if v1 then
            local v2

            if u28 == v1 then
                u28 = nil
                v1.dispose()

                v2 = true
            else
                v2 = false
            end

            if v2 then
                v1.onCancel()
            end
        end
    end,
}
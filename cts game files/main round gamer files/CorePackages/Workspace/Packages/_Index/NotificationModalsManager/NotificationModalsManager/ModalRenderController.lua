-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationModalsManager.NotificationModalsManager.ModalRenderController
-- Decompile time: 2.71 ms

local Parent = script.Parent.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local React = require(Parent.React)
local NotificationModalBase = require(script.Parent.Components.NotificationModalBase)
local u15 = nil
local u16 = {}

local function UpdateRoot(a1) -- Line: 13; upvalues: u16 (ref), u15 (ref), React (val), NotificationModalBase (val)
    if u16
        and u16.ModalKey ~= a1.ModalKey
        and u16.Params
        and u16.Params.CloseCallback then
        u16.Params.CloseCallback()
    end

    u16 = a1
    u15:render((React.createElement(NotificationModalBase, a1)))
end

return {
    OpenModal = function(a1, a2, a3)
        -- Line: 28
        -- upvalues: u15 (ref), ReactRoblox (val), u16 (ref), React (val), NotificationModalBase (val)
        -- types: a1: string
        if not u15 then
            local Folder = Instance.new("Folder")
            Folder.Name = "NotificationModals"
            Folder.Parent = game:GetService("CoreGui")
            u15 = ReactRoblox.createRoot(Folder)
        end

        local v1 = {
            ModalKey = a1,
            Component = a2,
            Params = a3,
            CloseModal = function()
                -- Line: 40
                -- upvalues: a1 (val), u15 (upval), u16 (upval), React (upval), NotificationModalBase (upval)
                if u15 and a1 == u16.ModalKey then
                    local v1 = {}

                    if u16
                        and u16.ModalKey ~= v1.ModalKey
                        and u16.Params
                        and u16.Params.CloseCallback then
                        u16.Params.CloseCallback()
                    end

                    u16 = v1
                    local v2 = NotificationModalBase

                    u15:render((React.createElement(v2, v1)))
                end
            end,
        }

        if u16
            and u16.ModalKey ~= v1.ModalKey
            and u16.Params
            and u16.Params.CloseCallback then
            u16.Params.CloseCallback()
        end

        u16 = v1
        local v2 = NotificationModalBase

        u15:render((React.createElement(v2, v1)))

        return true
    end,
    CloseModal = function(a1)
        -- Line: 22
        -- upvalues: u15 (ref), u16 (ref), React (val), NotificationModalBase (val)
        -- types: a1: string
        if u15 and a1 == u16.ModalKey then
            local v1 = {}

            if u16
                and u16.ModalKey ~= v1.ModalKey
                and u16.Params
                and u16.Params.CloseCallback then
                u16.Params.CloseCallback()
            end

            u16 = v1
            u15:render((React.createElement(NotificationModalBase, v1)))
        end
    end,
}
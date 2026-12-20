-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flows.RobloxSubscriptionHeadlessOverlayController
-- Decompile time: 5.45 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local RobloxSubscriptionHeadlessListenerHost = require(RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionHeadlessListenerHost)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local u20 = nil

return {
    render = function()
        -- Line: 19
        -- upvalues: RobloxSubscriptionStore (val), ReactRoblox (val), React (val)
        -- upvalues: RobloxSubscriptionHeadlessListenerHost (val), u20 (ref)
        local v1 = RobloxSubscriptionStore.get()
        v1.triggerUnmountUI()

        local Folder = Instance.new("Folder")
        Folder.Name = "RobloxSubscriptionPurchaseHeadlessOverlay"
        Folder.Parent = game:GetService("CoreGui")
        local u17 = ReactRoblox.createRoot(Folder)

        u17:render((React.createElement(RobloxSubscriptionHeadlessListenerHost)))

        local function cleanup() -- Line: 30; upvalues: u17 (val), Folder (val)
            u17:unmount()
            Folder:Destroy()
        end

        u20 = cleanup

        v1.setOnUnmountUI(cleanup)

        return cleanup
    end,
    close = function() -- Line: 12; upvalues: u20 (ref)
        if u20 then
            u20()

            u20 = nil
        end
    end,
}
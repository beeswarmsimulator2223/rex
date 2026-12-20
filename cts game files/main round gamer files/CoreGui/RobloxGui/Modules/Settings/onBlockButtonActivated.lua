-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.onBlockButtonActivated
-- Decompile time: 3.89 ms

local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local Promise = require(CorePackages.Packages.Promise)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local BlockingAnalytics = require(script.Parent.Analytics.BlockingAnalytics)
local BlockingModalScreen = require(script.Parent.Components.Blocking.BlockingModalScreen)
local u46 = nil

local function v1() -- Line: 19; upvalues: u46 (ref), Roact (val), ContextActionService (val)
    if u46 ~= nil then
        Roact.unmount(u46)

        u46 = nil
        ContextActionService:UnbindCoreAction("BlockingModalScreen")
    end
end

return function(a1, a2, a3, a4)
    -- Line: 28
    -- upvalues: Promise (val), BlockingAnalytics (val), u46 (ref), Roact (val), ContextActionService (val)
    -- upvalues: BlockingModalScreen (val), CoreScriptsRootProvider (val), RobloxGui (val)
    return Promise.new(function(a1_2)
        -- Line: 29
        -- upvalues: a2 (val), BlockingAnalytics (upval), a1 (val), a3 (val), u46 (upval), Roact (upval)
        -- upvalues: ContextActionService (upval), a4 (val), BlockingModalScreen (upval)
        -- upvalues: CoreScriptsRootProvider (upval), RobloxGui (upval)
        local v1 = a2 or BlockingAnalytics.new()
        v1:action(
            "SettingsHub",
            "blockUserButtonClick",
            {blockeeUserId = a1.UserId, source = a3}
        )

        if u46 ~= nil then
            Roact.unmount(u46)

            u46 = nil
            ContextActionService:UnbindCoreAction("BlockingModalScreen")
        end

        local function v2()
            -- Line: 38
            -- upvalues: u46 (upval), Roact (upval), ContextActionService (upval), a1_2 (val), a4 (upval)
            if u46 ~= nil then
                Roact.unmount(u46)

                u46 = nil
                ContextActionService:UnbindCoreAction("BlockingModalScreen")
            end

            a1_2()

            if a4 and a4.onBlockingModalClose then
                a4.onBlockingModalClose()
            end
        end

        local createElement = Roact.createElement
        local v3 = {player = a1, closeModal = v2, analytics = v1, source = a3}
        v3.onBlockingSuccess = a4 and a4.onBlockingSuccess or nil
        local v4 = createElement(BlockingModalScreen, v3)
        local v5 = Roact.createElement(
            CoreScriptsRootProvider,
            {},
            {BlockingModalScreen = v4}
        )
        u46 = Roact.mount(v5, RobloxGui, "BlockingContainer")

        ContextActionService:BindCoreAction("BlockingModalScreen", v2, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
    end)
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutSessionTracking
-- Decompile time: 2.71 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppSessionService = require(Parent.RoactServiceTags).AppSessionService
local Level2b = require(Parent.RobloxAppSessionization).SessionType.StructuralIdentifier.Level2b

local function setFlyoutSession(a1) -- Line: 29; upvalues: Level2b (val); types: a1: table
    if a1:SessionExists(Level2b) and not a1:SessionExists("flyout") then
        a1:SetSession(Level2b, "flyout", "Flyout")
    end
end

local function removeFlyoutSession(a1) -- Line: 35; types: a1: table
    if a1:SessionExists("flyout") then
        a1:RemoveSession("flyout")
    end
end

return function()
    -- Line: 41
    -- upvalues: useDrawerVisible (val), useRoactService (val), AppSessionService (val), React (val), Level2b (val)
    local u1 = useDrawerVisible()
    local u4 = useRoactService(AppSessionService)
    local v1 = {u1, u4}

    React.useLayoutEffect(
        function() -- Line: 45; upvalues: u4 (val), u1 (val), Level2b (upval)
            if u4 == nil then
                return
            end

            local u1_2 = u4

            if not u1 then
                if u1_2:SessionExists("flyout") then
                    u1_2:RemoveSession("flyout")
                end

                return
            end

            if u1_2:SessionExists(Level2b) and not u1_2:SessionExists("flyout") then
                u1_2:SetSession(Level2b, "flyout", "Flyout")
            end

            local u36 = nil

            if typeof(u1_2) ~= "Instance" and u1_2.SessionChangedSignal ~= nil then
                u36 = u1_2.SessionChangedSignal:connect(function(a1)
                    -- Line: 61
                    -- upvalues: u1_2 (val), Level2b (upval)
                    if a1 ~= "flyout"
                        and u1_2:SessionExists(Level2b)
                        and not u1_2:SessionExists("flyout") then
                        u1_2:SetSession(Level2b, "flyout", "Flyout")
                    end
                end)
            end

            return function() -- Line: 68; upvalues: u36 (ref), u1_2 (val)
                if u36 ~= nil then
                    u36:disconnect()
                end

                if u1_2:SessionExists("flyout") then
                    u1_2:RemoveSession("flyout")
                end
            end
        end,
        v1
    )
end
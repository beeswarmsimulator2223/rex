-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.useRequestImpressionsOnTagAdded
-- Decompile time: 3.95 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

require(Parent.AppCommonLib)

local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local AvatarScreen = (require(Parent.AvatarExperienceNavigation)).Enums.AvatarScreen
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventPageStore = require(script.Parent.Store.UnifiedEventPageStore)
local u36 = {
    [RobloxAppEnums.AppPage.AvatarExperienceWrapper] = true,
    [RobloxAppEnums.AppPage.AvatarExperienceWrapperTransparent] = true,
    [RobloxAppEnums.SwitchTab.AvatarExperienceTab] = true,
}

for i, j in AvatarScreen do
    u36[j] = true
end

local function isAppOnOtherPage() -- Line: 27; upvalues: UnifiedEventPageStore (val), u36 (val)
    local navigationPage = UnifiedEventPageStore.getPageFields().navigationPage
    local v1 = false

    if navigationPage ~= UnifiedEventPageStore.UNKNOWN then
        v1 = not u36[navigationPage]
    end

    return v1
end

return function(a1, a2)
    -- Line: 37
    -- upvalues: React (val), CollectionService (val), UnifiedEventLogConstants (val), UnifiedEventPageStore (val)
    -- upvalues: u36 (val)
    -- types: a1: table
    local v1 = {a1, a2}
    React.useEffect(
        function()
            -- Line: 41
            -- upvalues: CollectionService (upval), UnifiedEventLogConstants (upval), a1 (val)
            -- upvalues: UnifiedEventPageStore (upval), u36 (upval), a2 (val)
            local u0 = nil
            local u10 = (CollectionService:GetInstanceAddedSignal(UnifiedEventLogConstants.TAG_NAME)):Connect(function(a1_2)
                -- Line: 44
                -- upvalues: a1 (upval), u0 (ref), UnifiedEventPageStore (upval), u36 (upval), a2 (upval)
                -- types: a1_2: userdata
                local current = a1.current

                if not u0 and current and a1_2:IsDescendantOf(current) then
                    u0 = task.delay(
                        0,
                        function()
                            -- Line: 50
                            -- upvalues: u0 (upval), UnifiedEventPageStore (upval), u36 (upval), a2 (upval)
                            u0 = nil
                            local navigationPage = UnifiedEventPageStore.getPageFields().navigationPage
                            local v1 = false

                            if navigationPage ~= UnifiedEventPageStore.UNKNOWN then
                                v1 = not u36[navigationPage]
                            end

                            if v1 then
                                return
                            end

                            a2:fire()
                        end
                    )
                end
            end)

            return function() -- Line: 59; upvalues: u10 (val), u0 (ref)
                u10:Disconnect()

                if u0 then
                    task.cancel(u0)
                end
            end
        end,
        v1
    )
end
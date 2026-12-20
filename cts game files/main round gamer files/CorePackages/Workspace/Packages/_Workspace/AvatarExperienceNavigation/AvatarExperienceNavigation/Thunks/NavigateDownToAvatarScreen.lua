-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.Thunks.NavigateDownToAvatarScreen
-- Decompile time: 4.03 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local Cryo = require(Parent.Cryo)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local AvatarScreenProperties = require(AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties)
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: AvatarScreenProperties (val), AppPage (val), Cryo (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    -- types: a1: string, a2: string?
    local v1 = AvatarScreenProperties[a1]
    local isTransparent = v1

    if isTransparent then
        isTransparent = v1.isTransparent
    end

    return function(a1_2)
        -- Line: 22
        -- upvalues: isTransparent (val), AppPage (upval), a2 (val), a1 (val), Cryo (upval), a3 (val)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
        local v1 = {}
        local AvatarExperienceWrapperTransparent = isTransparent
            and AppPage.AvatarExperienceWrapperTransparent
            or AppPage.AvatarExperienceWrapper
        v1.name = AvatarExperienceWrapperTransparent
        v1.detail = a2
        v1.extraProps = {
            routeName = a1,
            params = Cryo.Dictionary.join(
                a3 or {},
                {detail = a2}
            ),
        }

        if not FFlagSignalsNavP3Dispatch then
            return a1_2:dispatch((NavigateDown(v1)))
        end

        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
    end
end
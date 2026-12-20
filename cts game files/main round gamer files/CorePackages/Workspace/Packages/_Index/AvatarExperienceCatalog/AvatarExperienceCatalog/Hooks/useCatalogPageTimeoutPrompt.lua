-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useCatalogPageTimeoutPrompt
-- Decompile time: 1.90 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local getTimeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore
local showAvatarChangeFeatureRestriction = AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local FFlagAXUseUFRForTimeoutPromptInApp = (require(Parent.AvatarExperienceFlags)).FFlagAXUseUFRForTimeoutPromptInApp

return function(a1, a2)
    -- Line: 20
    -- upvalues: getTimeoutStatusStore (val), useSignalState (val), React (val)
    -- upvalues: FFlagAXUseUFRForTimeoutPromptInApp (val), showAvatarChangeFeatureRestriction (val), AvatarScreen (val)
    -- types: a2: function?
    local u3 = getTimeoutStatusStore()
    local u6 = useSignalState(u3.getStatus)
    local u9 = useSignalState(u3.getIsTimedOut)
    local u13 = React.useRef(false)
    local u17 = React.useRef(false)
    local u21 = React.useRef(a1)
    u21.current = a1

    React.useEffect(
        function() -- Line: 29; upvalues: u17 (val), u3 (val)
            if not u17.current then
                u17.current = true
                u3.fetchStatus()
            end
        end,
        {}
    )

    local v1 = {u6}
    React.useEffect(
        function()
            -- Line: 36
            -- upvalues: u6 (val), u13 (val), u17 (val), FFlagAXUseUFRForTimeoutPromptInApp (upval)
            -- upvalues: showAvatarChangeFeatureRestriction (upval), u21 (val), AvatarScreen (upval)
            if u6 and not u13.current and u17.current and u6.details then
                u13.current = true

                if FFlagAXUseUFRForTimeoutPromptInApp then
                    showAvatarChangeFeatureRestriction()
                    return
                end

                u21.current.navigate(AvatarScreen.TimeoutStatusPrompt)
            end
        end,
        v1
    )

    v1 = {u9, a2}
    React.useEffect(
        function() -- Line: 49; upvalues: a2 (val), u9 (val)
            if a2 and u9 then
                a2()
            end
        end,
        v1
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useCatalogPageMakeupReleaseFtux
-- Decompile time: 3.98 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useMakeupFtux = require(script.Parent.useMakeupFtux)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local u24 = game:DefineFastInt("AXMakeupReleaseFtuxPromptDelayMS", 500)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: useMakeupFtux (val), React (val), AvatarScreen (val), u24 (val)
    -- types: a3: function
    local u4 = useMakeupFtux()
    local opaque = a1

    if opaque then
        opaque = a1.opaque

        if opaque then
            opaque = a1.opaque.name
        end
    end

    local routeName = a2.state.routeName
    local v1 = {u4, a2, opaque, routeName, a3}

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: u4 (val), opaque (val), AvatarScreen (upval), routeName (val), u24 (upval), a2 (val), a3 (val)
            local u14 = nil

            if u4.shouldShowMakeupReleasePrompt()
                and opaque == AvatarScreen.Catalog
                and routeName == opaque then
                u14 = task.delay(
                    u24 / 1000,
                    function() -- Line: 32; upvalues: a2 (upval), AvatarScreen (upval), u4 (upval), a3 (upval)
                        a2.navigate(
                            AvatarScreen.MakeupReleaseFtuxPrompt,
                            {
                                onView = function() -- Line: 34; upvalues: u4 (upval), a3 (upval)
                                    u4.setShownMakeupReleasePrompt()
                                    a3()
                                end,
                                onDismiss = function() -- Line: 38; upvalues: u4 (upval)
                                    u4.setShownMakeupReleasePrompt()
                                end,
                            }
                        )
                    end
                )
            end

            return function() -- Line: 45; upvalues: u14 (ref)
                if u14 then
                    task.cancel(u14)
                end
            end
        end,
        v1
    )
end
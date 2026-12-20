-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useMakeupLayeringTooltip
-- Decompile time: 2.14 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local React = require(Parent.React)
local useMakeupFtux = require(script.Parent.useMakeupFtux)
local u19 = game:DefineFastInt("AXMakeupLayeringTooltipShowDelayMS", 500)
local u25 = game:DefineFastInt("AXMakeupLayeringTooltipDismissTimeoutSeconds", 5)

return function(a1)
    -- Line: 11
    -- upvalues: useMakeupFtux (val), React (val), u19 (val), u25 (val)
    -- types: a1: boolean
    local u2 = useMakeupFtux()
    local u6, u7 = React.useState(false)
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 15; upvalues: a1 (val), u2 (val), u7 (val), u19 (upval)
            if a1 and u2.shouldShowMakeupLayeringTooltip() then
                local u8 = task.delay(
                    u19 / 1000,
                    function() -- Line: 21; upvalues: u7 (upval), u2 (upval)
                        u7(true)
                        u2.markMakeupLayeringTooltipSeen()
                    end
                )
                return function() -- Line: 26; upvalues: u8 (val)
                    if u8 then
                        task.cancel(u8)
                    end
                end
            end

            u7(false)
        end,
        v1
    )

    v1 = {u6}
    React.useEffect(
        function() -- Line: 33; upvalues: u6 (val), u25 (upval), u7 (val)
            if not u6 then
                return
            end

            local u4 = task.delay(
                u25,
                function() -- Line: 38; upvalues: u7 (upval)
                    u7(false)
                end
            )

            return function() -- Line: 42; upvalues: u4 (val)
                if u4 then
                    task.cancel(u4)
                end
            end
        end,
        v1
    )

    return {
        showTooltip = u6,
        dismissTooltip = React.useCallback(
            function() -- Line: 49; upvalues: u7 (val)
                u7(false)
            end,
            {}
        ),
    }
end
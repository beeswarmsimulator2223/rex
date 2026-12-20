-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useDeferUntilSideSheetSettled
-- Decompile time: 2.34 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)
local getSideSheetAnimationDuration = require(InExperienceSideSheet.Utils.getSideSheetAnimationDuration)

return function(a1, a2)
    -- Line: 10
    -- upvalues: React (val), getSideSheetAnimationDuration (val)
    -- types: a1: boolean, a2: boolean
    local v1 = React.useRef(nil)

    if not a1 then
        v1.current = nil
    elseif v1.current == nil then
        v1.current = a2
    end

    local u11 = v1.current == true
    local u15, u16 = React.useState(false)
    local v2 = {a1, u11, u15}

    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: a1 (val), u16 (val), u15 (val), u11 (val), getSideSheetAnimationDuration (upval)
            if not a1 then
                u16(false)
                return nil
            end

            if not u15 and u11 then
                local u7 = false
                task.delay(
                    getSideSheetAnimationDuration(),
                    function() -- Line: 31; upvalues: u7 (ref), u16 (upval)
                        if not u7 then
                            u16(true)
                        end
                    end
                )

                return function() -- Line: 36; upvalues: u7 (ref)
                    u7 = true
                end
            end

            return nil
        end,
        v2
    )

    return not a1 or u15 or not u11
end
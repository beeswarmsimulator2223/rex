-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useOnRequestImpressionsSignal
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Signal = (require(Parent.AppCommonLib)).Signal

return function() -- Line: 20; upvalues: React (val), Signal (val)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        v1.current = Signal.new()
    end

    local current = v1.current
    React.useEffect(
        function() -- Line: 29; upvalues: current (val)
            local scheduleNext
            current:fire()

            local u4 = false
            local u11 = nil

            function scheduleNext() -- Line: 37; upvalues: u4 (ref), u11 (ref), current (upval), scheduleNext (val)
                if u4 then
                    return
                end

                u11 = task.delay(
                    1,
                    function() -- Line: 41; upvalues: u4 (upval), current (upval), scheduleNext (upval)
                        if u4 then
                            return
                        end

                        current:fire()
                        scheduleNext()
                    end
                )
            end

            if not u4 then
                u11 = task.delay(
                    1,
                    function() -- Line: 41; upvalues: u4 (ref), current (upval), scheduleNext (val)
                        if u4 then
                            return
                        end

                        current:fire()
                        scheduleNext()
                    end
                )
            end

            return function() -- Line: 51; upvalues: u4 (ref), u11 (ref)
                u4 = true

                if u11 then
                    task.cancel(u11)

                    u11 = nil
                end
            end
        end,
        {}
    )

    return current
end
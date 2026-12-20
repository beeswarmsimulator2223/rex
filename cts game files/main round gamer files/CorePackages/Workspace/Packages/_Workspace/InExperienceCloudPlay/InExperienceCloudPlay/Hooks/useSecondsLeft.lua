-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Hooks.useSecondsLeft
-- Decompile time: 2.71 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local React = require(Parent.React)

require(InExperienceCloudPlay.getCloudClientService)

return function(a1, a2) -- Line: 9; upvalues: React (val); types: a2: number?
    local v1, u6 = React.useState(nil)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 12; upvalues: a1 (val), a2 (val), u6 (val)
            if a1 and a2 and not (a2 <= 0) then
                local tick
                local u12 = os.clock() + a2 - a1:GetSessionElapsedTime()
                local u13 = nil

                function tick() -- Line: 20; upvalues: u12 (val), u6 (upval), u13 (ref), tick (val)
                    local v1 = u12 - os.clock()
                    local v2 = math.max(0, (math.ceil(v1)))

                    u6(v2)

                    u13 = if not (v2 > 0) then nil else task.delay(v1 - (v2 - 1), tick)
                end

                local v1 = u12 - os.clock()
                local v2 = math.max(0, (math.ceil(v1)))

                u6(v2)

                u13 = if not (v2 > 0) then nil else task.delay(v1 - (v2 - 1), tick)

                return function() -- Line: 27; upvalues: u13 (ref)
                    if u13 then
                        task.cancel(u13)
                    end
                end
            end

            u6(nil)

            return nil
        end,
        v2
    )

    return v1
end
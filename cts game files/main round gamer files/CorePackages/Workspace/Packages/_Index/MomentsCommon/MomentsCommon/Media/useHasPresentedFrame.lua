-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.useHasPresentedFrame
-- Decompile time: 2.15 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(MomentsCommon.Media.MediaTypes)

return function(a1, a2) -- Line: 19; upvalues: React (val), Signals (val); types: a2: boolean?
    local v1, u6 = React.useState(false)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 21; upvalues: a2 (val), a1 (val), u6 (val), Signals (upval)
            if a2 and a1 ~= nil then
                u6(false)

                local u5 = false
                local u6_2 = nil
                u6_2 = Signals.createEffect(function(a1_2)
                    -- Line: 28
                    -- upvalues: a1 (upval), u5 (ref), u6 (upval), u6_2 (ref)
                    if 0 < (a1.getPosition(a1_2)) and not u5 then
                        u5 = true
                        u6(true)

                        task.defer(function() -- Line: 33; upvalues: u6_2 (upval)
                            if u6_2 ~= nil then
                                u6_2()
                            end
                        end)
                    end
                end)

                return function() -- Line: 40; upvalues: u5 (ref), u6_2 (ref)
                    u5 = true

                    if u6_2 ~= nil then
                        u6_2()
                    end
                end
            end
        end,
        v2
    )

    return v1
end
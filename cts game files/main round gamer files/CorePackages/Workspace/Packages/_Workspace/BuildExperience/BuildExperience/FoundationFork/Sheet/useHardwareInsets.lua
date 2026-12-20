-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.useHardwareInsets
-- Decompile time: 3.92 ms

local Parent = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation.Parent
local React = require(Parent.React)
local getHardwareSafeAreaInsets = require(script.Parent.getHardwareSafeAreaInsets)

return function(a1) -- Line: 7; upvalues: React (val), getHardwareSafeAreaInsets (val); types: a1: userdata?
    local v1, u5 = React.useState(getHardwareSafeAreaInsets)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 10; upvalues: a1 (val), u5 (val), getHardwareSafeAreaInsets (upval)
            local u11 = nil

            if a1 then
                u11 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 14
                    -- upvalues: u5 (upval), getHardwareSafeAreaInsets (upval)
                    u5(function(a1) -- Line: 15; upvalues: getHardwareSafeAreaInsets (upval)
                        local v1 = getHardwareSafeAreaInsets()

                        if v1.bottom == a1.bottom
                            and v1.top == a1.top
                            and v1.left == a1.left
                            and v1.right == a1.right then
                            return a1
                        end

                        return v1
                    end)
                end)
            end

            return function() -- Line: 31; upvalues: u11 (ref)
                if u11 then
                    u11:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end
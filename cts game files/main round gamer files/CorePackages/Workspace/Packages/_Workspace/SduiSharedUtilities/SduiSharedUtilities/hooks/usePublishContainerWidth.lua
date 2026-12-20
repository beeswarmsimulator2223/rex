-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.usePublishContainerWidth
-- Decompile time: 2.92 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local getSduiClientPageScope = (require(Parent.SduiCoreSystem)).getSduiClientPageScope

return function(a1, a2)
    -- Line: 17
    -- upvalues: React (val), getSduiClientPageScope (val)
    -- types: a1: string, a2: function?
    local u5 = React.useRef(nil)
    return React.useCallback(
        function(a1_2)
            -- Line: 19
            -- upvalues: a2 (val), u5 (val), getSduiClientPageScope (upval), a1 (val)
            -- types: a1_2: userdata?
            if a2 then
                a2(a1_2)
            end

            if u5.current then
                u5.current:Disconnect()

                u5.current = nil
            end

            if a1_2 then
                local u18 = getSduiClientPageScope(a1)
                local u19 = nil
                local X = a1_2.AbsoluteSize.X

                if X ~= u19 then
                    u19 = X
                    u18.set("containerWidth", X)
                end

                u5.current = (a1_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 32
                    -- upvalues: a1_2 (val), u19 (ref), u18 (val)
                    local X = a1_2.AbsoluteSize.X

                    if X ~= u19 then
                        u19 = X
                        u18.set("containerWidth", X)
                    end
                end)
            end
        end,
        {a1, a2}
    )
end
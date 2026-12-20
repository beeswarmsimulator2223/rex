-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.usePageButtonBindings
-- Decompile time: 4.81 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local CollectionService = game:GetService("CollectionService")
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local SduiFocusTags = require(script.Parent.SduiFocusTags)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: React (val), CollectionService (val), SduiFocusTags (val), ReactFocusNavigation (val)
    -- types: a1: table
    local v1, u7 = React.useState(true)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 23; upvalues: CollectionService (upval), SduiFocusTags (upval), a1 (val), u7 (val)
            local function updateSuppression()
                -- Line: 24
                -- upvalues: CollectionService (upval), SduiFocusTags (upval), a1 (upval), u7 (upval)
                local current
                local v1 = false

                for i, j in CollectionService:GetTagged(SduiFocusTags.SuppressBindings) do
                    if a1.current then
                        current = a1.current

                        if j:IsDescendantOf(current) then
                            v1 = true
                            break
                        end
                    end
                end

                u7(not v1)
            end

            updateSuppression()

            local u12 = (CollectionService:GetInstanceAddedSignal(SduiFocusTags.SuppressBindings)):Connect(updateSuppression)
            local u22 = (CollectionService:GetInstanceRemovedSignal(SduiFocusTags.SuppressBindings)):Connect(updateSuppression)

            return function() -- Line: 42; upvalues: u12 (val), u22 (val)
                u12:Disconnect()
                u22:Disconnect()
            end
        end,
        v2
    )

    return (ReactFocusNavigation.useEventHandlerMap(
        if not v1 then {} else a3,
        (ReactFocusNavigation.useEventMap(
            if not v1 then {} else a2,
            (React.useRef(nil))
        ))
    ))
end
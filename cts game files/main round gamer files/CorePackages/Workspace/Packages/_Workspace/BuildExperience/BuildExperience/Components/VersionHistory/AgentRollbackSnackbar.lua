-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.AgentRollbackSnackbar
-- Decompile time: 2.82 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local u20 = game:DefineFastInt("BuildAgentRollbackSnackbarAutoDismissSeconds", 4)

return function(a1)
    -- Line: 17
    -- upvalues: Foundation (val), React (val), u20 (val), ReactRoblox (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useOverlay()
    local v2 = Foundation.Hooks.useTokens()
    local useEffect = React.useEffect
    local v3 = {a1.onClose}

    useEffect(
        function() -- Line: 21; upvalues: u20 (upval), a1 (val)
            local u4 = task.delay(u20, a1.onClose)
            return function() -- Line: 23; upvalues: u4 (val)
                task.cancel(u4)
            end
        end,
        v3
    )

    if v1 == nil then
        return nil
    end

    return ReactRoblox.createPortal(
        React.createElement(
            Foundation.Snackbar_DEPRECATED,
            {
                testId = "build-agent-rollback-snackbar",
                ZIndex = 999,
                AnchorPoint = Vector2.new(0.5, 1),
                onClose = a1.onClose,
                Position = UDim2.new(0.5, 0, 1, -v2.Padding.XLarge),
                title = a1.title,
            }
        ),
        v1
    )
end
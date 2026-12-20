-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SystemScrim.SystemScrim.SystemScrim
-- Decompile time: 5.01 ms

local Parent = script:FindFirstAncestor("SystemScrim").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

return function(a1) -- Line: 23; upvalues: SignalsReact (val), React (val); types: a1: table
    local u5 = SignalsReact.useSignalState(a1.store.autoDismiss)
    local v1 = {u5}
    local v2 = React.useCallback(
        function() -- Line: 26; upvalues: a1 (val), u5 (val)
            a1.store.backgroundScrimActivated:Fire()

            if u5 then
                a1.store.setVisibility(false)
            end
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(a1.store.visible)
    v1 = SignalsReact.useSignalBinding(a1.store.transparency)

    if not v3 then
        return nil
    end

    return (React.createElement(
        "TextButton",
        {
            Size = UDim2.fromScale(1, 1),
            Visible = true,
            BackgroundTransparency = v1,
            BackgroundColor3 = Color3.new(0, 0, 0),
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            [React.Event.Activated] = v2,
        }
    ))
end
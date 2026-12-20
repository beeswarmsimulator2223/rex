-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.MessageRowTypes
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local MessageRow = require(script.Parent.MessageRow)
local createRecyclableView = ViewRecycler.createRecyclableView
local v1 = {readiness = ViewRecycler.RecyclableViewReadiness.ReadyOnCommit}

return {
    MessageRowType = createRecyclableView(
        function(a1) -- Line: 14; upvalues: SignalsReact (val), React (val), MessageRow (val)
            local v1 = SignalsReact.useSignalState(a1.itemSignal)
            return React.createElement(
                MessageRow,
                {key = v1.stable_key, item = v1}
            )
        end,
        v1
    ),
    EndSpacerItem = ViewRecycler.createPinnedItem({
        key = "EndSpacer",
        value = {},
        itemType = ViewRecycler.createRecyclableView(function() -- Line: 22; upvalues: React (val)
            return React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 10)}
            )
        end),
    }),
}
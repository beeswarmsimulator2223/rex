-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.createSystemMenuButton
-- Decompile time: 1.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local Foundation = require(Parent.Foundation)
local TextButton = require(Parent.UIBlox).App.Button.TextButton
local FFlagAppChatDomLocatorFoundationMigration = require(AppChat.Flags.FFlagAppChatDomLocatorFoundationMigration)

return function(a1)
    -- Line: 14
    -- upvalues: ArgCheck (val), Roact (val), TextButton (val), FFlagAppChatDomLocatorFoundationMigration (val)
    -- upvalues: React (val), Foundation (val)
    local localizedStrings = a1.localizedStrings
    local isDisabled = a1.isDisabled
    local onActivated = a1.onActivated

    ArgCheck.isNotNil(localizedStrings, "props.localizedStrings")

    local v1 = Roact.createElement(
        TextButton,
        {
            text = localizedStrings.systemButtonText,
            isDisabled = isDisabled,
            onActivated = function() -- Line: 24; upvalues: isDisabled (val), onActivated (val), localizedStrings (val)
                if isDisabled then
                    return
                end

                if onActivated then
                    onActivated(localizedStrings)
                end
            end,
        }
    )

    if FFlagAppChatDomLocatorFoundationMigration and a1.testId then
        return React.createElement(
            Foundation.View,
            {tag = "auto-xy", testId = a1.testId},
            {button = v1}
        )
    end

    return v1
end
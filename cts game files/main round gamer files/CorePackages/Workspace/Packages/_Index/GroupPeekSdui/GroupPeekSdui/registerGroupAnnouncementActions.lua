-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.registerGroupAnnouncementActions
-- Decompile time: 0.95 ms

local GroupPeekSdui = script:FindFirstAncestor("GroupPeekSdui")
local Parent = GroupPeekSdui.Parent
local GroupPeekSduiConstants = require(GroupPeekSdui.GroupPeekSduiConstants)
local SharedFlags = require(Parent.SharedFlags)

return function()
    -- Line: 10
    -- upvalues: SharedFlags (val), Parent (val), GroupPeekSduiConstants (val), GroupPeekSdui (val)
    if SharedFlags.FFlagSduiCustomFormEnabled then
        ((require(Parent.CustomForms)).getSduiCustomFormVerticalRegistry()).registerVertical(
            GroupPeekSduiConstants.CUSTOM_FORM_VERTICAL,
            {
                submit = require(GroupPeekSdui.CustomForm.submitGroupCustomFormResponse),
                fetchResults = require(GroupPeekSdui.CustomForm.fetchGroupCustomFormResults),
            }
        )
    end

    if SharedFlags.FFlagSduiReactionsComponent then
        ((require(Parent.SduiSharedContent)).getSduiContentReactionVerticalRegistry()).registerVertical(
            GroupPeekSduiConstants.CONTENT_REACTION_VERTICAL,
            {toggle = require(GroupPeekSdui.Reactions.toggleAnnouncementReaction)}
        )
    end
end
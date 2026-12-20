-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.ClientCtaRegistry
-- Decompile time: 2.19 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local Foundation = require(Parent.Foundation)
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = Enums.ButtonTypes
local ClientCtaActions = Enums.ClientCtaActions
local v1 = {}
v1[ClientCtaActions.ViewProfile] = {
    buttonType = ButtonTypes.View,
    handlerKey = ButtonTypes.View,
    variant = ButtonVariant.Standard,
}
v1[ClientCtaActions.RequestFriendship] = {buttonType = ButtonTypes.Add, handlerKey = ButtonTypes.Add}
v1[ClientCtaActions.AcceptFriendRequest] = {buttonType = ButtonTypes.Accept, handlerKey = ButtonTypes.Accept}
v1[ClientCtaActions.DeclineFriendRequest] = {
    buttonType = ButtonTypes.Dismiss,
    handlerKey = ButtonTypes.Dismiss,
    icon = IconName.X,
}
v1[ClientCtaActions.PendingFriendRequest] = {isDisabled = true, buttonType = ButtonTypes.Pending}

return v1
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList
-- Decompile time: 2.33 ms

local installReducer = require(script.Rodux.installReducer)
local Deprecated = require(script.Deprecated)
local Enums = require(script.Common.Enums)
local Constants = require(script.Common.Constants)

require(script.Common.Types)

return {
    ["jest.config"] = script["jest.config"],
    RoduxKey = Constants.RODUX_KEY,
    DefaultPrimaryCtaMinWidth = Constants.DEFAULT_PRIMARY_CTA_MIN_WIDTH,
    DefaultPrimaryCtaMaxWidth = Constants.DEFAULT_PRIMARY_CTA_MAX_WIDTH,
    installReducer = installReducer,
    Components = Deprecated.Components,
    Enums = Enums,
    UserListHeader = require(script.Components).UserListHeader,
    UserListFooter = require(script.Components).UserListFooter,
    UserListLayoutAdaptor = require(script.Components).UserListLayoutAdaptor,
    UserRow = require(script.Components).UserRow,
    EntityRow = require(script.Components).EntityRow,
    VerticalUserList = require(script.Components).VerticalUserList,
    HorizontalUserList = require(script.Components).HorizontalUserList,
    ContactsContext = require(script.Context).ContactsContext,
}
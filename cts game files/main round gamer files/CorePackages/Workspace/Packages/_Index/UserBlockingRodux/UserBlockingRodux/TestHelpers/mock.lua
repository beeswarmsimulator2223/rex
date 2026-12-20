-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingRodux.UserBlockingRodux.TestHelpers.mock
-- Decompile time: 2.04 ms

local Parent = (script:FindFirstAncestor("UserBlockingRodux")).Parent
local Rodux = require(Parent.Rodux)

return {
    mockBlockUserById = "BLOCK_USER_BY_ID_SUCCEEDED_ACTION",
    mockUnblockUserById = "UNBLOCK_USER_BY_ID_SUCCEEDED_ACTION",
    mockIsBlockedById = "IS_BLOCKED_BY_ID_SUCCEEDED_ACTION",
    mockBlockUserByIdAction = Rodux.makeActionCreator(
        "BLOCK_USER_BY_ID_SUCCEEDED_ACTION",
        function(a1) -- Line: 6
            return {responseBody = {}, namedIds = {users = a1.userId}}
        end
    ),
    mockUnblockUserByIdAction = Rodux.makeActionCreator(
        "UNBLOCK_USER_BY_ID_SUCCEEDED_ACTION",
        function(a1) -- Line: 14
            return {responseBody = {}, namedIds = {users = a1.userId}}
        end
    ),
    mockIsBlockedByIdAction = Rodux.makeActionCreator(
        "IS_BLOCKED_BY_ID_SUCCEEDED_ACTION",
        function(a1) -- Line: 22
            return {responseBody = true, namedIds = {users = a1.userId}}
        end
    ),
}
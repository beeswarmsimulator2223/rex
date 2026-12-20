-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserRow.getRowSizeSpec
-- Decompile time: 2.21 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent

require(Parent.Foundation)

local Constants = require(UserList.Common.Constants)
local Enums = require(UserList.Common.Enums)

local function small(a1, a2) -- Line: 38; types: a2: boolean
    local v1 = {useSmallSubtitle = true, hideAvatar = false, iconOnlyPrimaryCta = false}
    local Size_1400 = if not a2 then a1.Size.Size_1000 else a1.Size.Size_1400
    v1.tileHeight = Size_1400
    v1.avatarSize = UDim2.fromOffset(a1.Size.Size_1000, a1.Size.Size_1000)
    v1.rowPadding = if not a2 then "Standard" else "TrimmedBottom"

    return v1
end

local u19 = {}

u19[Enums.RowSize.Medium] = function() -- Line: 27; upvalues: Constants (val)
    return {
        useSmallSubtitle = false,
        rowPadding = "Standard",
        hideAvatar = false,
        iconOnlyPrimaryCta = false,
        tileHeight = Constants.USER_ROW_HEIGHT,
    }
end

u19[Enums.RowSize.Small] = small

u19[Enums.RowSize.XSmall] = function(a1, a2) -- Line: 53; upvalues: small (val); types: a2: boolean
    local v1 = small(a1, a2)
    v1.hideAvatar = true
    v1.iconOnlyPrimaryCta = true

    return v1
end

local function compact(a1) -- Line: 62
    return {
        useSmallSubtitle = false,
        hideAvatar = false,
        iconOnlyPrimaryCta = false,
        avatarSize = UDim2.fromOffset(a1.Size.Size_1400, a1.Size.Size_1400),
    }
end

local u30 = table.freeze({useSmallSubtitle = false, hideAvatar = false, iconOnlyPrimaryCta = false})

return function(a1, a2, a3, a4) -- Line: 82; upvalues: Enums (val), u19 (val), u30 (val); types: a4: boolean
    if a2 == Enums.RowLayoutMode.Wide then
        return u19[a3 or Enums.RowSize.Medium](a1, a4)
    end

    if a2 == Enums.RowLayoutMode.Compact then
        return {
            useSmallSubtitle = false,
            hideAvatar = false,
            iconOnlyPrimaryCta = false,
            avatarSize = UDim2.fromOffset(a1.Size.Size_1400, a1.Size.Size_1400),
        }
    end

    return u30
end
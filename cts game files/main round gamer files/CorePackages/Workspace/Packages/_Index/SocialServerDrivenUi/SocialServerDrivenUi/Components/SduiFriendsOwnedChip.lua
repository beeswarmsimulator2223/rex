-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Components.SduiFriendsOwnedChip
-- Decompile time: 3.29 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local FriendsOwnedChip = (require(Parent.SocialProof)).Chips.FriendsOwnedChip
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local u19 = {Asset = "Asset", Bundle = "Bundle"}

local function readItemId(a1) -- Line: 34
    if typeof(a1) == "number" then
        return (tostring(a1))
    end

    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: u19 (val), React (val), SduiErrorType (val), FriendsOwnedChip (val)
    -- types: a1: table
    local itemId = a1.itemId
    local u13 = if typeof(itemId) ~= "number" then
        if typeof(itemId) ~= "string" then nil else if itemId == "" then nil else itemId
    else
        tostring(itemId)
    local itemType = a1.itemType
    local v1 = if not itemType then nil else u19[itemType]
    local u25 = false

    if u13 ~= nil then
        u25 = v1 ~= nil
    end

    local sduiContext = a1.sduiContext
    local v2 = {u25, sduiContext, itemType, u13}

    React.useEffect(
        function()
            -- Line: 51
            -- upvalues: u25 (val), sduiContext (val), SduiErrorType (upval), itemType (val), u13 (val)
            if u25 then
                return
            end

            sduiContext.dependencies.logger.reportError(
                SduiErrorType.InvalidProps,
                {
                    name = "FriendsOwnedChip",
                    message = ("Unsupported item: %* %*"):format(itemType, u13),
                },
                sduiContext.appPage
            )
        end,
        v2
    )

    if u13 ~= nil and v1 ~= nil then
        return React.createElement(
            FriendsOwnedChip,
            {fromProfile = false, itemId = u13, itemType = v1, layoutOrder = a1.layoutOrder}
        )
    end

    return nil
end)
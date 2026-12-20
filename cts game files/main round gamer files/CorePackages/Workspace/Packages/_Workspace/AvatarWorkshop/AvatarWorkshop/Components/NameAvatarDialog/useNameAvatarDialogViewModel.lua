-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.NameAvatarDialog.useNameAvatarDialogViewModel
-- Decompile time: 5.51 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local isOutfitNameValid = require(AvatarWorkshop.Utils.isOutfitNameValid)

require(script.Parent.NameAvatarDialogView)

local function validateName(a1) -- Line: 25; upvalues: isOutfitNameValid (val); types: a1: string
    local v1 = if not string.find(a1, "%S") then "" else string.match(a1, "^%s*(.*%S)")
    local v2 = false

    if a1 ~= "" then
        v2 = not isOutfitNameValid(v1)
    end

    local v3 = false

    if a1 ~= "" then
        v3 = not v2
    end

    return v1, v2, v3
end

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), React (val), isOutfitNameValid (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.Avatar.Title.NameAvatarOutfit",
        add = "Feature.Avatar.Label.Add",
        cancel = "CommonUI.Controls.Action.Cancel",
        invalidName = "Feature.Avatar.Message.InvalidName",
        defaultAvatarName = "Feature.AvatarWorkshop.Label.DefaultAvatarName",
    })
    local v2, u11 = React.useState(a1.defaultName or v1.defaultAvatarName)
    local u15 = React.useRef(v2)
    local v3 = if not string.find(v2, "%S") then "" else string.match(v2, "^%s*(.*%S)")
    local v4 = false

    if v2 ~= "" then
        v4 = not isOutfitNameValid(v3)
    end

    local v5 = false

    if v2 ~= "" then
        v5 = not v4
    end

    local v6 = v4
    local v7 = v5
    v3 = React.useCallback(
        function(a1) -- Line: 50; upvalues: u15 (val), u11 (val); types: a1: string
            u15.current = a1
            u11(a1)
        end,
        {}
    )
    local onConfirm = a1.onConfirm
    local v8 = {onConfirm}
    v5 = React.useCallback(
        function() -- Line: 56; upvalues: u15 (val), isOutfitNameValid (upval), onConfirm (val)
            local current = u15.current
            local v1 = if not string.find(current, "%S") then
                ""
            else
                string.match(current, "^%s*(.*%S)")
            local v2 = false

            if current ~= "" then
                v2 = not isOutfitNameValid(v1)
            end

            local v3 = false

            if current ~= "" then
                v3 = not v2
            end

            if v3 then
                onConfirm(v1)
            end
        end,
        v8
    )

    return {
        title = v1.title,
        addText = v1.add,
        cancelText = v1.cancel,
        name = v2,
        hasNameError = v6,
        nameHint = if not v6 then nil else v1.invalidName,
        canConfirm = v7,
        onNameChanged = v3,
        onConfirm = v5,
        onCancel = a1.onCancel,
    }
end
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadNavigationDialog.GamepadNavigationDialogShowCounter
-- Decompile time: 3.47 ms

local CorePackages = game:GetService("CorePackages")
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local VRService = (require(CorePackages.Workspace.Packages.MockableProxyServices)).VRService
local React = require(CorePackages.Packages.React)

require(CorePackages.Packages.UIBlox)

local GamepadNavigationDialog = require(script.Parent.GamepadNavigationDialog)
local TopBar = script:FindFirstAncestor("TopBar")
local FFlagGamepadNavigationDialogHideInVR = require(TopBar.Flags.FFlagGamepadNavigationDialogHideInVR)

React.PureComponent:extend("GamepadNavigationDialogShowCounter")

local function shouldShowBasedOnCountInAppStorage(a1, a2)
    -- Line: 25
    -- upvalues: AppStorageService (val), HttpService (val)
    local Item = AppStorageService:GetItem(a1)
    local Item_2 = AppStorageService:GetItem("UserId")
    local success, err = pcall(function() -- Line: 28; upvalues: HttpService (upval), Item (val)
        return HttpService:JSONDecode(Item)
    end)

    if not success or type(err) ~= "table" then
        err = {}
    end

    local v1 = err[Item_2]

    if type(v1) ~= "number" then
        v1 = 0
    end

    err[Item_2] = v1 + 1

    return v1 < a2, HttpService:JSONEncode(err)
end

local function GamepadNavigationDialogTextButton(a1)
    -- Line: 48
    -- upvalues: React (val), GamepadNavigationDialog (val)
    -- types: a1: table
    React.useEffect(
        function() -- Line: 49; upvalues: a1 (val)
            return a1.onCleanup
        end,
        {}
    )

    local createElement = React.createElement
    local v1 = {Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)}
    v1[React.Event.Activated] = a1.onDismissed

    return createElement(
        "TextButton",
        v1,
        {
            GamepadNavigationDialog = React.createElement(
                GamepadNavigationDialog,
                {
                    selectButtonDismissesGamepadNavigationDialog = a1.selectButtonDismissesGamepadNavigationDialog,
                    onDismissed = a1.onDismissed,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 67
    -- upvalues: FFlagGamepadNavigationDialogHideInVR (val), VRService (val), shouldShowBasedOnCountInAppStorage (val)
    -- upvalues: React (val), GamepadNavigationDialogTextButton (val), AppStorageService (val)
    -- types: a1: table
    if a1.isGamepadNavigationDialogEnabled and a1.isGamepadNavigationDialogOpen then
        if FFlagGamepadNavigationDialogHideInVR and VRService ~= nil and VRService.VREnabled then
            return nil
        end

        local v1, u13 = shouldShowBasedOnCountInAppStorage(a1.appStorageKey, a1.maxShownCount)

        if not v1 then
            return nil
        end

        return React.createElement(
            GamepadNavigationDialogTextButton,
            {
                selectButtonDismissesGamepadNavigationDialog = a1.selectButtonDismissesGamepadNavigationDialog,
                onDismissed = function() -- Line: 84; upvalues: a1 (val)
                    a1.SetGamepadNavigationDialogOpen(false)
                end,
                onCleanup = function() -- Line: 87; upvalues: AppStorageService (upval), a1 (val), u13 (val)
                    AppStorageService:SetItem(a1.appStorageKey, u13)
                    AppStorageService:Flush()
                end,
            }
        )
    end

    return nil
end
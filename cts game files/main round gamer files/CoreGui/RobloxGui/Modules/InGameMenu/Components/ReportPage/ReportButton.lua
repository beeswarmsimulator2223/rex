-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.ReportButton
-- Decompile time: 2.77 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local Assets = require(Parent.Resources.Assets)
local OpenReportDialog = require(Parent.Actions.OpenReportDialog)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Image = Foundation.Image
local u68 = t.strictInterface({
    userId = t.optional(t.integer),
    userName = t.optional(t.string),
    LayoutOrder = t.integer,
    dispatchOpenReportDialog = t.callback,
})

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 78; upvalues: OpenReportDialog (val)
        return {
            dispatchOpenReportDialog = function(a1_2, a2) -- Line: 80; upvalues: a1 (val), OpenReportDialog (upval)
                a1(OpenReportDialog(a1_2, a2))
            end,
        }
    end
)(function(a1)
    -- Line: 37
    -- upvalues: GlobalConfig (val), u68 (val), withCursorMigration (val), FFlagCoreUiMigrateUIBloxToFoundation (val)
    -- upvalues: Roact (val), Image (val), Assets (val), CursorType (val), ImageSetButton (val)
    if GlobalConfig.propValidation then
        assert((u68(a1)))
    end

    return withCursorMigration(function(a1_2)
        -- Line: 42
        -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), Image (upval), Assets (upval)
        -- upvalues: a1 (val), CursorType (upval), ImageSetButton (upval)
        if FFlagCoreUiMigrateUIBloxToFoundation then
            return Roact.createElement(
                Image,
                {
                    Image = Assets.Images.ReportIcon,
                    Size = UDim2.new(0, 36, 0, 36),
                    backgroundStyle = {Transparency = 1},
                    imageStyle = {Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255)},
                    LayoutOrder = a1.LayoutOrder,
                    selection = {
                        Selectable = false,
                        SelectionImageObject = a1_2(CursorType.RoundedRectNoInset),
                    },
                    onActivated = function() -- Line: 57; upvalues: a1 (upval)
                        a1.dispatchOpenReportDialog(a1.userId, a1.userName)
                    end,
                }
            )
        end

        local createElement_2 = Roact.createElement
        local v1 = ImageSetButton
        local v2 = {
            Selectable = false,
            Image = Assets.Images.ReportIcon,
            Size = UDim2.new(0, 36, 0, 36),
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
            LayoutOrder = a1.LayoutOrder,
            SelectionImageObject = a1_2(CursorType.RoundedRectNoInset),
        }

        v2[Roact.Event.Activated] = function() -- Line: 70; upvalues: a1 (upval)
            a1.dispatchOpenReportDialog(a1.userId, a1.userName)
        end

        return createElement_2(v1, v2)
    end)
end)
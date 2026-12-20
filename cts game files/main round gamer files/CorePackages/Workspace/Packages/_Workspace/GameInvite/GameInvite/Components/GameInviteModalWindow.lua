-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteModalWindow
-- Decompile time: 7.55 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Context = GameInvite.Context
local Parent = GameInvite.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local SharedFlags = require(Parent.SharedFlags)
local FFlagGameInviteModalUnlockMouse = SharedFlags.FFlagGameInviteModalUnlockMouse
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local GameInviteModalLayoutContext = require(Context.GameInviteModalLayoutContext)
local GameInviteModalManager = require(GameInvite.GameInviteModalManager)
local useInviteFriendsAreaBesideSideSheet = require(GameInvite.utils.useInviteFriendsAreaBesideSideSheet)
local useStyle = UIBlox.Core.Style.useStyle
local ImageSet = UIBlox.Core.ImageSet
local Images = UIBlox.App.ImageSet.Images
local u41 = Rect.new(8, 8, 9, 9)

return function(a1)
    -- Line: 29
    -- upvalues: useStyle (val), React (val), GameInviteModalLayoutContext (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: useInviteFriendsAreaBesideSideSheet (val), ImageSet (val), Images (val), u41 (val)
    -- upvalues: FFlagGameInviteModalUnlockMouse (val), GameInviteModalManager (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useStyle()
    local Theme = v4.Theme
    local v5 = React.useContext(GameInviteModalLayoutContext)
    local isFullWidth = v5.isFullWidth
    local isFullHeight = v5.isFullHeight
    local modalSize = v5.modalSize
    local v6 = if not FFlagKeepSideSheetOpenBesideMenu then nil else useInviteFriendsAreaBesideSideSheet()

    if v6 and not a1.isSpatialPanel then
        return React.createElement(
            ImageSet.ImageSetButton,
            {
                Name = "GameInviteBesideSideSheet",
                Selectable = false,
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Active = false,
                Modal = false,
                ZIndex = 0,
                Size = UDim2.fromOffset(v6.size.X, v6.size.Y),
                Position = UDim2.fromOffset(v6.position.X, v6.position.Y),
                AnchorPoint = Vector2.zero,
            },
            {
                GameInviteModalContainer = React.createElement(
                    ImageSet.ImageSetButton,
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        ClipsDescendants = true,
                        Selectable = false,
                        Position = UDim2.fromScale(0, 0),
                        Size = UDim2.fromScale(1, 1),
                        AnchorPoint = Vector2.zero,
                        Image = Images["component_assets/circle_17"],
                        ImageColor3 = Theme.BackgroundDefault.Color,
                        ImageTransparency = Theme.BackgroundDefault.Transparency,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = u41,
                    },
                    a1.children
                ),
            }
        )
    end

    if isFullWidth then
        v1 = Vector2.new(0.5, 1)
        v2 = "component_assets/bullet_17"
        v3 = UDim2.new(0.5, 0, 1, 0)
    elseif not isFullHeight then
        v1 = Vector2.new(0.5, 0.5)
        v2 = "component_assets/circle_17"
        v3 = UDim2.new(0.5, 0, 0.5, 0)
    else
        v1 = Vector2.new(0.5, 1)
        v2 = "component_assets/bullet_17"
        v3 = UDim2.new(0.5, 0, 1, 0)
    end

    local createElement_3 = React.createElement
    local ImageSetButton_3 = ImageSet.ImageSetButton
    local v7 = {
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = v4.Theme.Overlay.Color,
        Transparency = v4.Theme.Overlay.Transparency,
        AutoButtonColor = false,
        Modal = if not FFlagGameInviteModalUnlockMouse then nil else true,
        ZIndex = 0,
    }

    v7[React.Event.Activated] = function() -- Line: 94; upvalues: GameInviteModalManager (upval)
        GameInviteModalManager:closeModal()
    end

    return createElement_3(
        ImageSetButton_3,
        v7,
        {
            GameInviteModalContainer = React.createElement(
                ImageSet.ImageSetButton,
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ClipsDescendants = true,
                    Selectable = false,
                    Position = v3,
                    Size = modalSize,
                    AnchorPoint = v1,
                    Image = Images[v2],
                    ImageColor3 = Theme.BackgroundDefault.Color,
                    ImageTransparency = Theme.BackgroundDefault.Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = u41,
                },
                a1.children
            ),
        }
    )
end
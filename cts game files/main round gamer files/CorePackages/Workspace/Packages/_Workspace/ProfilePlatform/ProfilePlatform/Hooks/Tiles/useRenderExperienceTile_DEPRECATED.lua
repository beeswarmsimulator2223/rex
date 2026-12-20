-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.Tiles.useRenderExperienceTile_DEPRECATED
-- Decompile time: 5.42 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local UIBlox = require(Parent.UIBlox)
local ExperienceTileV3 = UIBlox.App.Tile.ExperienceTileV3
local useStyle = UIBlox.Core.Style.useStyle
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants

require(ProfilePlatform.Common.Types)

local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: useDispatch (val), useNavigation (val), useStyle (val), React (val), OpenGameDetails (val)
    -- upvalues: Constants (val), getRbxthumbWithTypeSizeAndOptions (val), ExperienceTileV3 (val)
    -- types: a1: string?, a2: function?, a3: table?
    local u4 = useDispatch()
    local u6 = useNavigation()
    local u8 = useStyle()
    local u9 = a1 or "ProfileExperienceTile_"

    return (React.useCallback(
        function(a1, a2_2, a3, a4)
            -- Line: 44
            -- upvalues: a2 (val), u4 (val), OpenGameDetails (upval), u6 (val), Constants (upval)
            -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), React (upval), ExperienceTileV3 (upval), u8 (val)
            -- upvalues: u9 (ref)
            -- types: a2_2: number, a4: number?
            local GameIcon = Constants.RbxthumbTypes.GameIcon
            local v1 = getRbxthumbWithTypeSizeAndOptions(a1.experienceId, GameIcon, 150)

            return (React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = a2_2,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    Tile = React.createElement(
                        ExperienceTileV3,
                        {
                            contextTextLineCount = 1,
                            hasBackground = false,
                            isHoverEnabled = false,
                            hasOutline = false,
                            experienceName = a1.name,
                            thumbnail = v1,
                            onActivated = function()
                                -- Line: 45
                                -- upvalues: a2 (upval), a1 (val), a2_2 (val), a4 (val), u4 (upval)
                                -- upvalues: OpenGameDetails (upval), u6 (upval)
                                if a2 then
                                    a2(a1, a2_2, a4)
                                end

                                u4(
                                    OpenGameDetails(
                                        a1.experienceId,
                                        u6,
                                        {mountAsFullView = false, showBackButton = true}
                                    )
                                )
                            end,
                            styleProps = {
                                bottomContentPadding = {
                                    Left = 0,
                                    Right = 0,
                                    Top = u8.Tokens.Padding.Small,
                                    Bottom = u8.Tokens.Padding.Small,
                                },
                            },
                        }
                    ),
                }
            )), (("%*%*_"):format(u9, a1.experienceId))
        end,
        {u4, u6, u8.Tokens.Padding.Small, a2, u9}
    ))
end
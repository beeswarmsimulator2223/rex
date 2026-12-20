-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.BaseComponents.Tiles.ExperienceTile
-- Decompile time: 6.64 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ExperienceTileV3 = UIBlox.App.Tile.ExperienceTileV3
local useStyle = UIBlox.Core.Style.useStyle
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local GameStats = (require(Parent.GameTile)).GameStats
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagProfilePlatformEnableExperiencesFooter = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableExperiencesFooter)
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue

require(ProfilePlatform.Common.Types)

local useSetupImpressionsTileTagging = require(ProfilePlatform.Hooks.useSetupImpressionsTileTagging)
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local u56 = {}

return function(a1)
    -- Line: 41
    -- upvalues: useStyle (val), React (val), useSetupImpressionsTileTagging (val), Constants (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), FFlagProfilePlatformEnableExperiencesFooter (val)
    -- upvalues: useSelector (val), getDeepValue (val), u56 (val), ExperienceTileV3 (val), GameStats (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = React.useRef(nil)

    useSetupImpressionsTileTagging(v2, a1.impressionsTag, a1.index)

    local v3 = getRbxthumbWithTypeSizeAndOptions(a1.item.experienceId, Constants.RbxthumbTypes.GameIcon, 150)
    local v4 = nil
    local showFooter = a1.showFooter and FFlagProfilePlatformEnableExperiencesFooter

    if showFooter then
        v4 = (useSelector(function(a1) -- Line: 53; upvalues: getDeepValue (upval), u56 (upval)
            return getDeepValue(a1, "GameVotes") or u56
        end))[a1.item.experienceId]
    end

    local createElement = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        LayoutOrder = a1.index,
        Size = UDim2.new(1, 0, 1, 0),
        ref = v2,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        contextTextLineCount = 1,
        hasBackground = false,
        isHoverEnabled = false,
        hasOutline = false,
        experienceName = a1.item.name,
        thumbnail = v3,
        onActivated = a1.onActivated,
    }
    local v8 = {
        bottomContentPadding = {
            Left = 0,
            Right = 0,
            Top = v1.Tokens.Padding.Small,
            Bottom = v1.Tokens.Padding.Small,
        },
    }
    v7.styleProps = v8

    if not showFooter then
        v8 = nil
    else
        local createElement_3 = React.createElement
        local v9 = {isGridTile = true}
        local v10 = {totalUpVotes = v4 and v4.upVotes or 0}
        v10.totalDownVotes = v4 and v4.downVotes or 0
        v10.playerCount = a1.item.playing
        v9.stats = v10
        v8 = createElement_3(GameStats, v9)
    end

    v7.footer = v8
    v7.footerHeight = if not showFooter then nil else 32
    v6.Tile = createElement_2(ExperienceTileV3, v7)

    return createElement("Frame", v5, v6)
end
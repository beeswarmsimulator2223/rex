-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.Navigators.SkinColorChipsNavigator
-- Decompile time: 2.60 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Screens = require(AvatarWorkshop.Navigation.Screens)
local ChipsNavigatorView = require(AvatarWorkshop.Navigation.NavigatorViews.ChipsNavigatorView)
local SkinColorPage = require(AvatarWorkshop.Components.SkinColor.SkinColorPage)
local BodyPartColors = require(AvatarWorkshop.Utils.BodyPartColors)
local createPagesNavigator = require(script.Parent.createPagesNavigator)
local SkinColor = Screens.SkinColor

local function createSkinColorRoute(a1, a2) -- Line: 16; upvalues: SkinColorPage (val); types: a1: string, a2: table
    return {[a1] = {screen = SkinColorPage, params = {bodyParts = a2}}}
end

return createPagesNavigator(
    ChipsNavigatorView,
    {
        createSkinColorRoute(SkinColor.All, BodyPartColors.BODY_PARTS),
        createSkinColorRoute(
            SkinColor.Head,
            {Enum.BodyPart.Head}
        ),
        createSkinColorRoute(
            SkinColor.Torso,
            {Enum.BodyPart.Torso}
        ),
        createSkinColorRoute(
            SkinColor.LeftArm,
            {Enum.BodyPart.LeftArm}
        ),
        createSkinColorRoute(
            SkinColor.RightArm,
            {Enum.BodyPart.RightArm}
        ),
        createSkinColorRoute(
            SkinColor.LeftLeg,
            {Enum.BodyPart.LeftLeg}
        ),
        (createSkinColorRoute(
            SkinColor.RightLeg,
            {Enum.BodyPart.RightLeg}
        )),
    }
)
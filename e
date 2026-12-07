
--==================================================
-- SUPER GOD PANEL - LOADING POPUP
-- TOP-LEFT IMAGE + ADJUSTED TITLE
--==================================================

--==================================================
-- CONFIGURATION
--==================================================

local Config = {

    -- GUI SETTINGS
    GuiName = "SuperGodLoadingPopup",
    DisplayOrder = 999999,
    ZIndex = 10,

    -- IMAGE
    ImageId = "rbxassetid://84890215785859",
    ImageSize = 42,
    ImagePadding = 10,

    -- TEXT
    MainTextPrefix = "Loaded On ",
    HighlightText = "SUPER GOD",
    MainTextSuffix = " Panel",
    SubtitleText = "Made By TeaVR / Webpacks / OpenAI",

    -- POSITION AND SIZE
    Position = UDim2.new(0.5, 0, 0.12, 0),
    AnchorPoint = Vector2.new(0.5, 0),
    Size = UDim2.new(0, 340, 0, 85),

    -- DISPLAY TIME
    DisplayTime = 10,

    -- SLIDE ANIMATION
    SlideInDuration = 1.3,
    SlideOutDuration = 8,
    EasingStyle = Enum.EasingStyle.Quart,
    EasingDirection = Enum.EasingDirection.Out,

    -- SOUND SETTINGS
    SoundEnabled = true,
    SoundId = "rbxassetid://83811923293876",
    SoundVolume = 100,
    SoundPlaybackSpeed = 1,
    SoundLooped = false,

    -- COLORS
    BackgroundColor = Color3.fromRGB(18, 18, 23),
    BackgroundTransparency = 0.05,

    BorderColor = Color3.fromRGB(90, 75, 50),
    BorderTransparency = 0.2,

    MainTextColor = Color3.fromRGB(245, 245, 245),

    GoldColor = Color3.fromRGB(255, 215, 130),
    GoldShineColor = Color3.fromRGB(255, 255, 230),

    -- RAINBOW SETTINGS
    RainbowSpeed = 0.12,
    RainbowSaturation = 0.8,
    RainbowBrightness = 1,

    -- FONTS
    MainFont = Enum.Font.GothamBold,
    SubtitleFont = Enum.Font.Michroma,
    HighlightFont = Enum.Font.Michroma,

    -- TEXT SIZES
    MainTextSize = 19,
    SubtitleTextSize = 12,

    -- CORNERS AND SHADOW
    CornerRadius = UDim.new(0, 10),
    ShadowTransparency = 0.55,
    ShadowOffset = Vector2.new(0, 5),

    -- GOLD SHINE SPEED
    GoldShineDuration = 2.5,
}

--==================================================
-- SERVICES
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--==================================================
-- REMOVE OLD GUI
--==================================================

local oldGui = playerGui:FindFirstChild(Config.GuiName)

if oldGui then
    oldGui:Destroy()
end

--==================================================
-- SCREEN GUI
--==================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = Config.GuiName
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = Config.DisplayOrder
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = playerGui

--==================================================
-- SOUND
--==================================================

local PopupSound

if Config.SoundEnabled then
    PopupSound = Instance.new("Sound")
    PopupSound.Name = "PopupSound"
    PopupSound.SoundId = Config.SoundId
    PopupSound.Volume = Config.SoundVolume
    PopupSound.PlaybackSpeed = Config.SoundPlaybackSpeed
    PopupSound.Looped = Config.SoundLooped
    PopupSound.Parent = ScreenGui
end

--==================================================
-- MAIN FRAME
--==================================================

local Frame = Instance.new("Frame")
Frame.Name = "Popup"
Frame.AnchorPoint = Config.AnchorPoint
Frame.Position = Config.Position
Frame.Size = Config.Size
Frame.BackgroundColor3 = Config.BackgroundColor
Frame.BackgroundTransparency = Config.BackgroundTransparency
Frame.BorderSizePixel = 0
Frame.ZIndex = Config.ZIndex
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = Config.CornerRadius
Corner.Parent = Frame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Config.BorderColor
Stroke.Transparency = Config.BorderTransparency
Stroke.Thickness = 1
Stroke.Parent = Frame

--==================================================
-- SHADOW
--==================================================

local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.new(0, 0, 0)
Shadow.ImageTransparency = Config.ShadowTransparency
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.Size = UDim2.new(1, 35, 1, 35)
Shadow.Position = UDim2.new(0, -17, 0, -17) + UDim2.fromOffset(
    Config.ShadowOffset.X,
    Config.ShadowOffset.Y
)
Shadow.ZIndex = Config.ZIndex - 1
Shadow.Parent = Frame

--==================================================
-- TOP-LEFT IMAGE
--==================================================

local CornerImage = Instance.new("ImageLabel")
CornerImage.Name = "TopLeftImage"
CornerImage.BackgroundTransparency = 1
CornerImage.Image = Config.ImageId
CornerImage.Size = UDim2.new(0, Config.ImageSize, 0, Config.ImageSize)
CornerImage.Position = UDim2.new(0, Config.ImagePadding, 0, Config.ImagePadding)
CornerImage.ScaleType = Enum.ScaleType.Fit
CornerImage.ZIndex = Config.ZIndex + 5
CornerImage.Parent = Frame

--==================================================
-- TITLE CONTAINER
--==================================================

local TitleContainer = Instance.new("Frame")
TitleContainer.Name = "TitleContainer"
TitleContainer.BackgroundTransparency = 1

-- Shift title right to make room for the image
TitleContainer.Size = UDim2.new(1, -65, 0, 30)
TitleContainer.Position = UDim2.new(0, 58, 0, 13)

TitleContainer.ZIndex = Config.ZIndex + 1
TitleContainer.Parent = Frame

local TitleLayout = Instance.new("UIListLayout")
TitleLayout.FillDirection = Enum.FillDirection.Horizontal
TitleLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TitleLayout.VerticalAlignment = Enum.VerticalAlignment.Center
TitleLayout.SortOrder = Enum.SortOrder.LayoutOrder
TitleLayout.Parent = TitleContainer

--==================================================
-- TITLE LABEL CREATOR
--==================================================

local function CreateTitleLabel(name, text, color, order)
    local label = Instance.new("TextLabel")

    label.Name = name
    label.BackgroundTransparency = 1
    label.AutomaticSize = Enum.AutomaticSize.X
    label.Size = UDim2.new(0, 0, 1, 0)
    label.Text = text
    label.TextColor3 = color
    label.TextSize = Config.MainTextSize
    label.Font = Config.MainFont
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.TextYAlignment = Enum.TextYAlignment.Center
    label.TextStrokeTransparency = 1
    label.LayoutOrder = order
    label.ZIndex = Config.ZIndex + 2
    label.Parent = TitleContainer

    return label
end

--==================================================
-- TITLE TEXT
--==================================================

local PrefixLabel = CreateTitleLabel(
    "Prefix",
    Config.MainTextPrefix,
    Config.MainTextColor,
    1
)

local HighlightLabel = CreateTitleLabel(
    "Highlight",
    Config.HighlightText,
    Config.GoldColor,
    2
)
HighlightLabel.Font = Config.HighlightFont

local SuffixLabel = CreateTitleLabel(
    "Suffix",
    Config.MainTextSuffix,
    Config.MainTextColor,
    3
)

--==================================================
-- GOLD SHINE EFFECT
--==================================================

local GoldGradient = Instance.new("UIGradient")
GoldGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Config.GoldColor),
    ColorSequenceKeypoint.new(0.45, Config.GoldColor),
    ColorSequenceKeypoint.new(0.5, Config.GoldShineColor),
    ColorSequenceKeypoint.new(0.55, Config.GoldColor),
    ColorSequenceKeypoint.new(1, Config.GoldColor),
})

GoldGradient.Offset = Vector2.new(-1, 0)
GoldGradient.Parent = HighlightLabel

--==================================================
-- SUBTITLE
--==================================================

local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.BackgroundTransparency = 1
Subtitle.Size = UDim2.new(1, -20, 0, 25)
Subtitle.Position = UDim2.new(0, 10, 0, 46)
Subtitle.Text = Config.SubtitleText
Subtitle.TextColor3 = Color3.new(1, 1, 1)
Subtitle.TextSize = Config.SubtitleTextSize
Subtitle.Font = Config.SubtitleFont
Subtitle.TextXAlignment = Enum.TextXAlignment.Center
Subtitle.TextYAlignment = Enum.TextYAlignment.Center
Subtitle.ZIndex = Config.ZIndex + 2
Subtitle.Parent = Frame

--==================================================
-- ANIMATION SETUP
--==================================================

local TargetPosition = Config.Position

local HiddenPosition = UDim2.new(
    TargetPosition.X.Scale,
    TargetPosition.X.Offset,
    -0.3,
    -Config.Size.Y.Offset - 20
)

Frame.Position = HiddenPosition

--==================================================
-- SLIDE IN
--==================================================

local SlideIn = TweenService:Create(
    Frame,
    TweenInfo.new(
        Config.SlideInDuration,
        Config.EasingStyle,
        Config.EasingDirection
    ),
    {
        Position = TargetPosition
    }
)

--==================================================
-- SLIDE OUT
--==================================================

local SlideOut = TweenService:Create(
    Frame,
    TweenInfo.new(
        Config.SlideOutDuration,
        Config.EasingStyle,
        Config.EasingDirection
    ),
    {
        Position = HiddenPosition
    }
)

--==================================================
-- ANIMATION LOOPS
--==================================================

local connections = {}

-- Rainbow subtitle
connections[#connections + 1] = RunService.RenderStepped:Connect(function()
    local hue = (os.clock() * Config.RainbowSpeed) % 1

    Subtitle.TextColor3 = Color3.fromHSV(
        hue,
        Config.RainbowSaturation,
        Config.RainbowBrightness
    )
end)

-- Gold shine
local function StartGoldShine()
    task.spawn(function()
        while ScreenGui.Parent do
            GoldGradient.Offset = Vector2.new(-1, 0)

            local tween = TweenService:Create(
                GoldGradient,
                TweenInfo.new(
                    Config.GoldShineDuration,
                    Enum.EasingStyle.Linear,
                    Enum.EasingDirection.InOut
                ),
                {
                    Offset = Vector2.new(1, 0)
                }
            )

            tween:Play()
            tween.Completed:Wait()

            task.wait(0.3)
        end
    end)
end

StartGoldShine()

--==================================================
-- PLAY POPUP
--==================================================

if PopupSound then
    PopupSound:Play()
end

SlideIn:Play()
SlideIn.Completed:Wait()

task.wait(Config.DisplayTime)

SlideOut:Play()
SlideOut.Completed:Wait()

--==================================================
-- CLEANUP
--==================================================

for _, connection in ipairs(connections) do
    connection:Disconnect()
end

ScreenGui:Destroy()

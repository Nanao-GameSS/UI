--==============================================================
-- Nanao Game Store | UI sample
-- Tampilan navy sederhana dengan aksen biru.
-- Jalankan sebagai LocalScript atau client-side executor.
--==============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    return
end

-- Bersihkan UI versi sebelumnya.
local GUIParent = LocalPlayer:WaitForChild("PlayerGui")
pcall(function()
    if typeof(gethui) == "function" then
        local customParent = gethui()
        if customParent then GUIParent = customParent end
    end
end)

for _, child in ipairs(GUIParent:GetChildren()) do
    if child.Name == "NanaoStoreUI" then
        child:Destroy()
    end
end

-- Palet warna diambil dari nuansa gambar referensi.
local C = {
    Navy       = Color3.fromRGB(7, 13, 28),
    Deep       = Color3.fromRGB(10, 20, 40),
    Surface    = Color3.fromRGB(15, 29, 51),
    Surface2   = Color3.fromRGB(21, 41, 68),
    Blue       = Color3.fromRGB(24, 91, 164),
    BlueLight  = Color3.fromRGB(43, 119, 190),
    Cyan       = Color3.fromRGB(105, 170, 220),
    White      = Color3.fromRGB(239, 243, 250),
    Soft       = Color3.fromRGB(177, 190, 207),
    Muted      = Color3.fromRGB(119, 137, 160),
    Stroke     = Color3.fromRGB(43, 62, 87),
    Green      = Color3.fromRGB(112, 183, 145),
}

local animationsEnabled = true

local function tween(object, duration, properties, style, direction)
    if not object or not object.Parent then
        return nil
    end
    if not animationsEnabled then
        for property, value in pairs(properties) do
            object[property] = value
        end
        return nil
    end
    local info = TweenInfo.new(
        duration or 0.2,
        style or Enum.EasingStyle.Quart,
        direction or Enum.EasingDirection.Out
    )
    local animation = TweenService:Create(object, info, properties)
    animation:Play()
    return animation
end

local function corner(object, radius)
    local item = Instance.new("UICorner")
    item.CornerRadius = UDim.new(0, radius or 10)
    item.Parent = object
    return item
end

local function stroke(object, color, transparency, thickness)
    local item = Instance.new("UIStroke")
    item.Color = color or C.Stroke
    item.Transparency = transparency or 0
    item.Thickness = thickness or 1
    item.Parent = object
    return item
end


local function label(parent, text, size, color, font, position, dimensions)
    local item = Instance.new("TextLabel")
    item.BackgroundTransparency = 1
    item.Text = text or ""
    item.TextSize = size or 14
    item.TextColor3 = color or C.White
    item.TextStrokeTransparency = 1
    item.Font = font or Enum.Font.SourceSansSemibold
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.TextYAlignment = Enum.TextYAlignment.Center
    item.Position = position or UDim2.new()
    item.Size = dimensions or UDim2.new(1, 0, 0, 22)
    item.Parent = parent
    return item
end

local function makeCard(parent, height)
    local card = Instance.new("Frame")
    card.Name = "Card"
    card.Size = UDim2.new(1, -4, 0, height)
    card.BackgroundColor3 = C.Surface
    card.BorderSizePixel = 0
    card.Parent = parent
    corner(card, 14)
    local line = stroke(card, C.Stroke, 0.68, 1)
    return card, line
end

local function makePage(parent, pageName, titleText, subtitleText)
    local page = Instance.new("Frame")
    page.Name = pageName .. "Page"
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = parent

    local scroll = Instance.new("ScrollingFrame")
    scroll.Name = "Content"
    scroll.Size = UDim2.fromScale(1, 1)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = C.Muted
    scroll.CanvasSize = UDim2.new()
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ScrollingDirection = Enum.ScrollingDirection.Y
    scroll.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 13)
    padding.PaddingBottom = UDim.new(0, 16)
    padding.PaddingLeft = UDim.new(0, 16)
    padding.PaddingRight = UDim.new(0, 13)
    padding.Parent = scroll

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = scroll

    local heading = label(scroll, titleText, 19, C.White, Enum.Font.SourceSansBold, nil, UDim2.new(1, -6, 0, 26))
    heading.LayoutOrder = 1
    local subtitle = label(scroll, subtitleText, 11, C.Soft, Enum.Font.SourceSans, nil, UDim2.new(1, -6, 0, 22))
    subtitle.TextSize = 11
    subtitle.LayoutOrder = 2

    return page, scroll
end

-- Root GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NanaoStoreUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 50
ScreenGui.Parent = GUIParent

local Window = Instance.new("Frame")
Window.Name = "MainWindow"
Window.AnchorPoint = Vector2.new(0.5, 0.5)
Window.Position = UDim2.fromScale(0.5, 0.5)
Window.Size = UDim2.fromOffset(600, 420)
Window.BackgroundColor3 = C.Navy
Window.BorderSizePixel = 0
Window.ClipsDescendants = true
Window.Parent = ScreenGui
corner(Window, 20)
stroke(Window, C.Stroke, 0.35, 1)

local WindowScale = Instance.new("UIScale")
WindowScale.Scale = 1
WindowScale.Parent = Window

-- Skala yang sedang benar-benar diterapkan pada jendela.
local appliedScale = 1

-- Bayangan ukuran: tampil tepat di atas posisi menu saat slider sedang digeser.
local PreviewGhost = Instance.new("Frame")
PreviewGhost.Name = "ScalePreviewGhost"
PreviewGhost.AnchorPoint = Window.AnchorPoint
PreviewGhost.Position = Window.Position
PreviewGhost.Size = UDim2.fromOffset(600, 420)
PreviewGhost.BackgroundColor3 = C.BlueLight
PreviewGhost.BackgroundTransparency = 0.92
PreviewGhost.BorderSizePixel = 0
PreviewGhost.Visible = false
PreviewGhost.Active = false
PreviewGhost.Selectable = false
PreviewGhost.ZIndex = 100
PreviewGhost.Parent = ScreenGui
corner(PreviewGhost, 16)
stroke(PreviewGhost, C.Cyan, 0.18, 2)

local PreviewCaption = Instance.new("TextLabel")
PreviewCaption.Name = "PreviewCaption"
PreviewCaption.AnchorPoint = Vector2.new(0.5, 1)
PreviewCaption.Position = UDim2.new(0.5, 0, 0, -8)
PreviewCaption.Size = UDim2.fromOffset(112, 22)
PreviewCaption.BackgroundColor3 = C.Deep
PreviewCaption.BackgroundTransparency = 0.05
PreviewCaption.BorderSizePixel = 0
PreviewCaption.Text = "Pratinjau 100%"
PreviewCaption.TextColor3 = C.White
PreviewCaption.TextSize = 10
PreviewCaption.Font = Enum.Font.SourceSansSemibold
PreviewCaption.ZIndex = 101
PreviewCaption.Parent = PreviewGhost
corner(PreviewCaption, 9)
stroke(PreviewCaption, C.Stroke, 0.3, 1)

-- Tombol pulihkan yang muncul di sisi kiri layar ketika menu diminimalkan.
local RestoreButton = Instance.new("TextButton")
RestoreButton.Name = "NanaoRestoreButton"
RestoreButton.AnchorPoint = Vector2.new(0.5, 0.5)
RestoreButton.Position = UDim2.new(0, -60, 0.5, 0)
RestoreButton.Size = UDim2.fromOffset(46, 46)
RestoreButton.BackgroundColor3 = C.Deep
RestoreButton.BackgroundTransparency = 1
RestoreButton.BorderSizePixel = 0
RestoreButton.Text = "N"
RestoreButton.TextColor3 = C.White
RestoreButton.TextTransparency = 1
RestoreButton.TextSize = 23
RestoreButton.Font = Enum.Font.SourceSansBold
RestoreButton.AutoButtonColor = false
RestoreButton.Visible = false
RestoreButton.ZIndex = 120
RestoreButton.Parent = ScreenGui
corner(RestoreButton, 14)
local RestoreOutline = stroke(RestoreButton, C.Stroke, 1, 1)
local RestoreScale = Instance.new("UIScale")
RestoreScale.Scale = 0.82
RestoreScale.Parent = RestoreButton
RestoreButton.MouseEnter:Connect(function()
    tween(RestoreButton, 0.14, {BackgroundColor3 = C.Surface2})
    tween(RestoreScale, 0.14, {Scale = 1.06})
    tween(RestoreOutline, 0.14, {Transparency = 0.2})
end)
RestoreButton.MouseLeave:Connect(function()
    tween(RestoreButton, 0.14, {BackgroundColor3 = C.Deep})
    tween(RestoreScale, 0.14, {Scale = 1})
    tween(RestoreOutline, 0.14, {Transparency = 0.45})
end)

-- Ikon N: klik singkat untuk membuka, tahan lalu geser untuk memindahkan.
-- Drag memakai delta dari titik tekan awal, bukan memindahkan popup ke posisi pointer.
local restoreShownPosition = UDim2.new(0, 37, 0.5, 0)
local restorePressInput = nil
local restorePressPosition = nil
local restoreStartPosition = nil
local restoreButtonStart = nil
local restoreDragging = false
local restoreDragStarted = false

local function getPointerPosition(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.MouseMovement then
        local mouse = UserInputService:GetMouseLocation()
        return Vector2.new(mouse.X, mouse.Y)
    end
    return Vector2.new(input.Position.X, input.Position.Y)
end

local function getRestoreHiddenPosition()
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
    local halfWidth = RestoreButton.AbsoluteSize.X * 0.5
    local shownX = restoreShownPosition.X.Scale * viewport.X + restoreShownPosition.X.Offset
    local hiddenX

    if shownX <= viewport.X * 0.5 then
        hiddenX = -halfWidth - 14
    else
        hiddenX = viewport.X + halfWidth + 14
    end

    return UDim2.new(0, hiddenX, restoreShownPosition.Y.Scale, restoreShownPosition.Y.Offset)
end

RestoreButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        restorePressInput = input
        restorePressPosition = getPointerPosition(input)
        restoreStartPosition = RestoreButton.Position

        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
        restoreButtonStart = Vector2.new(
            restoreStartPosition.X.Scale * viewport.X + restoreStartPosition.X.Offset,
            restoreStartPosition.Y.Scale * viewport.Y + restoreStartPosition.Y.Offset
        )
        restoreDragging = true
        restoreDragStarted = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not restoreDragging or not restorePressInput or not restoreStartPosition then return end

    local pointer
    if restorePressInput.UserInputType == Enum.UserInputType.MouseButton1 then
        if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        pointer = getPointerPosition(input)
    elseif restorePressInput.UserInputType == Enum.UserInputType.Touch then
        if input.UserInputType ~= Enum.UserInputType.Touch then return end
        pointer = getPointerPosition(input)
    else
        return
    end

    local delta = pointer - restorePressPosition
    if delta.Magnitude > 6 then
        restoreDragStarted = true

        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
        local halfWidth = RestoreButton.AbsoluteSize.X * 0.5
        local halfHeight = RestoreButton.AbsoluteSize.Y * 0.5
        local centerX = math.clamp(restoreButtonStart.X + delta.X, halfWidth, math.max(halfWidth, viewport.X - halfWidth))
        local centerY = math.clamp(restoreButtonStart.Y + delta.Y, halfHeight, math.max(halfHeight, viewport.Y - halfHeight))

        -- Pertahankan komponen Scale dari posisi awal; hanya Offset yang berubah.
        local nextPosition = UDim2.new(
            restoreStartPosition.X.Scale,
            centerX - restoreStartPosition.X.Scale * viewport.X,
            restoreStartPosition.Y.Scale,
            centerY - restoreStartPosition.Y.Scale * viewport.Y
        )
        RestoreButton.Position = nextPosition
        restoreShownPosition = nextPosition
    end
end)

Window.ZIndex = 1

-- Header
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundColor3 = C.Deep
Header.BorderSizePixel = 0
Header.ZIndex = 2
Header.Parent = Window
corner(Header, 20)

local HeaderBottom = Instance.new("Frame")
HeaderBottom.Size = UDim2.new(1, 0, 0, 12)
HeaderBottom.Position = UDim2.new(0, 0, 1, -12)
HeaderBottom.BackgroundColor3 = C.Deep
HeaderBottom.BorderSizePixel = 0
HeaderBottom.ZIndex = 2
HeaderBottom.Parent = Header

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, -28, 0, 1)
HeaderLine.Position = UDim2.new(0, 14, 1, -1)
HeaderLine.BackgroundColor3 = C.Stroke
HeaderLine.BackgroundTransparency = 0.25
HeaderLine.BorderSizePixel = 0
HeaderLine.ZIndex = 4
HeaderLine.Parent = Header

-- Detail ruang angkasa yang halus: bulan sabit dan partikel kecil.
-- Semua dibuat dari Frame bawaan Roblox, tanpa asset atau font simbol eksternal.
local Moon = Instance.new("Frame")
Moon.Name = "HeaderMoon"
Moon.Size = UDim2.fromOffset(15, 15)
Moon.Position = UDim2.new(0, 365, 0, 18)
Moon.BackgroundColor3 = C.Cyan
Moon.BackgroundTransparency = 0.18
Moon.BorderSizePixel = 0
Moon.ZIndex = 3
Moon.Parent = Header
corner(Moon, 10)

local MoonCutout = Instance.new("Frame")
MoonCutout.Name = "MoonCutout"
MoonCutout.Size = UDim2.fromOffset(13, 13)
MoonCutout.Position = UDim2.new(0, 5, 0, -3)
MoonCutout.BackgroundColor3 = C.Deep
MoonCutout.BorderSizePixel = 0
MoonCutout.ZIndex = 4
MoonCutout.Parent = Moon
corner(MoonCutout, 10)

-- Bintang dibuat tersebar acak dari kiri ke kanan, bukan tersusun dalam baris.
-- Layer berada di belakang teks, jadi judul tetap terbaca.
local headerRandom = Random.new()
local HEADER_STAR_COUNT = 44

local function isHeaderControlArea(x, y)
    -- Beri ruang agar status, bulan, dan tombol header tetap bersih.
    if x >= 405 and x <= 595 and y >= 14 and y <= 48 then
        return true
    end
    if x >= 358 and x <= 387 and y >= 13 and y <= 37 then
        return true
    end
    return false
end

for index = 1, HEADER_STAR_COUNT do
    local x, y
    for attempt = 1, 40 do
        x = headerRandom:NextNumber(5, 592)
        y = headerRandom:NextNumber(3, 56)
        if not isHeaderControlArea(x, y) then
            break
        end
    end

    local sizeRoll = headerRandom:NextNumber()
    local starSize = sizeRoll < 0.62 and 1 or (sizeRoll < 0.93 and 2 or 3)
    local baseTransparency = headerRandom:NextNumber(0.28, 0.72)
    local dimTransparency = headerRandom:NextNumber(0.76, 0.94)
    local driftX = headerRandom:NextNumber(-4.5, 4.5)
    local driftY = headerRandom:NextNumber(-2.8, 2.8)
    local duration = headerRandom:NextNumber(1.9, 4.8)

    local star = Instance.new("Frame")
    star.Name = "HeaderStar" .. index
    star.Size = UDim2.fromOffset(starSize, starSize)
    star.Position = UDim2.new(0, x, 0, y)
    star.BackgroundColor3 = sizeRoll > 0.88 and C.Cyan or C.White
    star.BackgroundTransparency = baseTransparency
    star.BorderSizePixel = 0
    star.ZIndex = 3
    star.Parent = Header
    corner(star, 5)

    local particleTween = TweenService:Create(
        star,
        TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {
            Position = UDim2.new(0, math.clamp(x + driftX, 2, 596), 0, math.clamp(y + driftY, 2, 57)),
            BackgroundTransparency = dimTransparency,
        }
    )
    task.delay(headerRandom:NextNumber(0, 3.2), function()
        if star.Parent then
            particleTween:Play()
        end
    end)
end

-- Identitas header: monogram huruf N, tanpa asset eksternal yang bisa berubah jadi kotak.
local BrandMark = Instance.new("Frame")
BrandMark.Name = "BrandMark"
BrandMark.Size = UDim2.fromOffset(34, 34)
BrandMark.Position = UDim2.new(0, 16, 0, 13)
BrandMark.BackgroundColor3 = C.Surface2
BrandMark.BorderSizePixel = 0
BrandMark.ZIndex = 5
BrandMark.Parent = Header
corner(BrandMark, 10)
stroke(BrandMark, C.Stroke, 0.3, 1)

local BrandMarkText = label(BrandMark, "N", 20, C.White, Enum.Font.SourceSansBold,
    UDim2.new(), UDim2.fromScale(1, 1))
BrandMarkText.TextXAlignment = Enum.TextXAlignment.Center
BrandMarkText.ZIndex = 6
BrandMarkText.Rotation = -4
BrandMarkText.Position = UDim2.new(0, 0, 0, 1)
local monogramFloat = TweenService:Create(
    BrandMarkText,
    TweenInfo.new(2.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    {Rotation = 4, Position = UDim2.new(0, 0, 0, -1)}
)
monogramFloat:Play()

local Brand = label(Header, "Nanao Game Store", 15, C.White, Enum.Font.SourceSansBold,
    UDim2.new(0, 60, 0, 9), UDim2.new(0, 250, 0, 25))
Brand.ZIndex = 5
local BrandSubtitle = label(Header, "Atur menu sesuai kebutuhan", 10, C.Soft, Enum.Font.SourceSans,
    UDim2.new(0, 60, 0, 33), UDim2.new(0, 240, 0, 16))
BrandSubtitle.ZIndex = 5

local StatusChip = Instance.new("Frame")
StatusChip.Name = "StatusChip"
StatusChip.Size = UDim2.fromOffset(88, 26)
StatusChip.Position = UDim2.new(1, -194, 0, 17)
StatusChip.BackgroundColor3 = C.Surface
StatusChip.BorderSizePixel = 0
StatusChip.ZIndex = 5
StatusChip.Parent = Header
corner(StatusChip, 10)

local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.fromOffset(6, 6)
StatusDot.Position = UDim2.new(0, 9, 0.5, -3)
StatusDot.BackgroundColor3 = C.Green
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 6
StatusDot.Parent = StatusChip
corner(StatusDot, 5)

local StatusText = label(StatusChip, "Siap", 10, C.Soft, Enum.Font.SourceSansSemibold,
    UDim2.new(0, 21, 0, 0), UDim2.new(1, -26, 1, 0))
StatusText.ZIndex = 6

local function headerButton(text, xOffset, color, plain)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(30, 30)
    button.Position = UDim2.new(1, xOffset, 0, 18)
    button.BackgroundColor3 = C.Surface
    button.BackgroundTransparency = plain and 1 or 0
    button.Text = text
    button.TextColor3 = color or C.White
    button.TextStrokeTransparency = 1
    button.TextSize = 19
    button.Font = Enum.Font.SourceSans
    button.AutoButtonColor = false
    button.BorderSizePixel = 0
    button.ZIndex = 8
    button.Parent = Header
    corner(button, 9)
    local line = nil
    if not plain then
        line = stroke(button, C.Stroke, 0.35, 1)
    end
    local baseColor = C.Surface
    local normalTextColor = color or C.White
    button.MouseEnter:Connect(function()
        if plain then
            tween(button, 0.14, {TextColor3 = C.White})
        else
            tween(button, 0.16, {BackgroundColor3 = C.Surface2})
            tween(line, 0.16, {Transparency = 0.15})
        end
    end)
    button.MouseLeave:Connect(function()
        if plain then
            tween(button, 0.14, {TextColor3 = normalTextColor})
        else
            tween(button, 0.16, {BackgroundColor3 = baseColor})
            tween(line, 0.16, {Transparency = 0.35})
        end
    end)
    button.Activated:Connect(function()
        tween(button, 0.08, {Size = UDim2.fromOffset(27, 27)})
        task.delay(0.08, function()
            if button.Parent then tween(button, 0.12, {Size = UDim2.fromOffset(30, 30)}) end
        end)
    end)
    return button
end

local MinimizeButton = headerButton("-", -82)
local DestroyButton = headerButton("X", -43, C.Soft, true)

-- Area khusus untuk drag supaya tombol header tetap nyaman diklik.
local DragArea = Instance.new("TextButton")
DragArea.Name = "DragArea"
DragArea.BackgroundTransparency = 1
DragArea.Text = ""
DragArea.AutoButtonColor = false
DragArea.Position = UDim2.new(0, 0, 0, 0)
DragArea.Size = UDim2.new(1, -112, 1, 0)
DragArea.ZIndex = 4
DragArea.Parent = Header

local dragging = false
local dragStart
local startPosition
DragArea.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Window.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Window.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Body layout
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Position = UDim2.new(0, 0, 0, 60)
Sidebar.Size = UDim2.new(0, 138, 1, -60)
Sidebar.BackgroundColor3 = Color3.fromRGB(4, 15, 36)
Sidebar.BackgroundTransparency = 0.12
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 2
Sidebar.Parent = Window
corner(Sidebar, 18)

local SidebarTopFill = Instance.new("Frame")
SidebarTopFill.Name = "SidebarTopFill"
SidebarTopFill.Position = UDim2.new(0, 0, 0, 0)
SidebarTopFill.Size = UDim2.new(1, 0, 0, 18)
SidebarTopFill.BackgroundColor3 = Sidebar.BackgroundColor3
SidebarTopFill.BackgroundTransparency = Sidebar.BackgroundTransparency
SidebarTopFill.BorderSizePixel = 0
SidebarTopFill.ZIndex = Sidebar.ZIndex
SidebarTopFill.Parent = Sidebar

-- Tombol navigasi diposisikan manual supaya tidak terdorong oleh frame dekorasi
-- dan langsung mulai dekat dengan garis bawah header.


local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Position = UDim2.new(0, 138, 0, 60)
Content.Size = UDim2.new(1, -138, 1, -60)
Content.BackgroundTransparency = 1
Content.ClipsDescendants = true
Content.ZIndex = 2
Content.Parent = Window

local HomePage, HomeScroll = makePage(Content, "Home", "Beranda", "Pilih menu di samping untuk melihat isinya.")
local SamplePage, SampleScroll = makePage(Content, "Sample", "Contoh kontrol", "Lihat contoh tombol dan pengaturan.")
local AppearancePage, AppearanceScroll = makePage(Content, "Appearance", "Tampilan", "Atur ukuran menu sesuai layar kamu.")
HomePage.Visible = true

local currentPage = "Home"
local navButtons = {}
local pageMap = {
    Home = HomePage,
    Sample = SamplePage,
    Appearance = AppearancePage,
}

local function createNavButton(text, symbol, order, pageName)
    local button = Instance.new("TextButton")
    button.Name = pageName .. "Nav"
    button.Size = UDim2.new(1, -24, 0, 38)
    button.Position = UDim2.new(0, 12, 0, 8 + (order - 2) * 46)
    button.BackgroundColor3 = C.Surface2
    button.BackgroundTransparency = 1
    button.Text = ""
    button.AutoButtonColor = false
    button.BorderSizePixel = 0
    button.LayoutOrder = order
    button.ZIndex = 3
    button.Parent = Sidebar
    corner(button, 11)

    local activeLine = Instance.new("Frame")
    activeLine.Size = UDim2.new(0, 3, 0, 22)
    activeLine.Position = UDim2.new(0, 0, 0.5, -11)
    activeLine.BackgroundColor3 = C.Cyan
    activeLine.BorderSizePixel = 0
    activeLine.BackgroundTransparency = 1
    activeLine.ZIndex = 5
    activeLine.Parent = button
    corner(activeLine, 4)

    local navDot = Instance.new("Frame")
    navDot.Name = "NavDot"
    navDot.Size = UDim2.fromOffset(5, 5)
    navDot.Position = UDim2.new(0, 13, 0.5, -2.5)
    navDot.BackgroundColor3 = C.Muted
    navDot.BackgroundTransparency = 0.18
    navDot.BorderSizePixel = 0
    navDot.ZIndex = 5
    navDot.Parent = button
    corner(navDot, 5)

    local title = label(button, text, 12, C.Soft, Enum.Font.SourceSansSemibold,
        UDim2.new(0, 25, 0, 0), UDim2.new(1, -34, 1, 0))
    title.ZIndex = 5

    local function setActive(active)
        tween(button, 0.18, {
            BackgroundTransparency = active and 0.16 or 1,
            BackgroundColor3 = C.Surface2,
        })
        tween(activeLine, 0.18, {BackgroundTransparency = active and 0 or 1})
        tween(navDot, 0.18, {
            BackgroundColor3 = active and C.Cyan or C.Muted,
            BackgroundTransparency = active and 0 or 0.3,
            Size = active and UDim2.fromOffset(6, 6) or UDim2.fromOffset(5, 5),
        })
        tween(title, 0.18, {TextColor3 = active and C.White or C.Soft})
    end

    button.MouseEnter:Connect(function()
        if currentPage ~= pageName then
            tween(button, 0.14, {BackgroundTransparency = 0.55})
            tween(title, 0.14, {TextColor3 = C.White})
        end
    end)
    button.MouseLeave:Connect(function()
        if currentPage ~= pageName then
            tween(button, 0.14, {BackgroundTransparency = 1})
            tween(title, 0.14, {TextColor3 = C.Soft})
        end
    end)
    button.Activated:Connect(function()
        if currentPage == pageName then return end
        currentPage = pageName
        for name, nav in pairs(navButtons) do
            nav.SetActive(name == pageName)
        end

        -- Ganti halaman secara langsung. Tidak ada scale/fade pada teks,
        -- jadi tulisan tidak tampak berubah ukuran atau berbayang saat tab berpindah.
        for name, page in pairs(pageMap) do
            page.Visible = (name == pageName)
            page.Position = UDim2.fromOffset(0, 0)
        end
    end)

    navButtons[pageName] = {SetActive = setActive, Button = button}
    return button
end

createNavButton("Beranda", nil, 2, "Home")
createNavButton("Contoh", nil, 3, "Sample")
createNavButton("Tampilan", nil, 4, "Appearance")
navButtons.Home.SetActive(true)

-- Reusable animated button.
local function makeActionButton(parent, text, size, position, callback, primary)
    local button = Instance.new("TextButton")
    button.Size = size or UDim2.fromOffset(150, 36)
    button.Position = position or UDim2.new()
    button.BackgroundColor3 = primary and C.Blue or C.Surface2
    button.Text = text
    button.TextColor3 = C.White
    button.TextStrokeTransparency = 1
    button.TextSize = 12
    button.Font = Enum.Font.SourceSansSemibold
    button.AutoButtonColor = false
    button.BorderSizePixel = 0
    button.Parent = parent
    corner(button, 10)
    local outline = stroke(button, C.Stroke, 0.45, 1)
    local buttonScale = Instance.new("UIScale")
    buttonScale.Scale = 1
    buttonScale.Parent = button

    button.MouseEnter:Connect(function()
        tween(button, 0.16, {BackgroundColor3 = primary and C.BlueLight or C.Surface2})
        tween(buttonScale, 0.16, {Scale = 1.015})
        tween(outline, 0.16, {Transparency = 0.2})
    end)
    button.MouseLeave:Connect(function()
        tween(button, 0.16, {BackgroundColor3 = primary and C.Blue or C.Surface2})
        tween(buttonScale, 0.16, {Scale = 1})
        tween(outline, 0.16, {Transparency = 0.45})
    end)
    button.Activated:Connect(function()
        tween(buttonScale, 0.07, {Scale = 0.96})
        task.delay(0.07, function()
            if button.Parent then tween(buttonScale, 0.13, {Scale = 1}) end
        end)
        if callback then callback() end
    end)
    return button
end

local function makeToggle(parent, titleText, detailText, defaultValue, callback, height)
    local card = makeCard(parent, height or 68)
    local title = label(card, titleText, 13, C.White, Enum.Font.SourceSansSemibold,
        UDim2.new(0, 14, 0, 11), UDim2.new(1, -90, 0, 19))
    local detail = label(card, detailText or "", 10, C.Soft, Enum.Font.SourceSans,
        UDim2.new(0, 14, 0, 33), UDim2.new(1, -90, 0, 17))

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.fromOffset(43, 24)
    toggle.Position = UDim2.new(1, -58, 0.5, -12)
    toggle.BackgroundColor3 = defaultValue and C.Blue or Color3.fromRGB(38, 54, 78)
    toggle.Text = ""
    toggle.AutoButtonColor = false
    toggle.BorderSizePixel = 0
    toggle.Parent = card
    corner(toggle, 12)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(18, 18)
    knob.Position = defaultValue and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
    knob.BackgroundColor3 = C.White
    knob.BorderSizePixel = 0
    knob.Parent = toggle
    corner(knob, 10)

    local state = defaultValue and true or false
    local function setState(value, fireCallback)
        state = value and true or false
        tween(toggle, 0.18, {BackgroundColor3 = state and C.Blue or Color3.fromRGB(38, 54, 78)})
        tween(knob, 0.18, {Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)})
        if fireCallback and callback then callback(state) end
    end
    toggle.Activated:Connect(function() setState(not state, true) end)
    return card, setState, function() return state end
end

local function makeSlider(parent, titleText, minValue, maxValue, defaultValue, suffix, callback, height, options)
    options = options or {}
    local card = makeCard(parent, height or 92)
    label(card, titleText, 12, C.White, Enum.Font.SourceSansSemibold,
        UDim2.new(0, 14, 0, 10), UDim2.new(1, -100, 0, 20))
    local valueLabel = label(card, "", 11, C.Soft, Enum.Font.SourceSansSemibold,
        UDim2.new(1, -86, 0, 10), UDim2.fromOffset(70, 20))
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -28, 0, 7)
    track.Position = UDim2.new(0, 14, 0, 55)
    track.BackgroundColor3 = Color3.fromRGB(28, 48, 77)
    track.Text = ""
    track.AutoButtonColor = false
    track.BorderSizePixel = 0
    track.Parent = card
    corner(track, 10)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = C.BlueLight
    fill.BorderSizePixel = 0
    fill.Parent = track
    corner(fill, 10)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(15, 15)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(0, 0, 0.5, 0)
    knob.BackgroundColor3 = C.White
    knob.BorderSizePixel = 0
    knob.Parent = track
    corner(knob, 10)
    stroke(knob, C.Cyan, 0.08, 1)

    local value = math.clamp(defaultValue, minValue, maxValue)
    local draggingSlider = false
    local function renderValue(instant)
        local alpha = (value - minValue) / math.max(1, (maxValue - minValue))
        valueLabel.Text = tostring(math.floor(value + 0.5)) .. (suffix or "")
        local fillProps = {Size = UDim2.new(alpha, 0, 1, 0)}
        local knobProps = {Position = UDim2.new(alpha, 0, 0.5, 0)}
        if instant then
            fill.Size = fillProps.Size
            knob.Position = knobProps.Position
        else
            tween(fill, 0.08, fillProps)
            tween(knob, 0.08, knobProps)
        end
    end
    local function setValue(nextValue, fireCallback, forceApply)
        value = math.clamp(math.floor(nextValue + 0.5), minValue, maxValue)
        renderValue(false)
        if fireCallback then
            if options.deferApply then
                if options.onPreview then options.onPreview(value) end
                if forceApply then
                    if callback then callback(value) end
                    if options.onPreviewEnd then options.onPreviewEnd() end
                end
            elseif callback then
                callback(value)
            end
        end
    end
    local function updateFromX(x)
        local width = math.max(1, track.AbsoluteSize.X)
        local alpha = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
        setValue(minValue + (maxValue - minValue) * alpha, true)
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
            updateFromX(input.Position.X)
            tween(knob, 0.1, {Size = UDim2.fromOffset(18, 18)})
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromX(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if draggingSlider then
                draggingSlider = false
                tween(knob, 0.12, {Size = UDim2.fromOffset(15, 15)})
                if options.deferApply then
                    if callback then callback(value) end -- ukuran menu baru diterapkan setelah slider dilepas
                    if options.onPreviewEnd then options.onPreviewEnd() end
                end
            end
        end
    end)
    renderValue(true)
    return card, setValue, function() return value end
end

local function makeDropdown(parent, titleText, options, defaultOption, callback)
    local baseHeight = 101
    local optionHeight = 26
    local optionGap = 3
    local listHeight = (#options * optionHeight) + (math.max(0, #options - 1) * optionGap)
    local expandedHeight = 76 + listHeight + 9

    local card = makeCard(parent, baseHeight)
    card.ClipsDescendants = true
    label(card, titleText, 12, C.White, Enum.Font.SourceSansSemibold,
        UDim2.new(0, 14, 0, 9), UDim2.new(1, -25, 0, 19))

    local selector = Instance.new("TextButton")
    selector.Size = UDim2.new(1, -28, 0, 33)
    selector.Position = UDim2.new(0, 14, 0, 37)
    selector.BackgroundColor3 = C.Surface2
    selector.Text = ""
    selector.AutoButtonColor = false
    selector.BorderSizePixel = 0
    selector.Parent = card
    corner(selector, 11)
    local selectorOutline = stroke(selector, C.Stroke, 0.5, 1)

    local selectedLabel = label(selector, tostring(defaultOption), 11, C.White, Enum.Font.SourceSansSemibold,
        UDim2.new(0, 11, 0, 0), UDim2.new(1, -38, 1, 0))
    local arrow = label(selector, "v", 12, C.Soft, Enum.Font.SourceSansBold,
        UDim2.new(1, -28, 0, -1), UDim2.fromOffset(20, 33))
    arrow.TextXAlignment = Enum.TextXAlignment.Center

    local optionHolder = Instance.new("Frame")
    optionHolder.Name = "Options"
    optionHolder.Position = UDim2.new(0, 14, 0, 76)
    optionHolder.Size = UDim2.new(1, -28, 0, listHeight)
    optionHolder.BackgroundTransparency = 1
    optionHolder.BorderSizePixel = 0
    optionHolder.Visible = false
    optionHolder.Parent = card

    local optionLayout = Instance.new("UIListLayout")
    optionLayout.Padding = UDim.new(0, optionGap)
    optionLayout.SortOrder = Enum.SortOrder.LayoutOrder
    optionLayout.Parent = optionHolder

    local expanded = false
    local chosen = defaultOption
    local transitionId = 0
    local optionButtons = {}

    local function refreshOptions()
        for option, optionButton in pairs(optionButtons) do
            local selected = option == chosen
            optionButton.BackgroundColor3 = selected and C.Surface2 or C.Surface
            optionButton.TextColor3 = selected and C.White or C.Soft
        end
    end

    local function setExpanded(value)
        if expanded == value then return end
        expanded = value
        transitionId += 1
        local thisTransition = transitionId

        if expanded then
            optionHolder.Visible = true
            tween(selector, 0.14, {BackgroundColor3 = C.Surface2:Lerp(C.Blue, 0.08)})
            tween(selectorOutline, 0.14, {Transparency = 0.3})
            tween(card, 0.2, {Size = UDim2.new(1, -4, 0, expandedHeight)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            tween(arrow, 0.16, {Rotation = 180})
        else
            tween(selector, 0.14, {BackgroundColor3 = C.Surface2})
            tween(selectorOutline, 0.14, {Transparency = 0.5})
            tween(card, 0.18, {Size = UDim2.new(1, -4, 0, baseHeight)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            tween(arrow, 0.16, {Rotation = 0})
            task.delay(0.19, function()
                if transitionId == thisTransition and not expanded and optionHolder.Parent then
                    optionHolder.Visible = false
                end
            end)
        end
    end

    for index, option in ipairs(options) do
        local optionButton = Instance.new("TextButton")
        optionButton.Name = "Option" .. index
        optionButton.Size = UDim2.new(1, 0, 0, optionHeight)
        optionButton.BackgroundColor3 = C.Surface
        optionButton.BackgroundTransparency = 0
        optionButton.Text = tostring(option)
        optionButton.TextColor3 = C.Soft
        optionButton.TextStrokeTransparency = 1
        optionButton.TextSize = 11
        optionButton.Font = Enum.Font.SourceSansSemibold
        optionButton.TextXAlignment = Enum.TextXAlignment.Left
        optionButton.AutoButtonColor = false
        optionButton.BorderSizePixel = 0
        optionButton.LayoutOrder = index
        optionButton.Parent = optionHolder
        corner(optionButton, 10)
        local optionPadding = Instance.new("UIPadding")
        optionPadding.PaddingLeft = UDim.new(0, 11)
        optionPadding.Parent = optionButton
        optionButtons[option] = optionButton

        optionButton.MouseEnter:Connect(function()
            tween(optionButton, 0.12, {BackgroundColor3 = C.Surface2, TextColor3 = C.White})
        end)
        optionButton.MouseLeave:Connect(function()
            local selected = option == chosen
            tween(optionButton, 0.12, {
                BackgroundColor3 = selected and C.Surface2 or C.Surface,
                TextColor3 = selected and C.White or C.Soft,
            })
        end)
        optionButton.Activated:Connect(function()
            chosen = option
            selectedLabel.Text = tostring(option)
            refreshOptions()
            setExpanded(false)
            if callback then callback(option) end
        end)
    end

    refreshOptions()
    selector.MouseEnter:Connect(function()
        if not expanded then
            tween(selector, 0.14, {BackgroundColor3 = C.Surface2:Lerp(C.Blue, 0.08)})
            tween(selectorOutline, 0.14, {Transparency = 0.3})
        end
    end)
    selector.MouseLeave:Connect(function()
        if not expanded then
            tween(selector, 0.14, {BackgroundColor3 = C.Surface2})
            tween(selectorOutline, 0.14, {Transparency = 0.5})
        end
    end)
    selector.Activated:Connect(function()
        setExpanded(not expanded)
    end)

    return card, function() return chosen end
end

local function makeTextInput(parent, titleText, placeholder, callback)
    local card = makeCard(parent, 79)
    label(card, titleText, 12, C.White, Enum.Font.SourceSansSemibold,
        UDim2.new(0, 14, 0, 9), UDim2.new(0, 130, 0, 20))

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -110, 0, 33)
    box.Position = UDim2.new(0, 14, 0, 36)
    box.BackgroundColor3 = C.Surface2
    box.Text = ""
    box.PlaceholderText = placeholder or "Tulis sesuatu..."
    box.PlaceholderColor3 = C.Muted
    box.TextColor3 = C.White
    box.TextStrokeTransparency = 1
    box.TextStrokeColor3 = C.Surface2
    box.TextTransparency = 0
    box.TextSize = 14
    box.Font = Enum.Font.SourceSans
    box.ClearTextOnFocus = false
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.TextYAlignment = Enum.TextYAlignment.Center
    box.BorderSizePixel = 0
    box.Parent = card
    corner(box, 11)
    stroke(box, C.Stroke, 0.5, 1)
    local boxPadding = Instance.new("UIPadding")
    boxPadding.PaddingLeft = UDim.new(0, 10)
    boxPadding.PaddingRight = UDim.new(0, 8)
    boxPadding.Parent = box

    local apply = makeActionButton(card, "Simpan", UDim2.fromOffset(70, 33), UDim2.new(1, -84, 0, 36), function()
        if callback then callback(box.Text) end
    end, true)
    apply.TextSize = 10
    box.Focused:Connect(function()
        local outline = box:FindFirstChildOfClass("UIStroke")
        if outline then tween(outline, 0.12, {Color = C.Muted, Transparency = 0.28}) end
    end)
    box.FocusLost:Connect(function()
        local outline = box:FindFirstChildOfClass("UIStroke")
        if outline then tween(outline, 0.12, {Color = C.Stroke, Transparency = 0.5}) end
    end)
    return card, box
end

-- HOME PAGE
local Hero = makeCard(HomeScroll, 94)
Hero.LayoutOrder = 3
label(Hero, "Selamat datang", 15, C.White, Enum.Font.SourceSansBold,
    UDim2.new(0, 15, 0, 17), UDim2.new(1, -28, 0, 23))
label(Hero, "Atur tampilan atau coba fitur yang tersedia.", 11, C.Soft, Enum.Font.SourceSans,
    UDim2.new(0, 15, 0, 47), UDim2.new(1, -30, 0, 30))

local HomeAction = makeCard(HomeScroll, 74)
HomeAction.LayoutOrder = 4
label(HomeAction, "Contoh tombol", 12, C.White, Enum.Font.SourceSansBold,
    UDim2.new(0, 14, 0, 9), UDim2.new(0.55, 0, 0, 20))
label(HomeAction, "Tekan tombol untuk mencobanya.", 10, C.Soft, Enum.Font.SourceSans,
    UDim2.new(0, 14, 0, 32), UDim2.new(0.58, 0, 0, 17))
local HomeButton = makeActionButton(HomeAction, "Coba", UDim2.fromOffset(112, 34), UDim2.new(1, -126, 0.5, -17), function()
    StatusText.Text = "Tersimpan"
    task.delay(1.5, function()
        if StatusText.Parent then StatusText.Text = "Siap" end
    end)
end, true)
HomeButton.TextSize = 10

local InfoCard = makeCard(HomeScroll, 66)
InfoCard.LayoutOrder = 5
label(InfoCard, "Menu bisa diatur", 11, C.White, Enum.Font.SourceSansBold,
    UDim2.new(0, 14, 0, 9), UDim2.new(1, -26, 0, 19))
label(InfoCard, "Geser bagian atas untuk memindahkan menu.", 10, C.Soft, Enum.Font.SourceSans,
    UDim2.new(0, 14, 0, 32), UDim2.new(1, -26, 0, 18))

-- SAMPLE PAGE
local ActionCard = makeCard(SampleScroll, 74)
ActionCard.LayoutOrder = 3
label(ActionCard, "Tombol", 12, C.White, Enum.Font.SourceSansBold,
    UDim2.new(0, 14, 0, 10), UDim2.new(0, 120, 0, 20))
label(ActionCard, "Tekan tombol untuk mencobanya.", 10, C.Soft, Enum.Font.SourceSans,
    UDim2.new(0, 14, 0, 34), UDim2.new(0.58, 0, 0, 17))
local SampleAction = makeActionButton(ActionCard, "Coba", UDim2.fromOffset(104, 34), UDim2.new(1, -118, 0.5, -17), function()
    StatusText.Text = "Dicoba"
    task.delay(1.2, function()
        if StatusText.Parent then StatusText.Text = "Siap" end
    end)
end, true)
SampleAction.TextSize = 10

local SampleToggleCard = makeToggle(SampleScroll, "Contoh sakelar", "Coba nyalakan atau matikan", false, function(value)
    StatusText.Text = value and "Aktif" or "Mati"
end, 69)
SampleToggleCard.LayoutOrder = 4

local SampleSliderCard = makeSlider(SampleScroll, "Volume", 0, 100, 65, "%", function(value)
    -- Sambungkan nilai ini ke fitur script kamu.
end, 94)
SampleSliderCard.LayoutOrder = 5

local SampleDropdownCard = makeDropdown(SampleScroll, "Pilih tampilan", {"Standar", "Hemat", "Maksimal", "Kustom"}, "Standar", function(option)
    StatusText.Text = option
    task.delay(1.2, function()
        if StatusText.Parent then StatusText.Text = "Siap" end
    end)
end)
SampleDropdownCard.LayoutOrder = 6

local TextCard, SampleTextBox = makeTextInput(SampleScroll, "Catatan", "Tulis catatan di sini...", function(value)
    StatusText.Text = value ~= "" and "Tersimpan" or "Masih kosong"
    task.delay(1.2, function()
        if StatusText.Parent then StatusText.Text = "Siap" end
    end)
end)
TextCard.LayoutOrder = 7

-- APPEARANCE PAGE
local MeteorLayer
local function showScalePreview(value)
    local factor = math.clamp(value, 10, 500) / 100
    PreviewGhost.AnchorPoint = Window.AnchorPoint
    PreviewGhost.Position = Window.Position
    PreviewGhost.Size = UDim2.fromOffset(600 * factor, 420 * factor)
    PreviewCaption.Text = "Pratinjau " .. tostring(math.floor(value + 0.5)) .. "%"
    PreviewGhost.Visible = true
end

local function hideScalePreview()
    PreviewGhost.Visible = false
end

local ScaleCard, SetScalePercent = makeSlider(AppearanceScroll, "Ukuran menu", 10, 500, 100, "%", function(value)
    appliedScale = value / 100
    tween(WindowScale, 0.24, {Scale = appliedScale}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
end, 105, {
    deferApply = true,
    onPreview = showScalePreview,
    onPreviewEnd = hideScalePreview,
})
ScaleCard.LayoutOrder = 3
local ScaleHint = label(ScaleCard, "Lepas slider untuk menerapkan ukuran", 10, C.Muted, Enum.Font.SourceSansSemibold,
    UDim2.new(0, 14, 0, 76), UDim2.new(1, -28, 0, 15))

-- Transparansi hanya berlaku untuk badan menu. Header dan seluruh isinya tetap solid.
-- CanvasGroup sengaja tidak dipakai pada lapisan meteor karena dapat menimbulkan
-- artefak berupa bidang/kotak pada beberapa kombinasi UI dan efek transparansi.
local transparencyTargets = {}
local activeMeteorEffects = {}
local currentTransparencyAlpha = 0

local function updateMeteorEffect(effect)
    if not effect or not effect.Fade then return end
    local fade = math.clamp(effect.Fade.Value, 0, 1)
    local visibleFactor = (1 - currentTransparencyAlpha) * fade
    for _, partInfo in ipairs(effect.Parts) do
        local part = partInfo.Object
        if part and part.Parent then
            part.BackgroundTransparency = 1 - ((1 - partInfo.BaseTransparency) * visibleFactor)
        end
    end
end

local function cacheTransparencyTargets()
    table.clear(transparencyTargets)

    table.insert(transparencyTargets, {
        object = Window,
        base = Window.BackgroundTransparency,
        property = "BackgroundTransparency",
    })

    for _, object in ipairs(Window:GetDescendants()) do
        local isHeaderPart = object == Header or object:IsDescendantOf(Header)
        if not isHeaderPart then
            if object:IsA("GuiObject") then
                table.insert(transparencyTargets, {
                    object = object,
                    base = object.BackgroundTransparency,
                    property = "BackgroundTransparency",
                })
            elseif object:IsA("UIStroke") then
                table.insert(transparencyTargets, {
                    object = object,
                    base = object.Transparency,
                    property = "Transparency",
                })
            end
        end
    end
end

local function applyMenuTransparency(value)
    local alpha = math.clamp(value, 0, 80) / 100
    currentTransparencyAlpha = alpha

    for _, target in ipairs(transparencyTargets) do
        local object = target.object
        if object and object.Parent then
            object[target.property] = target.base + (1 - target.base) * alpha
        end
    end

    -- Meteor yang sedang berjalan maupun meteor baru memakai nilai transparansi yang sama.
    for _, effect in ipairs(activeMeteorEffects) do
        updateMeteorEffect(effect)
    end
end

local TransparencyCard = makeSlider(AppearanceScroll, "Transparansi UI", 0, 80, 0, "%", applyMenuTransparency, 94)
TransparencyCard.LayoutOrder = 4
local TransparencyHint = label(TransparencyCard, "Geser untuk melihat perubahan langsung", 10, C.Muted, Enum.Font.SourceSans,
    UDim2.new(0, 14, 0, 76), UDim2.new(1, -28, 0, 15))

local scaleOptions = {75, 100, 125, 150}
local PresetCard = makeCard(AppearanceScroll, 76)
PresetCard.LayoutOrder = 5
label(PresetCard, "Ukuran cepat", 12, C.White, Enum.Font.SourceSansSemibold,
    UDim2.new(0, 14, 0, 8), UDim2.new(1, -28, 0, 18))
for index, value in ipairs(scaleOptions) do
    local x = 14 + (index - 1) * 94
    local preset = makeActionButton(PresetCard, tostring(value) .. "%", UDim2.fromOffset(82, 30), UDim2.new(0, x, 0, 36), function()
        SetScalePercent(value, true, true)
    end, value == 100)
    preset.TextSize = 10
end

local GlowToggleCard = makeToggle(AppearanceScroll, "Garis tepi", "Tampilkan garis tipis di sekeliling menu", true, function(value)
    local outline = Window:FindFirstChildOfClass("UIStroke")
    if outline then
        tween(outline, 0.2, {Transparency = value and 0.25 or 0.82})
    end
end, 68)
GlowToggleCard.LayoutOrder = 6

local MotionToggleCard = makeToggle(AppearanceScroll, "Animasi", "Nyalakan atau matikan animasi menu", true, function(value)
    animationsEnabled = value
    if MeteorLayer then MeteorLayer.Visible = value end
    StatusText.Text = value and "Aktif" or "Mati"
    task.delay(1.2, function()
        if StatusText.Parent then StatusText.Text = "Siap" end
    end)
end, 68)
MotionToggleCard.LayoutOrder = 7

-- Lapisan meteor berada di area isi bawah header, memakai Frame biasa (bukan CanvasGroup)
-- agar tidak memunculkan kotak render saat slider transparansi diubah.
MeteorLayer = Instance.new("Frame")
MeteorLayer.Name = "MeteorLayer"
MeteorLayer.Position = UDim2.new(0, 0, 0, 60)
MeteorLayer.Size = UDim2.new(1, 0, 1, -60)
MeteorLayer.BackgroundTransparency = 1
MeteorLayer.BorderSizePixel = 0
MeteorLayer.ClipsDescendants = true
MeteorLayer.Active = false
MeteorLayer.Selectable = false
MeteorLayer.ZIndex = 20
MeteorLayer.Parent = Window

local activeMeteorCount = 0
local MAX_ACTIVE_METEORS = 36

local function getMeteorPath(width, height)
    -- Semua meteor datang dari area kanan-atas, tetapi titik masuk dan sudutnya
    -- dibuat acak agar jalurnya menyebar dan tidak membentuk satu garis.
    local edgePoint
    if math.random() < 0.70 then
        edgePoint = Vector2.new(
            math.random(math.floor(width * 0.42), math.floor(width * 1.02)),
            -math.random(18, 105)
        )
    else
        edgePoint = Vector2.new(
            width + math.random(18, 105),
            math.random(-35, math.floor(height * 0.48))
        )
    end

    local angleDegrees = math.random(112, 158)
    local radians = math.rad(angleDegrees)
    local direction = Vector2.new(math.cos(radians), math.sin(radians))

    local distanceX = math.huge
    local distanceY = math.huge
    if direction.X < -0.001 then
        distanceX = edgePoint.X / -direction.X
    end
    if direction.Y > 0.001 then
        distanceY = (height - edgePoint.Y) / direction.Y
    end

    local exitDistance = math.min(distanceX, distanceY)
    if exitDistance == math.huge or exitDistance <= 0 then
        return nil
    end

    return edgePoint, direction, exitDistance, angleDegrees
end

local function removeMeteorEffect(effect)
    for index = #activeMeteorEffects, 1, -1 do
        if activeMeteorEffects[index] == effect then
            table.remove(activeMeteorEffects, index)
            break
        end
    end
end

local function spawnMeteor()
    if not MeteorLayer or not MeteorLayer.Parent or not MeteorLayer.Visible or not Window.Visible then return end
    if activeMeteorCount >= MAX_ACTIVE_METEORS then return end

    -- Hitung ulang berdasarkan ukuran aktual agar komposisi jalur ikut menyesuaikan UIScale.
    local currentScale = math.max(WindowScale.Scale, 0.01)
    local width = MeteorLayer.AbsoluteSize.X / currentScale
    local height = MeteorLayer.AbsoluteSize.Y / currentScale
    if width < 80 or height < 80 then return end

    local edgePoint, direction, exitDistance, angleDegrees = getMeteorPath(width, height)
    if not edgePoint then return end

    activeMeteorCount += 1

    local length = math.random(42, 104)
    local thickness = math.random(2, 4)
    local preRoll = math.random(75, 150)
    local speed = math.random(210, 315)
    local startCenter = edgePoint - direction * (preRoll + length * 0.5)
    local finishCenter = edgePoint + direction * (exitDistance + length * 0.9)
    local travelDistance = (finishCenter - startCenter).Magnitude
    local duration = math.clamp(travelDistance / speed, 1.65, 4.4)

    local meteor = Instance.new("Frame")
    meteor.Name = "BlueMeteor"
    meteor.AnchorPoint = Vector2.new(0.5, 0.5)
    meteor.Size = UDim2.fromOffset(length, thickness)
    meteor.Position = UDim2.fromOffset(startCenter.X, startCenter.Y)
    meteor.BackgroundTransparency = 1
    meteor.BorderSizePixel = 0
    meteor.Rotation = angleDegrees
    meteor.Active = false
    meteor.Selectable = false
    meteor.ZIndex = 21
    meteor.Parent = MeteorLayer

    local glow = Instance.new("Frame")
    glow.Name = "MeteorGlow"
    glow.Position = UDim2.new(0, -math.floor(length * 0.47), 0.5, -math.floor(thickness * 0.8))
    glow.Size = UDim2.fromOffset(math.floor(length * 0.94), math.max(7, thickness + 4))
    glow.BackgroundColor3 = C.BlueLight
    glow.BackgroundTransparency = 1
    glow.BorderSizePixel = 0
    glow.Active = false
    glow.ZIndex = 21
    glow.Parent = meteor
    corner(glow, math.max(3, thickness))
    local glowGradient = Instance.new("UIGradient")
    glowGradient.Color = ColorSequence.new(C.Blue, C.Cyan)
    glowGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.66, 0.58),
        NumberSequenceKeypoint.new(1, 0.10),
    })
    glowGradient.Parent = glow

    local trail = Instance.new("Frame")
    trail.Name = "MeteorTrail"
    trail.Position = UDim2.new(0, -math.floor(length * 0.42), 0.5, -1)
    trail.Size = UDim2.fromOffset(math.floor(length * 0.76), math.max(2, math.floor(thickness * 0.42)))
    trail.BackgroundColor3 = C.Cyan
    trail.BackgroundTransparency = 1
    trail.BorderSizePixel = 0
    trail.Active = false
    trail.ZIndex = 22
    trail.Parent = meteor
    corner(trail, 3)
    local trailGradient = Instance.new("UIGradient")
    trailGradient.Color = ColorSequence.new(C.BlueLight, C.Cyan)
    trailGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.55, 0.30),
        NumberSequenceKeypoint.new(1, 0.01),
    })
    trailGradient.Parent = trail

    local head = Instance.new("Frame")
    head.Name = "MeteorHead"
    head.Position = UDim2.new(1, -math.random(6, 9), 0.5, -2)
    head.Size = UDim2.fromOffset(math.random(4, 6), math.random(4, 6))
    head.BackgroundColor3 = C.Cyan
    head.BackgroundTransparency = 1
    head.BorderSizePixel = 0
    head.Active = false
    head.ZIndex = 23
    head.Parent = meteor
    corner(head, 6)

    -- Satu pengontrol opacity menjaga fade meteor tetap mulus dan membuat slider
    -- transparansi dapat memengaruhi meteor yang sedang ada maupun yang baru lahir.
    local fadeDriver = Instance.new("NumberValue")
    fadeDriver.Name = "MeteorFade"
    fadeDriver.Value = 0
    fadeDriver.Parent = meteor

    local effect = {
        Fade = fadeDriver,
        Parts = {
            {Object = glow, BaseTransparency = 0.74},
            {Object = trail, BaseTransparency = 0.16},
            {Object = head, BaseTransparency = 0.04},
        },
    }
    table.insert(activeMeteorEffects, effect)
    local fadeConnection = fadeDriver:GetPropertyChangedSignal("Value"):Connect(function()
        updateMeteorEffect(effect)
    end)
    updateMeteorEffect(effect)

    local motion = TweenService:Create(meteor, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
        Position = UDim2.fromOffset(finishCenter.X, finishCenter.Y),
    })
    local fadeInDuration = math.random(48, 78) / 100
    TweenService:Create(fadeDriver, TweenInfo.new(fadeInDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Value = 1,
    }):Play()
    motion:Play()

    local fadeOutDelay = duration * math.random(74, 84) / 100
    local fadeOutDuration = math.max(0.5, duration - fadeOutDelay)
    task.delay(fadeOutDelay, function()
        if not meteor.Parent or not fadeDriver.Parent then return end
        TweenService:Create(fadeDriver, TweenInfo.new(fadeOutDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Value = 0,
        }):Play()
    end)

    local cleanupDelay = math.max(duration + 0.12, fadeOutDelay + fadeOutDuration + 0.06)
    task.delay(cleanupDelay, function()
        if fadeConnection then fadeConnection:Disconnect() end
        removeMeteorEffect(effect)
        if meteor and meteor.Parent then meteor:Destroy() end
        activeMeteorCount = math.max(0, activeMeteorCount - 1)
    end)
end

task.spawn(function()
    while ScreenGui.Parent do
        if MeteorLayer and MeteorLayer.Visible and Window.Visible and animationsEnabled then
            -- Burst kecil 2-3 meteor dengan jarak beberapa frame agar ramai tapi tetap halus.
            local burstCount = math.random(2, 3)
            for _ = 1, burstCount do
                if activeMeteorCount < MAX_ACTIVE_METEORS then
                    spawnMeteor()
                end
                task.wait(math.random(4, 9) / 100)
            end
            task.wait(math.random(15, 25) / 100)
        else
            task.wait(0.45)
        end
    end
end)

-- Ambil nilai awal setelah semua permukaan UI selesai dibuat.
cacheTransparencyTargets()
applyMenuTransparency(0)

-- Minimize: menu mengecil di tempatnya; ikon N bisa diklik atau digeser.
local expanded = true
local transitioning = false
local hiddenScale = 0.035

local function setMinimized(value)
    if transitioning then return end
    if value and not expanded then return end
    if not value and expanded then return end

    transitioning = true
    if value then
        expanded = false
        dragging = false
        tween(WindowScale, 0.22, {Scale = hiddenScale}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        task.delay(0.23, function()
            if not ScreenGui.Parent then return end
            Window.Visible = false
            WindowScale.Scale = appliedScale

            RestoreButton.Position = getRestoreHiddenPosition()
            RestoreButton.BackgroundTransparency = 1
            RestoreButton.TextTransparency = 1
            RestoreScale.Scale = 0.82
            RestoreOutline.Transparency = 1
            RestoreButton.Visible = true
            tween(RestoreButton, 0.22, {
                Position = restoreShownPosition,
                BackgroundTransparency = 0,
                TextTransparency = 0,
            }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            tween(RestoreScale, 0.22, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            tween(RestoreOutline, 0.22, {Transparency = 0.35})
            transitioning = false
        end)
    else
        expanded = true
        local restoreHiddenPosition = getRestoreHiddenPosition()
        tween(RestoreButton, 0.14, {
            Position = restoreHiddenPosition,
            BackgroundTransparency = 1,
            TextTransparency = 1,
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        tween(RestoreScale, 0.14, {Scale = 0.82}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        task.delay(0.15, function()
            if not ScreenGui.Parent then return end
            RestoreButton.Visible = false
            RestoreButton.Position = restoreHiddenPosition
            RestoreButton.BackgroundTransparency = 1
            RestoreButton.TextTransparency = 1
            RestoreOutline.Transparency = 1

            -- Posisi terakhir jendela tidak diubah, jadi menu kembali di tempat semula.
            Window.Visible = true
            WindowScale.Scale = hiddenScale
            tween(WindowScale, 0.26, {Scale = appliedScale}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            transitioning = false
        end)
    end
end

MinimizeButton.Activated:Connect(function()
    setMinimized(true)
end)
UserInputService.InputEnded:Connect(function(input)
    if not restoreDragging or not restorePressInput then return end
    if input.UserInputType ~= restorePressInput.UserInputType then return end

    local wasDragged = restoreDragStarted
    restoreDragging = false
    restorePressInput = nil
    restorePressPosition = nil
    restoreButtonStart = nil
    restoreDragStarted = false

    if not wasDragged then
        setMinimized(false)
    end
end)

-- Destroy: fade + shrink sebelum UI dibuang.
local destroying = false
DestroyButton.Activated:Connect(function()
    if destroying then return end
    destroying = true
    dragging = false
    for _, object in ipairs(Window:GetDescendants()) do
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            tween(object, 0.16, {TextTransparency = 1, BackgroundTransparency = 1})
        elseif object:IsA("Frame") then
            tween(object, 0.16, {BackgroundTransparency = 1})
        elseif object:IsA("UIStroke") then
            tween(object, 0.16, {Transparency = 1})
        elseif object:IsA("ImageLabel") or object:IsA("ImageButton") then
            tween(object, 0.16, {ImageTransparency = 1})
        end
    end
    tween(WindowScale, 0.22, {Scale = WindowScale.Scale * 0.88}, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    tween(Window, 0.22, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.24, function()
        if ScreenGui and ScreenGui.Parent then
            ScreenGui:Destroy()
        end
    end)
end)

-- Entrance animation.
WindowScale.Scale = 0.92
Window.BackgroundTransparency = 0.18
tween(WindowScale, 0.34, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
tween(Window, 0.24, {BackgroundTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- Pratinjau ukuran tetap muncul sebagai bayangan; transparansi hanya memengaruhi area bawah.
-- Header tetap solid; tab memakai penanda aktif; meteor turun dari kanan-atas dengan lintasan acak dan mengikuti skala UI.
-- Range ukuran 10-500 dengan nilai awal 100%.

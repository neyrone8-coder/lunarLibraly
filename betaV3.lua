local ValexLibrary = {}

local CoreGui = game:GetService("CoreGui")
local TargetParent = CoreGui
pcall(function() 
    if typeof(gethui) == "function" then 
        TargetParent = gethui() 
    end 
end)

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

function ValexLibrary:CreateWindow(Options)
    local titleText = Options.Title or "t.me/lunar_pub"
    -- Генерация случайного имени для защиты от античитов
    local guiName = HttpService:GenerateGUID(false)

    -- Удаление старого UI по атрибуту, так как имя теперь случайное
    for _, child in ipairs(TargetParent:GetChildren()) do
        if child:IsA("ScreenGui") and child:GetAttribute("IsValexUI") then
            child:Destroy()
        end
    end

    local lastTheme = "Default"
    local TransformColor 
    
    local ValexConfig = {
        Elements = {},
        FolderName = "valex_configs"
    }

    if isfolder and not isfolder(ValexConfig.FolderName) then
        makefolder(ValexConfig.FolderName)
    end

    local DGB = (function()
        local function a(b,c,d)local e=d.AbsoluteSize;local f=b.X.Scale*e.X+b.X.Offset;local g=b.Y.Scale*e.Y+b.Y.Offset;local h=c.X.Scale*e.X+c.X.Offset;local i=c.Y.Scale*e.Y+c.Y.Offset;local j=f+h<=0;local k=f>=e.X;local l=g+i<=0;local m=g>=e.Y;return j or k or l or m end;local n=UDim2.new;local o=game:GetService("UserInputService")local p=game:GetService("TweenService")local q={}q.__index=q;function q.new(r,s,t,u)local self={}self.Object=r;self.ToMove=s;self.Smooth=t;self.CallbackOnly=u;self.DragStarted=nil;self.DragEnded=nil;self.Dragged=nil;self.Dragging=false;self.LastPosition=nil;self.Velocity=Vector2.new(0,0)setmetatable(self,q)return self end;function q:Enable()local v=self.Object;local w=self.ToMove;local x=nil;local y=nil;local z=nil;local A=false;local function B(C)local D=C.Position-y;local E=UDim2.new(z.X.Scale,z.X.Offset+D.X,z.Y.Scale,z.Y.Offset+D.Y)if a(E,v.Size,v:FindFirstAncestorWhichIsA("ScreenGui"))then return E end;if self.CallbackOnly then else if(self.Smooth==nil or self.Smooth==true)and self.Smooth~=false then p:Create(w and w or v,TweenInfo.new(0.5,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{Position=E}):Play()else local F=w and w or v;F.Position=E end end;return E end;self.InputBegan=v.InputBegan:Connect(function(C)if C.UserInputType==Enum.UserInputType.MouseButton1 or C.UserInputType==Enum.UserInputType.Touch then A=true;local G;G=C.Changed:Connect(function()if C.UserInputState==Enum.UserInputState.End and(self.Dragging or A)then self.Dragging=false;G:Disconnect()if self.DragEnded and not A then self.DragEnded(self.Velocity)end;A=false end end)end end)self.InputChanged=v.InputChanged:Connect(function(C)if C.UserInputType==Enum.UserInputType.MouseMovement or C.UserInputType==Enum.UserInputType.Touch then x=C end end)self.InputChanged2=o.InputChanged:Connect(function(C)if v.Parent==nil then self:Disable()return end;if A then A=false;if self.DragStarted then self.DragStarted()end;self.Dragging=true;y=C.Position;if w then z=w.Position else z=v.Position end;self.LastPosition=C.Position end;if C==x and self.Dragging then local E=B(C)self.Velocity=C.Position-self.LastPosition;self.LastPosition=C.Position;if self.Dragged then self.Dragged(E)end end end)end;function q:Disable()self.InputBegan:Disconnect()self.InputChanged:Disconnect()self.InputChanged2:Disconnect()if self.Dragging then self.Dragging=false;if self.DragEnded then self.DragEnded(self.Velocity)end end end;return q
    end)()

    local LunarGui = Instance.new("ScreenGui")
    LunarGui.Name = guiName
    LunarGui:SetAttribute("IsValexUI", true)
    
    -- Пытаемся скрыть GUI от эксплойт-чекеров
    pcall(function()
        if syn and syn.protect_gui then
            syn.protect_gui(LunarGui)
        elseif protectgui then
            protectgui(LunarGui)
        end
    end)
    
    LunarGui.Parent = TargetParent
    LunarGui.ResetOnSpawn = false
    LunarGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    LunarGui.IgnoreGuiInset = true -- Игнорировать вырезы экрана и TopBar
    LunarGui.DisplayOrder = 2147483647 -- Максимальный приоритет отрисовки для фикса цветов

    local OpenButton = Instance.new("ImageButton")
    OpenButton.Name = "OpenButton"
    OpenButton.Size = UDim2.new(0, 50, 0, 50)
    OpenButton.Position = UDim2.new(0.8, 0, 0.2, 0)
    OpenButton.AnchorPoint = Vector2.new(0.5, 0.5)
    OpenButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    OpenButton.BackgroundTransparency = 1 
    OpenButton.Image = "rbxassetid://78530603177677"
    OpenButton.Parent = LunarGui
    OpenButton.ZIndex = 50

    local btnDrag = DGB.new(OpenButton, OpenButton, true, false)
    btnDrag:Enable()

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = LunarGui
    MainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    MainFrame.BorderSizePixel = 0
    MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
    MainFrame.Size = UDim2.new(0, 600, 0, 370)
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.ZIndex = 2
    MainFrame.ClipsDescendants = true 

    local function ApplyMultiStroke(parent)
        local StrokeOuter = Instance.new("UIStroke")
        StrokeOuter.Parent = parent
        StrokeOuter.Thickness = 1
        StrokeOuter.Color = Color3.fromRGB(10, 10, 10)
        StrokeOuter.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        StrokeOuter.LineJoinMode = Enum.LineJoinMode.Miter

        local StrokeInnerFrame = Instance.new("Frame")
        StrokeInnerFrame.Parent = parent
        StrokeInnerFrame.BackgroundTransparency = 1
        StrokeInnerFrame.Size = UDim2.new(1, -2, 1, -2)
        StrokeInnerFrame.Position = UDim2.new(0, 1, 0, 1)
        StrokeInnerFrame.ZIndex = parent.ZIndex
        
        local StrokeInner = Instance.new("UIStroke")
        StrokeInner.Parent = StrokeInnerFrame
        StrokeInner.Thickness = 1
        StrokeInner.Color = Color3.fromRGB(35, 35, 35)
        StrokeInner.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        StrokeInner.LineJoinMode = Enum.LineJoinMode.Miter
    end

    ApplyMultiStroke(MainFrame)

    local Glow = Instance.new("ImageLabel")
    Glow.Parent = MainFrame
    Glow.BackgroundTransparency = 1
    Glow.Position = UDim2.new(0, -15, 0, -15)
    Glow.Size = UDim2.new(1, 30, 1, 30)
    Glow.ZIndex = 1
    Glow.Image = "rbxassetid://5028857084"
    Glow.ImageColor3 = Color3.fromRGB(120, 120, 120)
    Glow.ImageTransparency = 0.6

    local TopBar = Instance.new("Frame")
    TopBar.Parent = MainFrame
    TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    TopBar.BorderSizePixel = 0
    TopBar.Position = UDim2.new(0, 8, 0, 8) 
    TopBar.Size = UDim2.new(1, -16, 0, 25)
    TopBar.ZIndex = 3
    ApplyMultiStroke(TopBar)

    local Title = Instance.new("TextLabel")
    Title.Parent = TopBar
    Title.BackgroundTransparency = 1
    Title.Size = UDim2.new(1, 0, 1, 0)
    Title.Font = Enum.Font.GothamBold
    Title.Text = titleText
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 13
    Title.ZIndex = 4

    local CloseMenuBtn = Instance.new("TextButton")
    CloseMenuBtn.Parent = TopBar
    CloseMenuBtn.BackgroundTransparency = 1
    CloseMenuBtn.Position = UDim2.new(1, -25, 0, 0)
    CloseMenuBtn.Size = UDim2.new(0, 25, 1, 0)
    CloseMenuBtn.Font = Enum.Font.GothamBold
    CloseMenuBtn.Text = "X"
    CloseMenuBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseMenuBtn.TextSize = 13
    CloseMenuBtn.ZIndex = 5

    local BottomBar = Instance.new("Frame")
    BottomBar.Parent = MainFrame
    BottomBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    BottomBar.BorderSizePixel = 0
    BottomBar.Position = UDim2.new(0, 8, 1, -38)
    BottomBar.Size = UDim2.new(1, -16, 0, 30)
    BottomBar.ZIndex = 3
    ApplyMultiStroke(BottomBar)

    local TabsContainer = Instance.new("Frame")
    TabsContainer.Parent = BottomBar
    TabsContainer.BackgroundTransparency = 1
    TabsContainer.Size = UDim2.new(1, 0, 1, 0)
    TabsContainer.ZIndex = 4

    local TabLayout = Instance.new("UIListLayout")
    TabLayout.Parent = TabsContainer
    TabLayout.FillDirection = Enum.FillDirection.Horizontal
    TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    TabLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local LeftVisualPanel = Instance.new("Frame")
    LeftVisualPanel.Parent = MainFrame
    LeftVisualPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    LeftVisualPanel.BorderSizePixel = 0
    LeftVisualPanel.Position = UDim2.new(0, 8, 0, 41)
    LeftVisualPanel.Size = UDim2.new(0, 288, 0, 283)
    LeftVisualPanel.ZIndex = 3
    ApplyMultiStroke(LeftVisualPanel)

    local RightVisualPanel = Instance.new("Frame")
    RightVisualPanel.Parent = MainFrame
    RightVisualPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    RightVisualPanel.BorderSizePixel = 0
    RightVisualPanel.Position = UDim2.new(0, 304, 0, 41)
    RightVisualPanel.Size = UDim2.new(0, 288, 0, 283)
    RightVisualPanel.ZIndex = 3
    ApplyMultiStroke(RightVisualPanel)

    local ContentArea = Instance.new("Frame")
    ContentArea.Parent = MainFrame
    ContentArea.BackgroundTransparency = 1 
    ContentArea.Position = UDim2.new(0, 8, 0, 41)
    ContentArea.Size = UDim2.new(1, -16, 0, 283)
    ContentArea.ZIndex = 4 

    -- COLOR PICKER WINDOW (Глобальное для всего UI)
    local ColorPickerWindow = Instance.new("Frame")
    ColorPickerWindow.Parent = LunarGui 
    ColorPickerWindow.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    ColorPickerWindow.BorderSizePixel = 1
    ColorPickerWindow.Size = UDim2.new(0, 170, 0, 130)
    ColorPickerWindow.Visible = false
    ColorPickerWindow.ZIndex = 1000 
    ColorPickerWindow.Active = true 
    ApplyMultiStroke(ColorPickerWindow)

    local ColorMap = Instance.new("ImageLabel")
    ColorMap.Parent = ColorPickerWindow
    ColorMap.Size = UDim2.new(0, 110, 0, 110)
    ColorMap.Position = UDim2.new(0, 10, 0, 10)
    ColorMap.BackgroundColor3 = Color3.fromRGB(255, 0, 0) 
    ColorMap.Image = "rbxassetid://4155801252"
    ColorMap.ZIndex = 1001

    local PickerCircle = Instance.new("Frame")
    PickerCircle.Parent = ColorMap
    PickerCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    PickerCircle.Size = UDim2.new(0, 6, 0, 6)
    PickerCircle.Position = UDim2.new(1, -3, 0, -3)
    PickerCircle.ZIndex = 1002
    Instance.new("UICorner", PickerCircle).CornerRadius = UDim.new(1, 0)

    local HueSliderBg = Instance.new("Frame")
    HueSliderBg.Parent = ColorPickerWindow
    HueSliderBg.Size = UDim2.new(0, 15, 0, 110)
    HueSliderBg.Position = UDim2.new(0, 130, 0, 10)
    HueSliderBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    HueSliderBg.ZIndex = 1001

    local HueGradient = Instance.new("UIGradient", HueSliderBg)
    HueGradient.Rotation = 90
    HueGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.16, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
    })

    local HueSelector = Instance.new("Frame")
    HueSelector.Parent = HueSliderBg
    HueSelector.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    HueSelector.BorderColor3 = Color3.fromRGB(0, 0, 0)
    HueSelector.Size = UDim2.new(1, 4, 0, 4)
    HueSelector.Position = UDim2.new(0, -2, 0, -2)
    HueSelector.ZIndex = 1002

    local currentHue, currentSaturation, currentValue = 0, 1, 1
    local targetColorBtn = nil
    local targetColorCallback = nil

    local function UpdateColorOutput()
        local computedColor = Color3.fromHSV(currentHue, currentSaturation, currentValue)
        ColorMap.BackgroundColor3 = Color3.fromHSV(currentHue, 1, 1)
        if targetColorBtn then 
            targetColorBtn.BackgroundColor3 = computedColor 
            if targetColorCallback then
                targetColorCallback(computedColor)
            end
        end
    end

    HueSliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingHue = true
            local percent = math.clamp((input.Position.Y - HueSliderBg.AbsolutePosition.Y) / HueSliderBg.AbsoluteSize.Y, 0, 1)
            HueSelector.Position = UDim2.new(0, -2, percent, -2)
            currentHue = 1 - percent
            UpdateColorOutput()
        end
    end)

    ColorMap.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingMap = true
            local percentX = math.clamp((input.Position.X - ColorMap.AbsolutePosition.X) / ColorMap.AbsoluteSize.X, 0, 1)
            local percentY = math.clamp((input.Position.Y - ColorMap.AbsolutePosition.Y) / ColorMap.AbsoluteSize.Y, 0, 1)
            PickerCircle.Position = UDim2.new(percentX, -3, percentY, -3)
            currentSaturation = percentX
            currentValue = 1 - percentY
            UpdateColorOutput()
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if draggingHue then
                local percent = math.clamp((input.Position.Y - HueSliderBg.AbsolutePosition.Y) / HueSliderBg.AbsoluteSize.Y, 0, 1)
                HueSelector.Position = UDim2.new(0, -2, percent, -2)
                currentHue = 1 - percent
                UpdateColorOutput()
            elseif draggingMap then
                local percentX = math.clamp((input.Position.X - ColorMap.AbsolutePosition.X) / ColorMap.AbsoluteSize.X, 0, 1)
                local percentY = math.clamp((input.Position.Y - ColorMap.AbsolutePosition.Y) / ColorMap.AbsoluteSize.Y, 0, 1)
                PickerCircle.Position = UDim2.new(percentX, -3, percentY, -3)
                currentSaturation = percentX
                currentValue = 1 - percentY
                UpdateColorOutput()
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingHue, draggingMap = false, false
        end
    end)

    UserInputService.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and ColorPickerWindow.Visible then
            local pos = input.Position
            local cpPos = ColorPickerWindow.AbsolutePosition
            local cpSize = ColorPickerWindow.AbsoluteSize
            if pos.X < cpPos.X or pos.X > (cpPos.X + cpSize.X) or pos.Y < cpPos.Y or pos.Y > (cpPos.Y + cpSize.Y) then
                if targetColorBtn then
                    local bPos = targetColorBtn.AbsolutePosition
                    local bSize = targetColorBtn.AbsoluteSize
                    if pos.X >= bPos.X and pos.X <= (bPos.X + bSize.X) and pos.Y >= bPos.Y and pos.Y <= (bPos.Y + bSize.Y) then return end
                end
                ColorPickerWindow.Visible = false
            end
        end
    end)

    -- KEYBIND WINDOW
    local KeybindList = Instance.new("Frame")
    KeybindList.Name = "KeybindList"
    KeybindList.Parent = LunarGui
    KeybindList.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    KeybindList.BorderSizePixel = 0
    KeybindList.Position = UDim2.new(0, 20, 0.5, -50) 
    KeybindList.Size = UDim2.new(0, 170, 0, 20)
    KeybindList.Active = true
    KeybindList.Draggable = true
    KeybindList.ZIndex = 1
    KeybindList.ClipsDescendants = true 
    ApplyMultiStroke(KeybindList)

    local KBStripe = Instance.new("Frame", KeybindList)
    KBStripe.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    KBStripe.Size = UDim2.new(1, 0, 0, 2)
    KBStripe.ZIndex = 2

    local KBTitle = Instance.new("TextLabel", KeybindList)
    KBTitle.BackgroundTransparency = 1
    KBTitle.Size = UDim2.new(1, 0, 0, 20)
    KBTitle.Font = Enum.Font.GothamBold
    KBTitle.Text = "keybinds"
    KBTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    KBTitle.TextSize = 11 
    KBTitle.ZIndex = 2

    local KBContainer = Instance.new("Frame", KeybindList)
    KBContainer.BackgroundTransparency = 1
    KBContainer.Position = UDim2.new(0, 0, 0, 22) 
    KBContainer.Size = UDim2.new(1, 0, 1, -22)
    KBContainer.ZIndex = 2

    local KBLayout = Instance.new("UIListLayout", KBContainer)
    KBLayout.SortOrder = Enum.SortOrder.LayoutOrder
    KBLayout.Padding = UDim.new(0, 2) 
    
    KBLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        KeybindList.Size = UDim2.new(0, 170, 0, 22 + KBLayout.AbsoluteContentSize.Y + 4)
    end)
    
    local isMenuOpen = true
    local lastMenuPosition = MainFrame.Position
    local targetMenuSize = UDim2.new(0, 600, 0, 370)
    OpenButton.Visible = false 

    local function ToggleMenu()
        isMenuOpen = not isMenuOpen
        local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        if isMenuOpen then
            local targetX = OpenButton.AbsolutePosition.X + (OpenButton.AbsoluteSize.X / 2)
            local targetY = OpenButton.AbsolutePosition.Y + (OpenButton.AbsoluteSize.Y / 2)
            MainFrame.Position = UDim2.new(0, targetX, 0, targetY)
            MainFrame.Size = UDim2.new(0, 0, 0, 0)
            MainFrame.Visible = true
            OpenButton.Visible = false
            TweenService:Create(MainFrame, tweenInfo, {Size = targetMenuSize, Position = lastMenuPosition}):Play()
        else
            lastMenuPosition = MainFrame.Position
            local targetX = OpenButton.AbsolutePosition.X + (OpenButton.AbsoluteSize.X / 2)
            local targetY = OpenButton.AbsolutePosition.Y + (OpenButton.AbsoluteSize.Y / 2)
            local closeTween = TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0, targetX, 0, targetY)})
            closeTween:Play()
            closeTween.Completed:Connect(function()
                if not isMenuOpen then
                    MainFrame.Visible = false
                    OpenButton.Visible = true
                end
            end)
        end
    end
    CloseMenuBtn.MouseButton1Click:Connect(ToggleMenu)
    OpenButton.MouseButton1Click:Connect(ToggleMenu)

    local Tabs = {}
    local tabCount = 0

    local WindowObj = {}
    
    function WindowObj:CreateTab(name)
        tabCount = tabCount + 1
        local TabBtn = Instance.new("TextButton")
        TabBtn.Name = name
        TabBtn.Parent = TabsContainer
        TabBtn.BackgroundTransparency = 1
        TabBtn.Size = UDim2.new(0.2, 0, 1, 0)
        TabBtn.Font = Enum.Font.GothamBold
        TabBtn.Text = string.lower(name)
        TabBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
        TabBtn.TextSize = 13
        TabBtn.LayoutOrder = tabCount
        TabBtn.ZIndex = 5

        local TabPage = Instance.new("Frame")
        TabPage.Name = name .. "Page"
        TabPage.Parent = ContentArea
        TabPage.BackgroundTransparency = 1
        TabPage.Size = UDim2.new(1, 0, 1, 0)
        TabPage.Visible = false
        TabPage.ZIndex = 5

        Tabs[name] = {Button = TabBtn, Page = TabPage}

        TabBtn.MouseButton1Click:Connect(function()
            for tabName, tabData in pairs(Tabs) do
                tabData.Page.Visible = false
                local defCol = Color3.fromRGB(150, 150, 150)
                tabData.Button.TextColor3 = defCol
                tabData.Button:SetAttribute("OrigText", defCol)
            end
            TabPage.Visible = true
            local actCol = Color3.fromRGB(255, 255, 255)
            TabBtn.TextColor3 = actCol
            TabBtn:SetAttribute("OrigText", actCol)
            if typeof(TransformColor) == "function" and lastTheme then ApplyTheme(lastTheme) end
        end)

        if tabCount == 1 then
            TabPage.Visible = true
            TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end

        local TabObj = {}
        
        function TabObj:CreateSection(title, side)
            local Section = Instance.new("Frame")
            Section.Parent = TabPage
            Section.BackgroundTransparency = 1
            Section.Size = UDim2.new(0.5, -24, 1, -20)
            Section.ZIndex = 5
            
            if side == "Left" then
                Section.Position = UDim2.new(0, 10, 0, 10)
            else
                Section.Position = UDim2.new(0.5, 14, 0, 10)
            end

            local TitleContainer = Instance.new("Frame")
            TitleContainer.Parent = Section
            TitleContainer.BackgroundTransparency = 1
            TitleContainer.Size = UDim2.new(1, 0, 0, 2)
            TitleContainer.ZIndex = 5

            local SectionTitle = Instance.new("TextLabel")
            SectionTitle.Parent = TitleContainer
            SectionTitle.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
            SectionTitle.BorderSizePixel = 0
            SectionTitle.Size = UDim2.new(0, 0, 0, 14)
            SectionTitle.AutomaticSize = Enum.AutomaticSize.X 
            SectionTitle.Position = UDim2.new(0, 12, 0, -17) 
            SectionTitle.Font = Enum.Font.GothamBold
            SectionTitle.Text = "  " .. title .. "  "
            SectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
            SectionTitle.TextSize = 13
            SectionTitle.ZIndex = 6

            local ScrollFrame = Instance.new("ScrollingFrame")
            ScrollFrame.Parent = Section
            ScrollFrame.BackgroundTransparency = 1
            ScrollFrame.Size = UDim2.new(1, 0, 1, 0)
            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
            ScrollFrame.ScrollBarThickness = 0 
            ScrollFrame.BorderSizePixel = 0
            ScrollFrame.ZIndex = 5

            local SectionLayout = Instance.new("UIListLayout")
            SectionLayout.Parent = ScrollFrame
            SectionLayout.SortOrder = Enum.SortOrder.LayoutOrder
            SectionLayout.Padding = UDim.new(0, 5)

            SectionLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, SectionLayout.AbsoluteContentSize.Y + 5)
            end)

            local SectionObj = {}
            local order = 0

            function SectionObj:GetContainer()
                return ScrollFrame
            end

            function SectionObj:CreateToggle(text, hasColorPicker, callback, colorCallback)
                order = order + 1
                local ToggleFrame = Instance.new("Frame")
                ToggleFrame.Parent = ScrollFrame
                ToggleFrame.BackgroundTransparency = 1
                ToggleFrame.Size = UDim2.new(1, 0, 0, 18)
                ToggleFrame.LayoutOrder = order
                ToggleFrame.ZIndex = 6

                local Checkbox = Instance.new("TextButton")
                Checkbox.Parent = ToggleFrame
                Checkbox.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                Checkbox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Checkbox.BorderSizePixel = 1
                Checkbox.Size = UDim2.new(0, 14, 0, 14)
                Checkbox.Position = UDim2.new(0, 0, 0.5, -7)
                Checkbox.Text = ""
                Checkbox.ZIndex = 7

                local InnerBox = Instance.new("Frame")
                InnerBox.Parent = Checkbox
                InnerBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                InnerBox.BorderSizePixel = 0
                InnerBox.Position = UDim2.new(0, 2, 0, 2)
                InnerBox.Size = UDim2.new(1, -4, 1, -4)
                InnerBox.Visible = false
                InnerBox.ZIndex = 8

                local Label = Instance.new("TextLabel")
                Label.Parent = ToggleFrame
                Label.BackgroundTransparency = 1
                Label.Position = UDim2.new(0, 22, 0, 0)
                Label.Size = UDim2.new(1, -25, 1, 0)
                Label.Font = Enum.Font.GothamBold
                Label.Text = text
                Label.TextColor3 = Color3.fromRGB(220, 220, 220)
                Label.TextSize = 13
                Label.TextXAlignment = Enum.TextXAlignment.Left
                Label.ZIndex = 7

                local state = false
                Checkbox.MouseButton1Click:Connect(function()
                    state = not state
                    InnerBox.Visible = state
                    local newCol = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 220)
                    Label.TextColor3 = newCol
                    Label:SetAttribute("OrigText", newCol) 
                    if typeof(TransformColor) == "function" and lastTheme then ApplyTheme(lastTheme) end
                    if callback then callback(state) end
                end)

                local ColorPickerBtn = nil
                if hasColorPicker then
                    ColorPickerBtn = Instance.new("TextButton")
                    ColorPickerBtn.Parent = ToggleFrame
                    ColorPickerBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    ColorPickerBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    ColorPickerBtn.BorderSizePixel = 1
                    ColorPickerBtn.Size = UDim2.new(0, 14, 0, 14)
                    ColorPickerBtn.Text = ""
                    ColorPickerBtn.ZIndex = 8
                    
                    local textBounds = game:GetService("TextService"):GetTextSize(text, 13, Enum.Font.GothamBold, Vector2.new(1000, 18))
                    ColorPickerBtn.Position = UDim2.new(0, 22 + textBounds.X + 8, 0.5, -7)
                    
                    ColorPickerBtn.MouseButton1Click:Connect(function()
                        if ColorPickerWindow.Visible and targetColorBtn == ColorPickerBtn then
                            ColorPickerWindow.Visible = false
                        else
                            targetColorBtn = ColorPickerBtn
                            targetColorCallback = colorCallback
                            local h, s, v = ColorPickerBtn.BackgroundColor3:ToHSV()
                            currentHue, currentSaturation, currentValue = h, s, v
                            HueSelector.Position = UDim2.new(0, -2, 1 - h, -2)
                            PickerCircle.Position = UDim2.new(s, -3, 1 - v, -3)
                            ColorMap.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                            ColorPickerWindow.Position = UDim2.new(0, ColorPickerBtn.AbsolutePosition.X + 22, 0, ColorPickerBtn.AbsolutePosition.Y - 10)
                            ColorPickerWindow.Visible = true
                        end
                    end)
                end

                local function ForceSetState(newState)
                    state = newState
                    InnerBox.Visible = state
                    local newCol = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 220)
                    Label.TextColor3 = newCol
                    Label:SetAttribute("OrigText", newCol)
                    if typeof(TransformColor) == "function" and lastTheme then ApplyTheme(lastTheme) end
                    if callback then callback(state) end
                end
                
                ValexConfig.Elements[text] = {
                    Type = "Toggle",
                    Get = function() return state end,
                    Set = ForceSetState,
                    HasColor = hasColorPicker,
                    GetColor = function() return ColorPickerBtn and ColorPickerBtn.BackgroundColor3 or Color3.new(1,1,1) end,
                    SetColor = function(col) 
                        if ColorPickerBtn then 
                            ColorPickerBtn.BackgroundColor3 = col 
                            if colorCallback then colorCallback(col) end
                        end 
                    end
                }
            end

            function SectionObj:CreateSlider(text, min, max, default, isFloat, callback)
                order = order + 1
                local SliderFrame = Instance.new("Frame", ScrollFrame)
                SliderFrame.BackgroundTransparency = 1
                SliderFrame.Size = UDim2.new(1, 0, 0, 30)
                SliderFrame.LayoutOrder = order
                SliderFrame.ZIndex = 6

                local Label = Instance.new("TextLabel", SliderFrame)
                Label.BackgroundTransparency = 1
                Label.Size = UDim2.new(1, 0, 0, 14)
                Label.Font = Enum.Font.GothamBold
                Label.Text = text
                Label.TextColor3 = Color3.fromRGB(220, 220, 220)
                Label.TextSize = 13
                Label.TextXAlignment = Enum.TextXAlignment.Left
                Label.ZIndex = 7

                local ValueLabel = Instance.new("TextLabel", SliderFrame)
                ValueLabel.BackgroundTransparency = 1
                ValueLabel.Size = UDim2.new(0, 40, 0, 14)
                ValueLabel.Position = UDim2.new(1, -40, 0, 0)
                ValueLabel.Font = Enum.Font.GothamBold
                ValueLabel.Text = tostring(default)
                ValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                ValueLabel.TextSize = 13
                ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
                ValueLabel.ZIndex = 7

                local SliderBg = Instance.new("Frame", SliderFrame)
                SliderBg.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
                SliderBg.BorderColor3 = Color3.fromRGB(0, 0, 0)
                SliderBg.Size = UDim2.new(1, 0, 0, 8)
                SliderBg.Position = UDim2.new(0, 0, 0, 20)
                SliderBg.ZIndex = 7
                
                local SliderButton = Instance.new("TextButton", SliderBg) 
                SliderButton.BackgroundTransparency = 1
                SliderButton.Size = UDim2.new(1, 0, 1, 0)
                SliderButton.Text = ""
                SliderButton.ZIndex = 10

                local Fill = Instance.new("Frame", SliderBg)
                Fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Fill.BorderSizePixel = 0
                Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
                Fill.ZIndex = 8

                local Dragger = Instance.new("Frame", Fill)
                Dragger.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Dragger.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Dragger.BorderSizePixel = 1
                Dragger.Size = UDim2.new(0, 6, 0, 12)
                Dragger.Position = UDim2.new(1, -3, 0.5, -6)
                Dragger.ZIndex = 9

                local dragging = false
                local function updateSlider(input)
                    local percent = math.clamp((input.Position.X - SliderBg.AbsolutePosition.X) / SliderBg.AbsoluteSize.X, 0, 1)
                    local value = min + (max - min) * percent
                    value = isFloat and (math.round(value * 100) / 100) or math.round(value)
                    Fill.Size = UDim2.new(percent, 0, 1, 0)
                    ValueLabel.Text = tostring(value)
                    if callback then callback(value) end
                end

                SliderButton.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        updateSlider(input)
                    end
                end)

                UserInputService.InputChanged:Connect(function(input)
                    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        updateSlider(input)
                    end
                end)

                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = false
                    end
                end)

                ValexConfig.Elements[text] = { 
                    Type = "Slider", 
                    Get = function() return tonumber(ValueLabel.Text) end, 
                    Set = function(val)
                        local percent = math.clamp((val - min) / (max - min), 0, 1)
                        Fill.Size = UDim2.new(percent, 0, 1, 0)
                        ValueLabel.Text = tostring(val)
                        if callback then callback(val) end
                    end 
                }
            end

            function SectionObj:CreateDropdown(text, options, defaultText, callback)
                order = order + 1
                local DropFrame = Instance.new("Frame", ScrollFrame)
                DropFrame.BackgroundTransparency = 1
                DropFrame.Size = UDim2.new(1, 0, 0, 40)
                DropFrame.LayoutOrder = order
                DropFrame.ZIndex = 10 

                local Label = Instance.new("TextLabel", DropFrame)
                Label.BackgroundTransparency = 1
                Label.Size = UDim2.new(1, 0, 0, 14)
                Label.Font = Enum.Font.GothamBold
                Label.Text = text
                Label.TextColor3 = Color3.fromRGB(220, 220, 220)
                Label.TextSize = 13
                Label.TextXAlignment = Enum.TextXAlignment.Left
                Label.ZIndex = 11

                local DropButton = Instance.new("TextButton", DropFrame)
                DropButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                DropButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
                DropButton.BorderSizePixel = 1
                DropButton.Size = UDim2.new(1, 0, 0, 20)
                DropButton.Position = UDim2.new(0, 0, 0, 18)
                DropButton.Text = "  " .. defaultText
                DropButton.Font = Enum.Font.GothamBold
                DropButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                DropButton.TextSize = 12
                DropButton.TextXAlignment = Enum.TextXAlignment.Left
                DropButton.ZIndex = 12

                local Arrow = Instance.new("TextLabel", DropButton)
                Arrow.BackgroundTransparency = 1
                Arrow.Size = UDim2.new(0, 20, 1, 0)
                Arrow.Position = UDim2.new(1, -20, 0, 0)
                Arrow.Font = Enum.Font.GothamBold
                Arrow.Text = "▼"
                Arrow.TextColor3 = Color3.fromRGB(150, 150, 150)
                Arrow.TextSize = 10
                Arrow.ZIndex = 13
                
                local OptionsContainer = Instance.new("Frame", DropButton)
                OptionsContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                OptionsContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
                OptionsContainer.BorderSizePixel = 1
                OptionsContainer.Size = UDim2.new(1, 0, 0, 0)
                OptionsContainer.Position = UDim2.new(0, 0, 1, 1)
                OptionsContainer.ClipsDescendants = true
                OptionsContainer.ZIndex = 500 
                
                local OptionsLayout = Instance.new("UIListLayout", OptionsContainer)
                OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder

                local isOpen = false
                local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                
                for i, optionText in ipairs(options) do
                    local OptBtn = Instance.new("TextButton", OptionsContainer)
                    OptBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                    OptBtn.BorderSizePixel = 0
                    OptBtn.Size = UDim2.new(1, 0, 0, 20)
                    OptBtn.Text = "  " .. optionText
                    OptBtn.Font = Enum.Font.GothamBold
                    OptBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
                    OptBtn.TextSize = 12
                    OptBtn.TextXAlignment = Enum.TextXAlignment.Left
                    OptBtn.ZIndex = 501
                    
                    OptBtn.MouseButton1Click:Connect(function()
                        DropButton.Text = "  " .. optionText
                        isOpen = false
                        TweenService:Create(OptionsContainer, tweenInfo, {Size = UDim2.new(1, 0, 0, 0)}):Play()
                        TweenService:Create(Arrow, tweenInfo, {Rotation = 0}):Play()
                        DropFrame.ZIndex = 10
                        if callback then callback(optionText) end
                    end)
                end

                DropButton.MouseButton1Click:Connect(function()
                    isOpen = not isOpen
                    if isOpen then
                        DropFrame.ZIndex = 100 
                    else
                        task.delay(0.2, function() if not isOpen then DropFrame.ZIndex = 10 end end)
                    end
                    TweenService:Create(OptionsContainer, tweenInfo, {Size = isOpen and UDim2.new(1, 0, 0, #options * 20) or UDim2.new(1, 0, 0, 0)}):Play()
                    TweenService:Create(Arrow, tweenInfo, {Rotation = isOpen and 180 or 0}):Play()
                end)

                ValexConfig.Elements[text] = { 
                    Type = "Dropdown", 
                    Get = function() return string.sub(DropButton.Text, 3) end, 
                    Set = function(opt) DropButton.Text = "  " .. opt if callback then callback(opt) end end 
                }
            end

            function SectionObj:CreateActionRow(text1, text2, callback1, callback2)
                order = order + 1
                local Row = Instance.new("Frame", ScrollFrame)
                Row.BackgroundTransparency = 1
                Row.Size = UDim2.new(1, 0, 0, 24)
                Row.LayoutOrder = order
                Row.ZIndex = 6

                local function CreateBtn(txt, isRight, cb)
                    local Btn = Instance.new("TextButton", Row)
                    Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                    Btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    Btn.BorderSizePixel = 1
                    Btn.Size = UDim2.new(0.5, -4, 1, 0)
                    Btn.Position = isRight and UDim2.new(0.5, 4, 0, 0) or UDim2.new(0, 0, 0, 0)
                    Btn.Font = Enum.Font.GothamBold
                    Btn.Text = txt
                    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
                    Btn.TextSize = 12
                    Btn.ZIndex = 7
                    Btn.AutoButtonColor = false 

                    Btn.MouseEnter:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(40, 40, 40), lastTheme) or Color3.fromRGB(40, 40, 40), TextColor3 = TransformColor and TransformColor(Color3.fromRGB(255, 255, 255), lastTheme) or Color3.fromRGB(255, 255, 255)}):Play() end)
                    Btn.MouseLeave:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(20, 20, 20), lastTheme) or Color3.fromRGB(20, 20, 20), TextColor3 = TransformColor and TransformColor(Color3.fromRGB(220, 220, 220), lastTheme) or Color3.fromRGB(220, 220, 220)}):Play() end)
                    Btn.MouseButton1Down:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.05), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(55, 55, 55), lastTheme) or Color3.fromRGB(55, 55, 55), TextSize = 11}):Play() end)
                    Btn.MouseButton1Up:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.1), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(40, 40, 40), lastTheme) or Color3.fromRGB(40, 40, 40), TextSize = 12}):Play() end)
                    if cb then Btn.MouseButton1Click:Connect(cb) end
                end

                CreateBtn(text1, false, callback1)
                CreateBtn(text2, true, callback2)
            end

            function SectionObj:CreateSingleButton(text, callback)
                order = order + 1
                local Btn = Instance.new("TextButton", ScrollFrame)
                Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                Btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Btn.BorderSizePixel = 1
                Btn.Size = UDim2.new(1, 0, 0, 24)
                Btn.LayoutOrder = order
                Btn.Font = Enum.Font.GothamBold
                Btn.Text = text
                Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
                Btn.TextSize = 12
                Btn.ZIndex = 7
                Btn.AutoButtonColor = false

                Btn.MouseEnter:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(40, 40, 40), lastTheme) or Color3.fromRGB(40, 40, 40), TextColor3 = TransformColor and TransformColor(Color3.fromRGB(255, 255, 255), lastTheme) or Color3.fromRGB(255, 255, 255)}):Play() end)
                Btn.MouseLeave:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(20, 20, 20), lastTheme) or Color3.fromRGB(20, 20, 20), TextColor3 = TransformColor and TransformColor(Color3.fromRGB(220, 220, 220), lastTheme) or Color3.fromRGB(220, 220, 220)}):Play() end)
                Btn.MouseButton1Down:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.05), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(55, 55, 55), lastTheme) or Color3.fromRGB(55, 55, 55), TextSize = 11}):Play() end)
                Btn.MouseButton1Up:Connect(function() TweenService:Create(Btn, TweenInfo.new(0.1), {BackgroundColor3 = TransformColor and TransformColor(Color3.fromRGB(40, 40, 40), lastTheme) or Color3.fromRGB(40, 40, 40), TextSize = 12}):Play() end)
                if callback then Btn.MouseButton1Click:Connect(callback) end
            end
            
            function SectionObj:CreateBind(text, defaultKey, callback)
                order = order + 1
                local BindRow = Instance.new("Frame", ScrollFrame)
                BindRow.BackgroundTransparency = 1
                BindRow.Size = UDim2.new(1, 0, 0, 24)
                BindRow.LayoutOrder = order
                BindRow.ZIndex = 6

                local BindLabel = Instance.new("TextLabel", BindRow)
                BindLabel.BackgroundTransparency = 1
                BindLabel.Size = UDim2.new(0.6, 0, 1, 0)
                BindLabel.Font = Enum.Font.GothamBold
                BindLabel.Text = text
                BindLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
                BindLabel.TextSize = 13
                BindLabel.TextXAlignment = Enum.TextXAlignment.Left
                BindLabel.ZIndex = 7

                local BindBtn = Instance.new("TextButton", BindRow)
                BindBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                BindBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
                BindBtn.BorderSizePixel = 1
                BindBtn.Position = UDim2.new(0.6, 0, 0, 2)
                BindBtn.Size = UDim2.new(0.4, 0, 1, -4)
                BindBtn.Font = Enum.Font.GothamBold
                BindBtn.Text = defaultKey.Name
                BindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                BindBtn.TextSize = 11
                BindBtn.ZIndex = 7
                
                local MenuBindItem = Instance.new("TextLabel", KBContainer)
                MenuBindItem.BackgroundTransparency = 1
                MenuBindItem.Size = UDim2.new(1, -10, 0, 16) 
                MenuBindItem.Position = UDim2.new(0, 5, 0, 0)
                MenuBindItem.Font = Enum.Font.GothamBold
                MenuBindItem.Text = " " .. text .. ": [" .. defaultKey.Name .. "]" 
                MenuBindItem.TextColor3 = Color3.fromRGB(200, 200, 200)
                MenuBindItem.TextSize = 11
                MenuBindItem.TextXAlignment = Enum.TextXAlignment.Left
                MenuBindItem.TextTruncate = Enum.TextTruncate.AtEnd 
                MenuBindItem.ZIndex = 2

                local isBinding = false
                local currentBind = defaultKey
                
                BindBtn.MouseButton1Click:Connect(function()
                    isBinding = true
                    BindBtn.Text = "..."
                end)

                UserInputService.InputBegan:Connect(function(input, gameProcessed)
                    if isBinding and input.UserInputType == Enum.UserInputType.Keyboard then
                        currentBind = input.KeyCode
                        BindBtn.Text = currentBind.Name
                        MenuBindItem.Text = " " .. text .. ": [" .. currentBind.Name .. "]"
                        isBinding = false
                    elseif input.KeyCode == currentBind and not gameProcessed then
                        local isTyping = UserInputService:GetFocusedTextBox() ~= nil
                        if not isTyping and callback then
                            callback()
                        end
                    end
                end)
            end
            
            function SectionObj:CreateTextBox(placeholder)
                order = order + 1
                local Frame = Instance.new("Frame", ScrollFrame)
                Frame.BackgroundTransparency = 1
                Frame.Size = UDim2.new(1, 0, 0, 26)
                Frame.LayoutOrder = order
                Frame.ZIndex = 6
                local TextBox = Instance.new("TextBox", Frame)
                TextBox.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                TextBox.BorderSizePixel = 1
                TextBox.Size = UDim2.new(1, 0, 1, 0)
                TextBox.Font = Enum.Font.GothamBold
                TextBox.PlaceholderText = placeholder
                TextBox.Text = ""
                TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextBox.TextSize = 12
                TextBox.ZIndex = 7
                TextBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
                return TextBox
            end
            
            function SectionObj:CreateConfigList()
                order = order + 1
                local ListFrame = Instance.new("Frame", ScrollFrame)
                ListFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
                ListFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
                ListFrame.BorderSizePixel = 1
                ListFrame.Size = UDim2.new(1, 0, 0, 120)
                ListFrame.LayoutOrder = order
                ListFrame.ZIndex = 6
                local Scroll = Instance.new("ScrollingFrame", ListFrame)
                Scroll.BackgroundTransparency = 1
                Scroll.Size = UDim2.new(1, -4, 1, -4)
                Scroll.Position = UDim2.new(0, 2, 0, 2)
                Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                Scroll.ScrollBarThickness = 2
                Scroll.ScrollBarImageColor3 = Color3.fromRGB(50, 50, 50)
                Scroll.BorderSizePixel = 0
                Scroll.ZIndex = 7
                local Layout = Instance.new("UIListLayout", Scroll)
                Layout.SortOrder = Enum.SortOrder.LayoutOrder
                Layout.Padding = UDim.new(0, 2)
                Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() Scroll.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 2) end)
                return Scroll
            end

            return SectionObj
        end
        return TabObj
    end

    local SettingsTab = WindowObj:CreateTab("Settings")
    local ConfigLeft = SettingsTab:CreateSection("config", "Left")
    local MenuHudRight = SettingsTab:CreateSection("menu-hud design", "Right")

    local ConfigInput = ConfigLeft:CreateTextBox("Config name...")
    local ConfigScrollList = ConfigLeft:CreateConfigList()
    local SelectedConfig = ""

    local function RefreshConfigList()
        for _, child in ipairs(ConfigScrollList:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        if not listfiles then return end
        local files = listfiles(ValexConfig.FolderName)
        for i, file in ipairs(files) do
            local configName = file:match("([^/]+)%.json$") or file:match("([^%\\]+)%.json$")
            if configName then
                local ItemBtn = Instance.new("TextButton", ConfigScrollList)
                ItemBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                ItemBtn.BorderSizePixel = 0
                ItemBtn.Size = UDim2.new(1, 0, 0, 22)
                ItemBtn.Font = Enum.Font.GothamBold
                ItemBtn.Text = "  " .. configName
                ItemBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
                ItemBtn.TextSize = 12
                ItemBtn.TextXAlignment = Enum.TextXAlignment.Left
                ItemBtn.ZIndex = 8
                ItemBtn.MouseButton1Click:Connect(function()
                    SelectedConfig = configName
                    ConfigInput.Text = configName
                    for _, v in ipairs(ConfigScrollList:GetChildren()) do
                        if v:IsA("TextButton") then
                            v.TextColor3 = Color3.fromRGB(200, 200, 200)
                            v.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                            v:SetAttribute("OrigText", Color3.fromRGB(200, 200, 200))
                            v:SetAttribute("OrigBg", Color3.fromRGB(15, 15, 15))
                        end
                    end
                    ItemBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    ItemBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                    ItemBtn:SetAttribute("OrigText", Color3.fromRGB(255, 255, 255))
                    ItemBtn:SetAttribute("OrigBg", Color3.fromRGB(30, 30, 30))
                    if TransformColor and lastTheme then ApplyTheme(lastTheme) end
                end)
            end
        end
    end

    ConfigLeft:CreateSingleButton("Create Config", function()
        local name = ConfigInput.Text
        if name == "" then return end
        local dataToSave = {}
        for key, element in pairs(ValexConfig.Elements) do
            if element.Type == "Toggle" then
                dataToSave[key] = { Value = element.Get() }
                if element.HasColor then
                    local col = element.GetColor()
                    dataToSave[key].Color = {col.R, col.G, col.B}
                end
            else
                dataToSave[key] = { Value = element.Get() }
            end
        end
        if writefile then
            local success, encoded = pcall(function() return HttpService:JSONEncode(dataToSave) end)
            if success then
                writefile(ValexConfig.FolderName .. "/" .. name .. ".json", encoded)
                RefreshConfigList()
            end
        end
    end)

    ConfigLeft:CreateActionRow("Load Config", "Delete Config", function()
        local name = ConfigInput.Text
        if name == "" then name = SelectedConfig end
        if name == "" then return end
        local path = ValexConfig.FolderName .. "/" .. name .. ".json"
        if isfile and isfile(path) and readfile then
            local success, decoded = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
            if success and type(decoded) == "table" then
                for key, savedData in pairs(decoded) do
                    local element = ValexConfig.Elements[key]
                    if element then
                        element.Set(savedData.Value)
                        if element.HasColor and savedData.Color then element.SetColor(Color3.new(savedData.Color[1], savedData.Color[2], savedData.Color[3])) end
                    end
                end
            end
        end
    end, function()
        local name = ConfigInput.Text
        if name == "" then name = SelectedConfig end
        if name == "" then return end
        local path = ValexConfig.FolderName .. "/" .. name .. ".json"
        if isfile and isfile(path) and delfile then
            delfile(path)
            ConfigInput.Text = ""
            SelectedConfig = ""
            RefreshConfigList()
        end
    end)
    RefreshConfigList()

    MenuHudRight:CreateDropdown("Select theme", {"Default", "Skeet", "Fatality"}, "Default", function(opt) end)
    MenuHudRight:CreateBind("Menu Open", Enum.KeyCode.L, ToggleMenu)
    MenuHudRight:CreateToggle("Keybinds Visibility", false, function(state) KeybindList.Visible = state end)
    ValexConfig.Elements["Keybinds Visibility"].Set(true)

    local function TagOriginalColors(element)
        if element:IsA("GuiObject") or element:IsA("UIStroke") then
            if not element:GetAttribute("OrigBg") then pcall(function() element:SetAttribute("OrigBg", element.BackgroundColor3) end) end
            if not element:GetAttribute("OrigBorder") then pcall(function() element:SetAttribute("OrigBorder", element.BorderColor3) end) end
            if element:IsA("TextLabel") or element:IsA("TextButton") or element:IsA("TextBox") then
                if not element:GetAttribute("OrigText") then pcall(function() element:SetAttribute("OrigText", element.TextColor3) end) end
            end
            if element:IsA("UIStroke") then
                if not element:GetAttribute("OrigColor") then pcall(function() element:SetAttribute("OrigColor", element.Color) end) end
            end
        end
    end

    for _, v in ipairs(LunarGui:GetDescendants()) do TagOriginalColors(v) end
    LunarGui.DescendantAdded:Connect(TagOriginalColors)

    TransformColor = function(origColor, theme)
        if typeof(origColor) ~= "Color3" then return origColor end 
        
        if theme == "Default" then return origColor end
        local r, g, b = math.round(origColor.R * 255), math.round(origColor.G * 255), math.round(origColor.B * 255)
        local brightness = (r + g + b) / 3
        if theme == "Skeet" then
            if origColor == Color3.fromRGB(255, 255, 255) or brightness > 120 then return Color3.fromRGB(105, 255, 45)
            elseif origColor == Color3.fromRGB(150, 150, 150) then return Color3.fromRGB(80, 160, 50) end
        elseif theme == "Fatality" then
            if brightness < 60 then return Color3.fromRGB(math.clamp(r, 0, 255), math.clamp(g, 0, 255), math.clamp(b + 35, 0, 255))
            elseif origColor == Color3.fromRGB(255, 255, 255) or brightness > 120 then return Color3.fromRGB(218, 22, 85)
            elseif origColor == Color3.fromRGB(150, 150, 150) then return Color3.fromRGB(155, 45, 85) end
        end
        return origColor
    end

    function ApplyTheme(theme)
        for _, v in ipairs(LunarGui:GetDescendants()) do
            if v:IsDescendantOf(ColorPickerWindow) or v == ColorPickerWindow or v.Name == "ColorPickerBtn" then continue end
            if v:IsA("GuiObject") or v:IsA("UIStroke") then
                pcall(function()
                    if v:GetAttribute("OrigBg") then v.BackgroundColor3 = TransformColor(v:GetAttribute("OrigBg"), theme) end
                    if v:GetAttribute("OrigBorder") then v.BorderColor3 = TransformColor(v:GetAttribute("OrigBorder"), theme) end
                    if v:GetAttribute("OrigText") then v.TextColor3 = TransformColor(v:GetAttribute("OrigText"), theme) end
                    if v:GetAttribute("OrigColor") and v:IsA("UIStroke") then v.Color = TransformColor(v:GetAttribute("OrigColor"), theme) end
                end)
            end
        end
    end

    task.spawn(function()
        while task.wait(0.1) do
            local currentTheme = ValexConfig.Elements["Select theme"] and ValexConfig.Elements["Select theme"].Get() or "Default"
            if currentTheme ~= lastTheme then lastTheme = currentTheme ApplyTheme(currentTheme) end
        end
    end)

    return WindowObj
end

return ValexLibrary

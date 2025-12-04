--// B8 Library – Created by josivania
--// Completona, bonita, moderna e profissional

local B8 = {}

local Tween = game:GetService("TweenService")

--== Criar ScreenGui ==--
function B8:CreateWindow(config)
    local Settings = {
        Name = config.Name or "B8 Library",
    }

    local GUI = Instance.new("ScreenGui", game.CoreGui)
    GUI.ResetOnSpawn = false

    local Main = Instance.new("Frame", GUI)
    Main.Size = UDim2.new(0, 600, 0, 400)
    Main.Position = UDim2.new(0.5, -300, 0.5, -200)
    Main.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Main.Active = true
    Main.Draggable = true

    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

    local Top = Instance.new("Frame", Main)
    Top.Size = UDim2.new(1, 0, 0, 45)
    Top.BackgroundColor3 = Color3.fromRGB(35, 35, 40)

    Instance.new("UICorner", Top).CornerRadius = UDim.new(0, 12)

    local Title = Instance.new("TextLabel", Top)
    Title.Size = UDim2.new(1, 0, 1, 0)
    Title.BackgroundTransparency = 1
    Title.Text = Settings.Name
    Title.Font = Enum.Font.GothamBold
    Title.TextColor3 = Color3.new(1,1,1)
    Title.TextScaled = true

    local Tabs = Instance.new("Frame", Main)
    Tabs.Size = UDim2.new(0, 140, 1, -55)
    Tabs.Position = UDim2.new(0, 15, 0, 55)
    Tabs.BackgroundColor3 = Color3.fromRGB(30,30,35)
    Instance.new("UICorner", Tabs).CornerRadius = UDim.new(0, 10)

    local List = Instance.new("UIListLayout", Tabs)
    List.Padding = UDim.new(0, 8)
    List.SortOrder = Enum.SortOrder.LayoutOrder

    local Content = Instance.new("Frame", Main)
    Content.Size = UDim2.new(0, 420, 1, -55)
    Content.Position = UDim2.new(0, 170, 0, 55)
    Content.BackgroundColor3 = Color3.fromRGB(20,20,25)
    Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

    B8._Pages = {}
    B8._Content = Content
    B8._Tabs = Tabs
    B8._GUI = GUI

    return B8
end

--== Criar Aba ==--
function B8:CreateTab(name)
    local TabBtn = Instance.new("TextButton", self._Tabs)
    TabBtn.Size = UDim2.new(1, -10, 0, 40)
    TabBtn.Text = name
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.TextScaled = true
    TabBtn.BackgroundColor3 = Color3.fromRGB(40,40,45)
    TabBtn.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 8)

    local Page = Instance.new("ScrollingFrame", self._Content)
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.CanvasSize = UDim2.new(0,0,0,0)
    Page.Visible = false
    Page.ScrollBarThickness = 4
    Page.BackgroundTransparency = 1

    local Layout = Instance.new("UIListLayout", Page)
    Layout.Padding = UDim.new(0, 10)

    self._Pages[name] = Page

    TabBtn.MouseButton1Click:Connect(function()
        for _, pg in pairs(self._Pages) do
            pg.Visible = false
        end
        Page.Visible = true
    end)

    return Page
end

--== BOTÃO ==--
function B8:CreateButton(page, text, callback)
    local Btn = Instance.new("TextButton", page)
    Btn.Size = UDim2.new(1, -20, 0, 45)
    Btn.Text = text
    Btn.Font = Enum.Font.Gotham
    Btn.TextScaled = true
    Btn.BackgroundColor3 = Color3.fromRGB(45,45,55)
    Btn.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)

    Btn.MouseButton1Click:Connect(function()
        callback()
        Tween:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(90,50,120)}):Play()
        task.wait(0.2)
        Tween:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45,45,55)}):Play()
    end)
end

--== TOGGLE ==--
function B8:CreateToggle(page, text, callback)
    local Frame = Instance.new("Frame", page)
    Frame.Size = UDim2.new(1, -20, 0, 45)
    Frame.BackgroundColor3 = Color3.fromRGB(45,45,55)
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Frame)
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = Enum.Font.Gotham
    Label.TextScaled = true
    Label.TextColor3 = Color3.new(1,1,1)

    local Toggle = Instance.new("TextButton", Frame)
    Toggle.Size = UDim2.new(0.25, 0, 0.7, 0)
    Toggle.Position = UDim2.new(0.73, 0, 0.15, 0)
    Toggle.Text = "OFF"
    Toggle.Font = Enum.Font.GothamBold
    Toggle.TextScaled = true
    Toggle.BackgroundColor3 = Color3.fromRGB(140,40,40)
    Toggle.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 8)

    local state = false

    Toggle.MouseButton1Click:Connect(function()
        state = not state

        if state then
            Toggle.Text = "ON"
            Toggle.BackgroundColor3 = Color3.fromRGB(40,140,40)
        else
            Toggle.Text = "OFF"
            Toggle.BackgroundColor3 = Color3.fromRGB(140,40,40)
        end

        callback(state)
    end)
end

--== INPUT ==--
function B8:CreateInput(page, text, callback)
    local Box = Instance.new("TextBox", page)
    Box.Size = UDim2.new(1, -20, 0, 45)
    Box.PlaceholderText = text
    Box.Font = Enum.Font.Gotham
    Box.TextScaled = true
    Box.Text = ""
    Box.BackgroundColor3 = Color3.fromRGB(50,50,60)
    Box.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 8)

    Box.FocusLost:Connect(function(enter)
        if enter then callback(Box.Text) end
    end)
end

--== SLIDER ==--
function B8:CreateSlider(page, text, min, max, callback)
    local Frame = Instance.new("Frame", page)
    Frame.Size = UDim2.new(1, -20, 0, 60)
    Frame.BackgroundColor3 = Color3.fromRGB(45,45,55)
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Frame)
    Label.Size = UDim2.new(1, 0, 0.4, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = Enum.Font.GothamBold
    Label.TextScaled = true
    Label.TextColor3 = Color3.new(1,1,1)

    local Slide = Instance.new("Frame", Frame)
    Slide.Size = UDim2.new(1, -20, 0, 10)
    Slide.Position = UDim2.new(0, 10, 0.55, 0)
    Slide.BackgroundColor3 = Color3.fromRGB(80,80,90)
    Instance.new("UICorner", Slide).CornerRadius = UDim.new(0, 5)

    local Fill = Instance.new("Frame", Slide)
    Fill.Size = UDim2.new(0, 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(120,80,200)
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(0, 5)

    local Mouse = game.Players.LocalPlayer:GetMouse()

    Slide.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local Conn
            Conn = game:GetService("RunService").RenderStepped:Connect(function()
                local percent = math.clamp((Mouse.X - Slide.AbsolutePosition.X) / Slide.AbsoluteSize.X, 0, 1)
                Fill.Size = UDim2.new(percent, 0, 1, 0)
                callback(math.floor(min + (max - min) * percent))
            end)

            Slide.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then
                    Conn:Disconnect()
                end
            end)
        end
    end)
end

return B8

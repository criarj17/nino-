--[[
    Menu - Tema Azul/Preto - DUELIST (Modificado)
    LocalScript para Roblox - 2026
    RSHIFT = abrir/fechar totalmente | Tecla Z = Toggle ESP Box | Tecla X = Toggle Tracers
--]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

-- Cores do tema do menu
local COR_FUNDO = Color3.fromRGB(10, 10, 15)
local COR_TOPO = Color3.fromRGB(0, 30, 70)
local COR_AZUL = Color3.fromRGB(0, 110, 255)
local COR_AZUL_ESCURO = Color3.fromRGB(0, 60, 130)
local COR_TEXTO = Color3.fromRGB(230, 230, 230)
local COR_ABA_INATIVA = Color3.fromRGB(18, 18, 26)
local COR_ROSA = Color3.fromRGB(255, 20, 147) -- Nova cor dos botões ON

-- Variáveis globais de controle
local headSize = 0
local headTransparency = 0
local espBoxEnabled = false
local espNameEnabled = false
local espHealthEnabled = false
local tracersEnabled = false
local highlightEnabled = false
local tracersOrigin = "Bottom"

-- Cores independentes para cada elemento visual
local corBox = Color3.fromRGB(255, 255, 255)
local corName = Color3.fromRGB(255, 255, 255)
local corTracer = Color3.fromRGB(255, 255, 255)
local corHighlight = Color3.fromRGB(255, 20, 147)

-- Armazenamento de desenhos (Drawing API) e Highlights
local espObjects = {}
local highlightObjects = {}

if playerGui:FindFirstChild("DuelistMenu") then
    playerGui.DuelistMenu:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DuelistMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 460, 0, 320)
main.Position = UDim2.new(0.5, -230, 0.5, -160)
main.BackgroundColor3 = COR_FUNDO
main.BorderSizePixel = 0
main.Active = true
main.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = COR_AZUL
stroke.Thickness = 1.5
stroke.Parent = main

local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 14, 20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 8, 14)),
})
mainGradient.Rotation = 90
mainGradient.Parent = main

local sombra = Instance.new("ImageLabel")
sombra.Name = "Sombra"
sombra.BackgroundTransparency = 1
sombra.Image = "rbxassetid://1316045217"
sombra.ImageColor3 = Color3.fromRGB(0, 0, 0)
sombra.ImageTransparency = 0.4
sombra.ScaleType = Enum.ScaleType.Slice
sombra.SliceCenter = Rect.new(10, 10, 118, 118)
sombra.Size = UDim2.new(1, 40, 1, 40)
sombra.Position = UDim2.new(0, -20, 0, -20)
sombra.ZIndex = -1
sombra.Parent = main

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = COR_TOPO
topBar.BorderSizePixel = 0
topBar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 8)
topCorner.Parent = topBar

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "DUELIST"
title.TextColor3 = COR_AZUL
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

local minBtn = Instance.new("TextButton")
minBtn.Name = "MinimizeButton"
minBtn.Size = UDim2.new(0, 30, 0, 30)
minBtn.Position = UDim2.new(1, -75, 0, 5)
minBtn.BackgroundColor3 = COR_FUNDO
minBtn.Text = "-"
minBtn.TextColor3 = COR_TEXTO
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseButton"
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = COR_FUNDO
closeBtn.Text = "X"
closeBtn.TextColor3 = COR_TEXTO
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

local tabList = Instance.new("Frame")
tabList.Name = "TabList"
tabList.Size = UDim2.new(0, 110, 1, -50)
tabList.Position = UDim2.new(0, 10, 0, 45)
tabList.BackgroundTransparency = 1
tabList.Parent = main

local tabListLayout = Instance.new("UIListLayout")
tabListLayout.Padding = UDim.new(0, 6)
tabListLayout.Parent = tabList

local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -135, 1, -50)
content.Position = UDim2.new(0, 130, 0, 45)
content.BackgroundColor3 = COR_ABA_INATIVA
content.BorderSizePixel = 0
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 6)
contentCorner.Parent = content

local abas = {"Combat", "Visual", "Player", "Config", "Misc"}
local paginas = {}
local botoesAba = {}

local function selecionarAba(nomeSelecionado)
    for nome, pagina in pairs(paginas) do
        pagina.Visible = (nome == nomeSelecionado)
    end
    for nome, botao in pairs(botoesAba) do
        if nome == nomeSelecionado then
            botao.BackgroundColor3 = COR_AZUL_ESCURO
            botao.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            botao.BackgroundColor3 = COR_ABA_INATIVA
            botao.TextColor3 = COR_TEXTO
        end
    end
end

for i, nomeAba in ipairs(abas) do
    local botao = Instance.new("TextButton")
    botao.Name = nomeAba
    botao.Size = UDim2.new(1, 0, 0, 34)
    botao.BackgroundColor3 = COR_ABA_INATIVA
    botao.Text = nomeAba
    botao.TextColor3 = COR_TEXTO
    botao.Font = Enum.Font.Gotham
    botao.TextSize = 14
    botao.LayoutOrder = i
    botao.Parent = tabList

    local botaoCorner = Instance.new("UICorner")
    botaoCorner.CornerRadius = UDim.new(0, 6)
    botaoCorner.Parent = botao

    botoesAba[nomeAba] = botao

    local pagina = Instance.new("ScrollingFrame")
    pagina.Name = nomeAba .. "Page"
    pagina.Size = UDim2.new(1, -16, 1, -16)
    pagina.Position = UDim2.new(0, 8, 0, 8)
    pagina.BackgroundTransparency = 1
    pagina.BorderSizePixel = 0
    pagina.ScrollBarThickness = 4
    pagina.CanvasSize = UDim2.new(0, 0, 0, 0)
    pagina.AutomaticCanvasSize = Enum.AutomaticSize.Y
    pagina.Visible = false
    pagina.Parent = content

    local paginaLayout = Instance.new("UIListLayout")
    paginaLayout.Padding = UDim.new(0, 8)
    paginaLayout.Parent = pagina

    paginas[nomeAba] = pagina

    botao.MouseButton1Click:Connect(function()
        selecionarAba(nomeAba)
    end)
end

selecionarAba(abas[1])

-- ===== CONSTRUTORES DE ELEMENTOS (TOGGLES ROSA E LINHAS DE CORES) =====

local function criarLinhaDeCores(pagina, aoMudarCor)
    local frameCores = Instance.new("Frame")
    frameCores.Size = UDim2.new(1, 0, 0, 16)
    frameCores.BackgroundTransparency = 1
    frameCores.Parent = pagina

    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Padding = UDim.new(0, 4)
    layout.Parent = frameCores

    local listaCores = {
        Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 20, 147), Color3.fromRGB(0, 255, 150),
        Color3.fromRGB(0, 150, 255), Color3.fromRGB(255, 230, 0), Color3.fromRGB(180, 50, 255),
        Color3.fromRGB(255, 100, 0), Color3.fromRGB(0, 255, 255)
    }

    for _, cor in ipairs(listaCores) do
        local btnCor = Instance.new("TextButton")
        btnCor.Size = UDim2.new(0, 14, 0, 14)
        btnCor.BackgroundColor3 = cor
        btnCor.Text = ""
        btnCor.Parent = frameCores
        local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 3) c.Parent = btnCor
        btnCor.MouseButton1Click:Connect(function() aoMudarCor(cor) end)
    end
end

local function criarToggleNativo(pagina, texto, estadoInicial, aoAlternar)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 26)
    frame.BackgroundTransparency = 1
    frame.Parent = pagina

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -60, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = texto
    label.TextColor3 = COR_TEXTO
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 40, 0, 20)
    btn.Position = UDim2.new(1, -40, 0.5, -10)
    btn.BackgroundColor3 = estadoInicial and COR_ROSA or COR_FUNDO -- Modificado para Rosa
    btn.Text = estadoInicial and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.Parent = frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn

    local estado = estadoInicial
    btn.MouseButton1Click:Connect(function()
        estado = not estado
        btn.BackgroundColor3 = estado and COR_ROSA or COR_FUNDO
        btn.Text = estado and "ON" or "OFF"
        aoAlternar(estado)
    end)
    return function(novoEstado)
        estado = novoEstado
        btn.BackgroundColor3 = estado and COR_ROSA or COR_FUNDO
        btn.Text = estado and "ON" or "OFF"
    end
end

local function criarSliderNativo(pagina, nome, min, max, inc, inicial, aoMudar)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 36)
    frame.BackgroundTransparency = 1
    frame.Parent = pagina

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 14)
    label.BackgroundTransparency = 1
    label.Text = nome .. ": " .. tostring(inicial)
    label.TextColor3 = COR_TEXTO
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local barraFundo = Instance.new("Frame")
    barraFundo.Size = UDim2.new(1, 0, 0, 6)
    barraFundo.Position = UDim2.new(0, 0, 0, 20)
    barraFundo.BackgroundColor3 = COR_ABA_INATIVA
    barraFundo.Parent = frame

    local barraFundoCorner = Instance.new("UICorner")
    barraFundoCorner.CornerRadius = UDim.new(1, 0)
    barraFundoCorner.Parent = barraFundo

    local barraPreenchida = Instance.new("Frame")
    local pctInicial = (inicial - min) / (max - min)
    barraPreenchida.Size = UDim2.new(pctInicial, 0, 1, 0)
    barraPreenchida.BackgroundColor3 = COR_AZUL
    barraPreenchida.BorderSizePixel = 0
    barraPreenchida.Parent = barraFundo

    local barraPreenchidaCorner = Instance.new("UICorner")
    barraPreenchidaCorner.CornerRadius = UDim.new(1, 0)
    barraPreenchidaCorner.Parent = barraPreenchida

    local arrastando = false
    local function atualizar(posX)
        local escala = math.clamp((posX - barraFundo.AbsolutePosition.X) / barraFundo.AbsoluteSize.X, 0, 1)
        local valorBruto = min + (escala * (max - min))
        local valorFinal = math.round(valorBruto / inc) * inc
        valorFinal = math.clamp(valorFinal, min, max)
        
        barraPreenchida.Size = UDim2.new((valorFinal - min) / (max - min), 0, 1, 0)
        label.Text = nome .. ": " .. tostring(valorFinal)
        aoMudar(valorFinal)
    end

    barraFundo.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastando = true
            atualizar(input.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if arrastando and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            atualizar(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastando = false
        end
    end)
end

-- ===== LÓGICA DE HITBOX (CORRIGIDA - NÃO CONGELA MAIS OS JOGADORES) =====
local function aplicarModificacoes()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("Head") then
            local head = p.Character.Head
            -- Redimensiona sem quebrar as juntas motoras originais do personagem
            if headSize > 0 then
                head.Size = Vector3.new(headSize, headSize, headSize)
                head.CanCollide = false
            else
                head.Size = Vector3.new(2, 1, 1)
            end
            head.Transparency = headTransparency
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        aplicarModificacoes()
    end
end)


-- ===== ABA COMBAT =====
local paginaCombat = paginas["Combat"]

criarSliderNativo(paginaCombat, "Tamanho Proporcional da Cabeça", 0, 30, 1, 0, function(Value)
    headSize = Value
    aplicarModificacoes()
end)

criarSliderNativo(paginaCombat, "Transparência da Cabeça (%)", 0, 100, 5, 0, function(Value)
    headTransparency = Value / 100
    aplicarModificacoes()
end)


-- ===== ABA VISUAL =====
local paginaVisual = paginas["Visual"]

-- Linha de cores sobre o ESP Box L
criarLinhaDeCores(paginaVisual, function(c) corBox = c end)
local toggleBox = criarToggleNativo(paginaVisual, "Ativar ESP Box (Tipo L)", false, function(v) espBoxEnabled = v end)

-- Linha de cores sobre o ESP Name
criarLinhaDeCores(paginaVisual, function(c) corName = c end)
criarToggleNativo(paginaVisual, "Ativar ESP Name (Nomes)", false, function(v) espNameEnabled = v end)

-- Mantido indicador textual interno e adicionado controle do visual
criarToggleNativo(paginaVisual, "Ativar ESP Health (Indicadores de Vida)", false, function(v) espHealthEnabled = v end)

-- Linha de cores sobre o Tracer
criarLinhaDeCores(paginaVisual, function(c) corTracer = c end)
local toggleTracer = criarToggleNativo(paginaVisual, "Ativar Tracers", false, function(v) tracersEnabled = v end)

-- Seleção de Origem do Tracer
local btnOrigem = Instance.new("TextButton")
btnOrigem.Size = UDim2.new(1, 0, 0, 24)
btnOrigem.BackgroundColor3 = COR_FUNDO
btnOrigem.Text = "Origem Tracer: Baixo (Bottom)"
btnOrigem.TextColor3 = COR_AZUL
btnOrigem.Font = Enum.Font.GothamBold
btnOrigem.TextSize = 12
btnOrigem.Parent = paginaVisual
btnOrigem.MouseButton1Click:Connect(function()
    if tracersOrigin == "Bottom" then tracersOrigin = "Top" btnOrigem.Text = "Origem Tracer: Cima (Top)"
    else tracersOrigin = "Bottom" btnOrigem.Text = "Origem Tracer: Baixo (Bottom)" end
end)

-- Linha de cores sobre o Highlight transparente
criarLinhaDeCores(paginaVisual, function(c) corHighlight = c end)
criarToggleNativo(paginaVisual, "Ativar Highlight (Contorno Translúcido)", false, function(v) highlightEnabled = v end)


-- ===== TECLAS Z E X PARA CONTROLE =====
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.Z then
        espBoxEnabled = not espBoxEnabled
        toggleBox(espBoxEnabled)
    elseif input.KeyCode == Enum.KeyCode.X then
        tracersEnabled = not tracersEnabled
        toggleTracer(tracersEnabled)
    end
end)


-- ===== LÓGICA DE RENDERIZAÇÃO PRECISÃO TOTAL (DRAWING API) =====
local function criarDesenhosCache(p)
    if espObjects[p] then return end
    
    local cantos = {}
    for i = 1, 8 do
        local l = Drawing.new("Line")
        l.Thickness = 1
        l.Visible = false
        cantos[i] = l
    end

    local hLineBg = Drawing.new("Line") hLineBg.Thickness = 2 hLineBg.Color = Color3.fromRGB(0,0,0) hLineBg.Visible = false
    local hLineFr = Drawing.new("Line") hLineFr.Thickness = 1.5 hLineFr.Visible = false

    local tLine = Drawing.new("Line") tLine.Thickness = 1 tLine.Visible = false
    local txtName = Drawing.new("Text") txtName.Size = 13 txtName.Center = true txtName.Outline = true txtName.Visible = false
    local txtHealth = Drawing.new("Text") txtHealth.Size = 12 txtHealth.Center = true txtHealth.Outline = true txtHealth.Visible = false

    espObjects[p] = {
        Cantos = cantos, 
        Tracer = tLine, 
        NameText = txtName, 
        HealthText = txtHealth,
        HealthBarBg = hLineBg,
        HealthBarFr = hLineFr
    }
end

local function limparDesenhos(p)
    if espObjects[p] then
        for _, l in ipairs(espObjects[p].Cantos) do l:Destroy() end
        espObjects[p].Tracer:Destroy()
        espObjects[p].NameText:Destroy()
        espObjects[p].HealthText:Destroy()
        espObjects[p].HealthBarBg:Destroy()
        espObjects[p].HealthBarFr:Destroy()
        espObjects[p] = nil
    end
    if highlightObjects[p] then
        highlightObjects[p]:Destroy()
        highlightObjects[p] = nil
    end
end

RunService.RenderStepped:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            criarDesenhosCache(p)
            local objetos = espObjects[p]
            local char = p.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")

            -- Gerenciador do Highlight Dinâmico Nível Engine
            if char and highlightEnabled and hum and hum.Health > 0 then
                if not highlightObjects[p] then
                    local hl = Instance.new("Highlight")
                    hl.Name = "DuelistHL"
                    hl.FillTransparency = 0.85 -- Praticamente transparente no meio
                    hl.OutlineTransparency = 0 -- Totalmente visível ao redor
                    hl.Parent = char
                    highlightObjects[p] = hl
                end
                highlightObjects[p].OutlineColor = corHighlight
                highlightObjects[p].FillColor = corHighlight
            else
                if highlightObjects[p] then
                    highlightObjects[p]:Destroy()
                    highlightObjects[p] = nil
                end
            end

            if hrp and hum and hum.Health > 0 then
                local pos, naTela = camera:WorldToViewportPoint(hrp.Position)
                
                -- CÁLCULO PRE_FIXADO DO CORPO E ALONGADO EXCLUSIVAMENTE PARA BAIXO
                local topoBox = camera:WorldToViewportPoint(hrp.Position + Vector3.new(0, 2.5, 0))
                local baseBox = camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 4.0, 0)) -- Alongado para baixo
                local altura = math.abs(topoBox.Y - baseBox.Y)
                local largura = altura / 1.6
                
                local x = pos.X - largura / 2
                local y = pos.Y - (altura * 0.4) -- Ajuste de ancoramento para prender no peito/ombro fixa
                local tLength = largura / 4

                -- Atualiza cores dinâmicas das paletas
                for i = 1, 8 do objetos.Cantos[i].Color = corBox end
                objetos.Tracer.Color = corTracer
                objetos.NameText.Color = corName

                if espBoxEnabled and naTela then
                    local cantos = objetos.Cantos
                    -- Canto Superior Esquerdo
                    cantos[1].From = Vector2.new(x, y) cantos[1].To = Vector2.new(x + tLength, y)
                    cantos[2].From = Vector2.new(x, y) cantos[2].To = Vector2.new(x, y + tLength)
                    -- Canto Superior Direito
                    cantos[3].From = Vector2.new(x + largura, y) cantos[3].To = Vector2.new(x + largura - tLength, y)
                    cantos[4].From = Vector2.new(x + largura, y) cantos[4].To = Vector2.new(x + largura, y + tLength)
                    -- Canto Inferior Esquerdo
                    cantos[5].From = Vector2.new(x, y + altura) cantos[5].To = Vector2.new(x + tLength, y + altura)
               cantos[6].From = Vector2.new(x, y + altura) cantos[6].To = Vector2.new(x, y + altura - tLength)
                    -- Canto Inferior Direito
                    cantos[7].From = Vector2.new(x + largura, y + altura) cantos[7].To = Vector2.new(x + largura - tLength, y + altura)
                    cantos[8].From = Vector2.new(x + largura, y + altura) cantos[8].To = Vector2.new(x + largura, y + altura - tLength)

                    for i = 1, 8 do cantos[i].Visible = true end

                    -- BARRA DE VIDA VERTICAL COMPLETA COLADA AO LADO DO BOX
                    local hpPct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                    local barX = x - 5
                    objetos.HealthBarBg.From = Vector2.new(barX, y)
                    objetos.HealthBarBg.To = Vector2.new(barX, y + altura)
                    objetos.HealthBarBg.Visible = true

                    objetos.HealthBarFr.From = Vector2.new(barX, y + altura)
                    objetos.HealthBarFr.To = Vector2.new(barX, y + altura - (altura * hpPct))
                    objetos.HealthBarFr.Color = Color3.fromHSV(hpPct * 0.3, 1, 1)
                    objetos.HealthBarFr.Visible = true
                else
                    for i = 1, 8 do objetos.Cantos[i].Visible = false end
                    objetos.HealthBarBg.Visible = false
                    objetos.HealthBarFr.Visible = false
                end

                if espNameEnabled and naTela then
                    objetos.NameText.Text = p.Name
                    objetos.NameText.Position = Vector2.new(pos.X, y - 16)
                    objetos.NameText.Visible = true
                else
                    objetos.NameText.Visible = false
                end

                if espHealthEnabled and naTela then
                    objetos.HealthText.Text = "[" .. math.floor(hum.Health) .. " HP]"
                    objetos.HealthText.Color = Color3.fromHSV(hum.Health / hum.MaxHealth * 0.3, 1, 1)
                    objetos.HealthText.Position = Vector2.new(pos.X, y + altura + 4)
                    objetos.HealthText.Visible = true
                else
                    objetos.HealthText.Visible = false
                end

                if tracersEnabled and naTela then
                    if tracersOrigin == "Bottom" then
                        objetos.Tracer.From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
                    else
                        objetos.Tracer.From = Vector2.new(camera.ViewportSize.X / 2, 0)
                    end
                    objetos.Tracer.To = Vector2.new(pos.X, pos.Y)
                    objetos.Tracer.Visible = true
                else
                    objetos.Tracer.Visible = false
                end
            else
                for i = 1, 8 do objetos.Cantos[i].Visible = false end
                objetos.Tracer.Visible = false
                objetos.NameText.Visible = false
                objetos.HealthText.Visible = false
                objetos.HealthBarBg.Visible = false
                objetos.HealthBarFr.Visible = false
            end
        end
    end
end)

Players.PlayerRemoving:Connect(limparDesenhos)


-- ===== ABA CONFIG =====
local paginaConfig = paginas["Config"]

local labelCor = Instance.new("TextLabel")
labelCor.Size = UDim2.new(1, 0, 0, 22)
labelCor.BackgroundTransparency = 1
labelCor.Text = "Personalização Geral do Menu:"
labelCor.TextColor3 = COR_TEXTO
labelCor.Font = Enum.Font.GothamBold
labelCor.TextSize = 12
labelCor.TextXAlignment = Enum.TextXAlignment.Left
labelCor.Parent = paginaConfig

-- Linha com todas as cores para personalizar cada elemento do menu
criarLinhaDeCores(paginaConfig, function(novaCor)
    COR_AZUL = novaCor
    stroke.Color = novaCor
    title.TextColor3 = novaCor
    COR_AZUL_ESCURO = Color3.new(novaCor.R * 0.5, novaCor.G * 0.5, novaCor.B * 0.5)
    for nome, botao in pairs(botoesAba) do
        if paginas[nome].Visible then
            botao.BackgroundColor3 = COR_AZUL_ESCURO
        end
    end
end)


-- ===== ABA PLAYER (DEIXADA COMPLETAMENTE VAZIA CONFORME PEDIDO) =====
local paginaPlayer = paginas["Player"]


-- ===== ABA MISC =====
local paginaMisc = paginas["Misc"]
if paginaMisc then
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundTransparency = 1
    card.Parent = paginaMisc
    local icone = Instance.new("TextLabel")
    icone.Size = UDim2.new(1, 0, 0, 40)
    icone.Position = UDim2.new(0, 0, 0.5, -40)
    icone.BackgroundTransparency = 1
    icone.Text = "✨"
    icone.TextSize = 30
    icone.Font = Enum.Font.GothamBold
    icone.Parent = card
    local texto = Instance.new("TextLabel")
    texto.Size = UDim2.new(1, -20, 0, 24)
    texto.Position = UDim2.new(0, 10, 0.5, 4)
    texto.BackgroundTransparency = 1
    texto.Text = "Em breve: extras"
    texto.TextColor3 = COR_TEXTO
    texto.Font = Enum.Font.Gotham
    texto.TextSize = 14
    texto.Parent = card
end

-- Funcionalidades Nativa de Controle de Janela
closeBtn.MouseButton1Click:Connect(function() main.Visible = false end)

local minimizado = false
local alturaOriginal = main.Size
minBtn.MouseButton1Click:Connect(function()
    minimizado = not minimizado
    if minimizado then
        main.Size = UDim2.new(alturaOriginal.X.Scale, alturaOriginal.X.Offset, 0, 40)
        tabList.Visible = false
        content.Visible = false
        minBtn.Text = "+"
    else
        main.Size = alturaOriginal
        tabList.Visible = true
        content.Visible = true
        minBtn.Text = "-"
    end
end)

local dragging, dragStart, startPos
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then main.Visible = not main.Visible end
end)

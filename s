<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Глобальная Стратегия 3D - Захват территорий</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #0c0c2e, #1a1a4a, #2d1b69);
            color: #fff;
            min-height: 100vh;
            overflow: hidden;
        }
        
        .game-container {
            display: grid;
            grid-template-columns: 300px 1fr 350px;
            grid-template-rows: 80px 1fr 120px;
            height: 100vh;
            gap: 1px;
            background: rgba(255, 255, 255, 0.1);
        }
        
        /* Header */
        .header {
            grid-column: 1 / -1;
            background: linear-gradient(90deg, #1a1a4a, #2d1b69);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
            border-bottom: 2px solid #00ffff;
            box-shadow: 0 0 20px rgba(0, 255, 255, 0.3);
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: #00ffff;
            text-shadow: 0 0 10px rgba(0, 255, 255, 0.7);
        }
        
        .game-time {
            font-size: 18px;
            color: #ffcc00;
        }
        
        /* Left Panel */
        .left-panel {
            background: rgba(16, 16, 40, 0.95);
            border-right: 1px solid #00ffff;
            padding: 20px;
            overflow-y: auto;
        }
        
        /* 3D Map Container */
        .map-container {
            position: relative;
            background: radial-gradient(circle at center, #1a2a6c, #0c0c2e);
            overflow: hidden;
        }
        
        #globe3d {
            width: 100%;
            height: 100%;
        }
        
        .map-overlay {
            position: absolute;
            top: 20px;
            left: 20px;
            background: rgba(0, 0, 0, 0.7);
            padding: 15px;
            border-radius: 10px;
            border: 1px solid #00ffff;
        }
        
        /* Right Panel */
        .right-panel {
            background: rgba(16, 16, 40, 0.95);
            border-left: 1px solid #00ffff;
            padding: 20px;
            overflow-y: auto;
        }
        
        /* Bottom Panel */
        .bottom-panel {
            grid-column: 1 / -1;
            background: rgba(20, 20, 50, 0.95);
            border-top: 2px solid #00ffff;
            display: flex;
            align-items: center;
            padding: 0 20px;
            gap: 20px;
            box-shadow: 0 -5px 20px rgba(0, 0, 0, 0.5);
        }
        
        /* Common Components */
        .panel-section {
            background: rgba(30, 30, 60, 0.6);
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
            border: 1px solid rgba(0, 255, 255, 0.3);
        }
        
        .section-title {
            color: #00ffff;
            font-size: 16px;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        /* Country Cards */
        .country-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 10px;
        }
        
        .country-card {
            background: linear-gradient(135deg, #2d1b69, #1a1a4a);
            border-radius: 8px;
            padding: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 1px solid transparent;
        }
        
        .country-card:hover {
            transform: translateY(-2px);
            border-color: #00ffff;
            box-shadow: 0 5px 15px rgba(0, 255, 255, 0.2);
        }
        
        .country-card.selected {
            border-color: #ffcc00;
            background: linear-gradient(135deg, #3d2b79, #2a2a5a);
            box-shadow: 0 0 20px rgba(255, 204, 0, 0.3);
        }
        
        /* Stats */
        .stats-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
        
        .stat-item {
            background: rgba(0, 0, 0, 0.3);
            padding: 10px;
            border-radius: 6px;
            text-align: center;
        }
        
        .stat-value {
            font-size: 18px;
            font-weight: bold;
            color: #ffcc00;
            margin-top: 5px;
        }
        
        /* Progress Bars */
        .progress-bar {
            height: 8px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 4px;
            margin-top: 5px;
            overflow: hidden;
        }
        
        .progress {
            height: 100%;
            border-radius: 4px;
        }
        
        .progress.stability { background: linear-gradient(90deg, #ff4444, #ffcc00, #44ff44); }
        .progress.technology { background: linear-gradient(90deg, #8844ff, #4488ff); }
        .progress.economy { background: linear-gradient(90deg, #ff8844, #ffcc44); }
        
        /* Action Buttons */
        .action-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
        
        .action-btn {
            background: linear-gradient(135deg, #1a2a6c, #2d1b69);
            border: none;
            color: white;
            padding: 12px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 12px;
        }
        
        .action-btn:hover {
            background: linear-gradient(135deg, #2a3a7c, #3d2b79);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 255, 255, 0.2);
        }
        
        .action-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            transform: none;
        }
        
        .action-btn.war {
            background: linear-gradient(135deg, #8B0000, #B22222);
        }
        
        .action-btn.conquer {
            background: linear-gradient(135deg, #FF8C00, #FF4500);
        }
        
        .action-btn.primary {
            background: linear-gradient(135deg, #00ffff, #0099cc);
            color: #0c0c2e;
            font-weight: bold;
        }
        
        /* Tabs */
        .tabs {
            display: flex;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 6px;
            padding: 4px;
            margin-bottom: 15px;
        }
        
        .tab {
            flex: 1;
            padding: 8px;
            text-align: center;
            cursor: pointer;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        
        .tab.active {
            background: #00ffff;
            color: #0c0c2e;
            font-weight: bold;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        /* Event Log */
        .event-log {
            max-height: 200px;
            overflow-y: auto;
        }
        
        .event {
            padding: 8px;
            margin-bottom: 5px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 4px;
            border-left: 3px solid #00ffff;
            font-size: 12px;
        }
        
        .event.war { border-left-color: #ff4444; }
        .event.trade { border-left-color: #ffcc00; }
        .event.diplomacy { border-left-color: #44ff44; }
        .event.economy { border-left-color: #8844ff; }
        .event.development { border-left-color: #44aaff; }
        .event.conquest { border-left-color: #FF4500; }
        
        /* 3D Controls */
        .controls-3d {
            position: absolute;
            bottom: 140px;
            right: 20px;
            display: flex;
            gap: 10px;
        }
        
        .control-btn {
            width: 40px;
            height: 40px;
            background: rgba(0, 0, 0, 0.7);
            border: 1px solid #00ffff;
            color: #00ffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .control-btn:hover {
            background: rgba(0, 255, 255, 0.2);
            transform: scale(1.1);
        }
        
        /* Resource Display */
        .resources {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .resource {
            text-align: center;
            padding: 10px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 6px;
        }
        
        .resource-value {
            font-size: 16px;
            font-weight: bold;
            color: #ffcc00;
        }
        
        /* Notification */
        .notification {
            position: fixed;
            top: 100px;
            right: 20px;
            background: rgba(0, 0, 0, 0.9);
            padding: 15px;
            border-radius: 8px;
            border-left: 4px solid #ffcc00;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.5);
            transform: translateX(400px);
            transition: transform 0.3s ease;
            z-index: 1000;
        }
        
        .notification.show {
            transform: translateX(0);
        }
        
        /* Mini Map */
        .mini-map {
            position: absolute;
            bottom: 140px;
            left: 20px;
            width: 150px;
            height: 150px;
            background: rgba(0, 0, 0, 0.7);
            border: 2px solid #00ffff;
            border-radius: 8px;
            overflow: hidden;
        }

        /* Diplomacy Items */
        .diplomacy-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px;
            margin-bottom: 8px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 6px;
            border-left: 3px solid #00ffff;
        }
        
        /* Territory Info */
        .territory-info {
            margin-top: 10px;
            padding: 10px;
            background: rgba(0, 0, 0, 0.2);
            border-radius: 6px;
            font-size: 12px;
        }
        
        .conquest-progress {
            height: 6px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 3px;
            margin-top: 5px;
            overflow: hidden;
        }
        
        .conquest-progress-bar {
            height: 100%;
            background: linear-gradient(90deg, #FF4500, #FF8C00);
            border-radius: 3px;
            transition: width 0.3s ease;
        }
        
        /* War Panel */
        .war-panel {
            background: rgba(139, 0, 0, 0.3);
            border: 1px solid #ff4444;
            border-radius: 8px;
            padding: 10px;
            margin-bottom: 10px;
        }
        
        /* Bottom Panel Elements */
        .quick-stats {
            display: flex;
            gap: 30px;
            align-items: center;
        }
        
        .stat-display {
            display: flex;
            flex-direction: column;
            align-items: center;
            min-width: 100px;
        }
        
        .stat-label {
            font-size: 12px;
            color: #00ffff;
            margin-bottom: 5px;
        }
        
        .stat-number {
            font-size: 18px;
            font-weight: bold;
            color: #ffcc00;
        }
        
        .bottom-actions {
            display: flex;
            gap: 10px;
            margin-left: auto;
        }
        
        .bottom-btn {
            background: linear-gradient(135deg, #1a2a6c, #2d1b69);
            border: none;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .bottom-btn:hover {
            background: linear-gradient(135deg, #2a3a7c, #3d2b79);
            transform: translateY(-2px);
        }
        
        .bottom-btn.primary {
            background: linear-gradient(135deg, #00ffff, #0099cc);
            color: #0c0c2e;
            font-weight: bold;
        }
        
        .empire-progress {
            flex: 1;
            max-width: 300px;
        }
        
        .progress-info {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
            font-size: 12px;
        }
        
        .world-control-bar {
            height: 10px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 5px;
            overflow: hidden;
        }
        
        .control-fill {
            height: 100%;
            background: linear-gradient(90deg, #ffcc00, #ff9900);
            border-radius: 5px;
            transition: width 0.3s ease;
        }
        
        /* Quick Actions */
        .quick-actions {
            display: flex;
            gap: 10px;
        }
        
        .quick-btn {
            width: 50px;
            height: 50px;
            background: rgba(30, 30, 60, 0.8);
            border: 1px solid #00ffff;
            border-radius: 8px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 20px;
        }
        
        .quick-btn:hover {
            background: rgba(0, 255, 255, 0.2);
            transform: translateY(-2px);
        }
        
        .quick-btn-label {
            font-size: 10px;
            margin-top: 2px;
        }
    </style>
</head>
<body>
    <div class="game-container">
        <!-- Header -->
        <header class="header">
            <div class="logo">🌍 ГЛОБАЛЬНАЯ СТРАТЕГИЯ 3D</div>
            <div class="game-time">Год: <span id="gameYear">2024</span> | Ход: <span id="gameTurn">0</span></div>
            <div class="player-info">Империя: <span id="playerName">Не выбрано</span></div>
        </header>
        
        <!-- Left Panel -->
        <div class="left-panel">
            <div class="panel-section">
                <div class="section-title">Выбор Страны</div>
                <div class="country-grid" id="countryList"></div>
            </div>
            
            <div class="panel-section">
                <div class="section-title">Статистика Империи</div>
                <div class="stats-grid">
                    <div class="stat-item">
                        <div>Население</div>
                        <div class="stat-value" id="statPopulation">0</div>
                    </div>
                    <div class="stat-item">
                        <div>Бюджет</div>
                        <div class="stat-value" id="statBudget">$0</div>
                    </div>
                    <div class="stat-item">
                        <div>Стабильность</div>
                        <div class="stat-value" id="statStability">0%</div>
                        <div class="progress-bar">
                            <div class="progress stability" id="progressStability"></div>
                        </div>
                    </div>
                    <div class="stat-item">
                        <div>Технологии</div>
                        <div class="stat-value" id="statTechnology">0</div>
                        <div class="progress-bar">
                            <div class="progress technology" id="progressTechnology"></div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="panel-section">
                <div class="section-title">Военная Мощь</div>
                <div class="stats-grid">
                    <div class="stat-item">
                        <div>⚔️ Армия</div>
                        <div class="stat-value" id="statArmy">0</div>
                    </div>
                    <div class="stat-item">
                        <div>🎯 Мощь</div>
                        <div class="stat-value" id="statMilitaryPower">0</div>
                    </div>
                </div>
            </div>
            
            <div class="panel-section">
                <div class="section-title">Ресурсы</div>
                <div class="resources">
                    <div class="resource">
                        <div>🛢️ Нефть</div>
                        <div class="resource-value" id="resourceOil">0</div>
                    </div>
                    <div class="resource">
                        <div>💰 Золото</div>
                        <div class="resource-value" id="resourceGold">0</div>
                    </div>
                    <div class="resource">
                        <div>🌾 Еда</div>
                        <div class="resource-value" id="resourceFood">0</div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 3D Map -->
        <div class="map-container">
            <canvas id="globe3d"></canvas>
            
            <div class="map-overlay">
                <div>Режим: <span id="mapMode">Территории</span></div>
                <div>Контроль: <span id="controlPercentage">0%</span></div>
                <div id="selectedTerritory">Выберите территорию</div>
            </div>
            
            <div class="mini-map" id="miniMap"></div>
            
            <div class="controls-3d">
                <div class="control-btn" id="zoomIn">+</div>
                <div class="control-btn" id="zoomOut">-</div>
                <div class="control-btn" id="rotateLeft">↶</div>
                <div class="control-btn" id="rotateRight">↷</div>
                <div class="control-btn" id="resetView">⟲</div>
                <div class="control-btn" id="toggleBorders">🗺️</div>
            </div>
        </div>
        
        <!-- Right Panel -->
        <div class="right-panel">
            <div class="tabs">
                <div class="tab active" data-tab="actions">Действия</div>
                <div class="tab" data-tab="conquest">Захват</div>
                <div class="tab" data-tab="diplomacy">Дипломатия</div>
                <div class="tab" data-tab="military">Армия</div>
            </div>
            
            <!-- Actions Tab -->
            <div class="tab-content active" id="actions">
                <div class="panel-section">
                    <div class="section-title">Управление Империей</div>
                    <div class="action-grid">
                        <button class="action-btn" id="nextTurn">Следующий Ход</button>
                        <button class="action-btn" id="developTerritory">Развитие</button>
                        <button class="action-btn" id="buildInfra">Инфраструктура</button>
                        <button class="action-btn" id="collectTaxes">Сбор Налогов</button>
                    </div>
                </div>
                
                <div class="panel-section">
                    <div class="section-title">Экономика</div>
                    <div class="action-grid">
                        <button class="action-btn" id="createCompany">Компания (-$500)</button>
                        <button class="action-btn" id="buildFactory">Фабрика (-$1000)</button>
                        <button class="action-btn" id="increaseTaxes">↑ Налоги</button>
                        <button class="action-btn" id="decreaseTaxes">↓ Налоги</button>
                    </div>
                </div>
            </div>
            
            <!-- Conquest Tab -->
            <div class="tab-content" id="conquest">
                <div class="panel-section">
                    <div class="section-title">Захват Территорий</div>
                    <div id="availableTerritories"></div>
                </div>
                
                <div class="panel-section">
                    <div class="section-title">Текущие Захваты</div>
                    <div id="conquestProgress"></div>
                </div>
            </div>
            
            <!-- Diplomacy Tab -->
            <div class="tab-content" id="diplomacy">
                <div class="panel-section">
                    <div class="section-title">Международные Отношения</div>
                    <div id="diplomacyList"></div>
                </div>
            </div>
            
            <!-- Military Tab -->
            <div class="tab-content" id="military">
                <div class="panel-section">
                    <div class="section-title">Вооруженные Силы</div>
                    <div class="action-grid">
                        <button class="action-btn" id="recruitSoldiers">Солдаты (-$200)</button>
                        <button class="action-btn" id="buildTanks">Танки (-$800)</button>
                        <button class="action-btn" id="buildAircraft">Самолеты (-$1200)</button>
                        <button class="action-btn" id="buildNavy">Флот (-$1500)</button>
                        <button class="action-btn war" id="declareWar">Объявить Войну</button>
                        <button class="action-btn conquer" id="startConquest">Начать Захват</button>
                    </div>
                </div>
                
                <div class="panel-section">
                    <div class="section-title">Активные Войны</div>
                    <div id="activeWars"></div>
                </div>
            </div>
            
            <div class="panel-section">
                <div class="section-title">События Империи</div>
                <div class="event-log" id="eventLog"></div>
            </div>
        </div>
        
        <!-- Bottom Panel -->
        <div class="bottom-panel">
            <div class="quick-stats">
                <div class="stat-display">
                    <div class="stat-label">ТЕРРИТОРИИ</div>
                    <div class="stat-number" id="bottomTerritories">0</div>
                </div>
                <div class="stat-display">
                    <div class="stat-label">НАСЕЛЕНИЕ</div>
                    <div class="stat-number" id="bottomPopulation">0</div>
                </div>
                <div class="stat-display">
                    <div class="stat-label">БЮДЖЕТ</div>
                    <div class="stat-number" id="bottomBudget">$0</div>
                </div>
                <div class="stat-display">
                    <div class="stat-label">ВОЕННАЯ МОЩЬ</div>
                    <div class="stat-number" id="bottomMilitary">0</div>
                </div>
            </div>
            
            <div class="empire-progress">
                <div class="progress-info">
                    <span>КОНТРОЛЬ МИРА</span>
                    <span id="worldControlText">0%</span>
                </div>
                <div class="world-control-bar">
                    <div class="control-fill" id="worldControlBar"></div>
                </div>
            </div>
            
            <div class="quick-actions">
                <div class="quick-btn" id="quickEconomy" title="Экономика">
                    💰
                    <div class="quick-btn-label">Эконом</div>
                </div>
                <div class="quick-btn" id="quickMilitary" title="Армия">
                    ⚔️
                    <div class="quick-btn-label">Армия</div>
                </div>
                <div class="quick-btn" id="quickDiplomacy" title="Дипломатия">
                    🤝
                    <div class="quick-btn-label">Дипл</div>
                </div>
                <div class="quick-btn" id="quickResearch" title="Исследования">
                    🔬
                    <div class="quick-btn-label">Наука</div>
                </div>
            </div>
            
            <div class="bottom-actions">
                <button class="bottom-btn" id="bottomNextTurn">
                    ⏭️ Следующий ход
                </button>
                <button class="bottom-btn primary" id="bottomConquest">
                    🎯 Быстрый захват
                </button>
                <button class="bottom-btn" id="bottomSave">
                    💾 Сохранить
                </button>
            </div>
        </div>
    </div>

    <div class="notification" id="notification">
        <div id="notificationText">Уведомление</div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/controls/OrbitControls.min.js"></script>
    <script>
        // Игровые данные
        const gameData = {
            playerCountry: null,
            countries: [
                { 
                    id: 1, name: "Российская Федерация", flag: "🇷🇺", 
                    population: 144000000, budget: 15000, stability: 75, technology: 60,
                    oil: 150, gold: 80, food: 200, uranium: 30,
                    companies: 2, factories: 3, soldiers: 50000, tanks: 800, aircraft: 300, navy: 45,
                    taxRate: 20, relations: {}, color: 0x4CAF50,
                    territories: ['Москва', 'Санкт-Петербург', 'Урал', 'Сибирь'],
                    position: { lat: 60, lon: 100 },
                    militaryPower: 850
                },
                { 
                    id: 2, name: "Соединенные Штаты", flag: "🇺🇸", 
                    population: 331000000, budget: 25000, stability: 85, technology: 90,
                    oil: 120, gold: 150, food: 350, uranium: 50,
                    companies: 5, factories: 8, soldiers: 80000, tanks: 1200, aircraft: 800, navy: 120,
                    taxRate: 25, relations: {}, color: 0x2196F3,
                    territories: ['Вашингтон', 'Калифорния', 'Техас', 'Нью-Йорк'],
                    position: { lat: 40, lon: -100 },
                    militaryPower: 1200
                },
                { 
                    id: 3, name: "Китайская Республика", flag: "🇨🇳", 
                    population: 1400000000, budget: 20000, stability: 80, technology: 70,
                    oil: 80, gold: 120, food: 500, uranium: 25,
                    companies: 8, factories: 12, soldiers: 120000, tanks: 1500, aircraft: 600, navy: 85,
                    taxRate: 22, relations: {}, color: 0xFF9800,
                    territories: ['Пекин', 'Шанхай', 'Гуанчжоу', 'Сычуань'],
                    position: { lat: 35, lon: 105 },
                    militaryPower: 1100
                },
                { 
                    id: 4, name: "Европейский Союз", flag: "🇪🇺", 
                    population: 447000000, budget: 18000, stability: 90, technology: 85,
                    oil: 40, gold: 100, food: 280, uranium: 20,
                    companies: 6, factories: 10, soldiers: 60000, tanks: 900, aircraft: 500, navy: 65,
                    taxRate: 30, relations: {}, color: 0x9C27B0,
                    territories: ['Берлин', 'Париж', 'Рим', 'Мадрид'],
                    position: { lat: 50, lon: 10 },
                    militaryPower: 950
                }
            ],
            territories: [
                { id: 1, name: "Москва", owner: 1, population: 12000000, resources: { oil: 20, gold: 10, food: 50 }, development: 80 },
                { id: 2, name: "Санкт-Петербург", owner: 1, population: 5000000, resources: { oil: 10, gold: 5, food: 30 }, development: 70 },
                { id: 3, name: "Урал", owner: 1, population: 8000000, resources: { oil: 50, gold: 30, food: 40 }, development: 60 },
                { id: 4, name: "Сибирь", owner: 1, population: 6000000, resources: { oil: 80, gold: 40, food: 60 }, development: 50 },
                { id: 5, name: "Вашингтон", owner: 2, population: 8000000, resources: { oil: 15, gold: 20, food: 40 }, development: 85 },
                { id: 6, name: "Калифорния", owner: 2, population: 15000000, resources: { oil: 25, gold: 40, food: 70 }, development: 90 },
                { id: 7, name: "Техас", owner: 2, population: 9000000, resources: { oil: 60, gold: 25, food: 50 }, development: 75 },
                { id: 8, name: "Нью-Йорк", owner: 2, population: 20000000, resources: { oil: 10, gold: 50, food: 30 }, development: 95 },
                { id: 9, name: "Пекин", owner: 3, population: 25000000, resources: { oil: 20, gold: 30, food: 80 }, development: 80 },
                { id: 10, name: "Шанхай", owner: 3, population: 30000000, resources: { oil: 15, gold: 40, food: 60 }, development: 85 },
                { id: 11, name: "Гуанчжоу", owner: 3, population: 18000000, resources: { oil: 10, gold: 25, food: 70 }, development: 75 },
                { id: 12, name: "Сычуань", owner: 3, population: 12000000, resources: { oil: 5, gold: 15, food: 90 }, development: 65 },
                { id: 13, name: "Берлин", owner: 4, population: 6000000, resources: { oil: 5, gold: 20, food: 30 }, development: 88 },
                { id: 14, name: "Париж", owner: 4, population: 12000000, resources: { oil: 8, gold: 25, food: 40 }, development: 87 },
                { id: 15, name: "Рим", owner: 4, population: 4000000, resources: { oil: 3, gold: 15, food: 35 }, development: 82 },
                { id: 16, name: "Мадрид", owner: 4, population: 7000000, resources: { oil: 4, gold: 18, food: 45 }, development: 80 }
            ],
            activeConquests: [],
            activeWars: [],
            turn: 0,
            year: 2024,
            events: [],
            scene: null,
            camera: null,
            renderer: null,
            globe: null,
            countryMeshes: [],
            territoryMeshes: [],
            controls: null,
            showBorders: true
        };

        // Инициализация Three.js сцены
        function init3DScene() {
            const canvas = document.getElementById('globe3d');
            
            // Сцена
            gameData.scene = new THREE.Scene();
            gameData.scene.background = new THREE.Color(0x0c0c2e);
            
            // Камера
            gameData.camera = new THREE.PerspectiveCamera(75, canvas.clientWidth / canvas.clientHeight, 0.1, 1000);
            gameData.camera.position.z = 5;
            
            // Рендерер
            gameData.renderer = new THREE.WebGLRenderer({ canvas, antialias: true });
            gameData.renderer.setSize(canvas.clientWidth, canvas.clientHeight);
            gameData.renderer.setPixelRatio(window.devicePixelRatio);
            
            // Освещение
            const ambientLight = new THREE.AmbientLight(0x404040, 0.6);
            gameData.scene.add(ambientLight);
            
            const directionalLight = new THREE.DirectionalLight(0xffffff, 0.8);
            directionalLight.position.set(5, 3, 5);
            gameData.scene.add(directionalLight);
            
            // Создание глобуса
            createGlobe();
            
            // Элементы управления
            gameData.controls = new THREE.OrbitControls(gameData.camera, gameData.renderer.domElement);
            gameData.controls.enableDamping = true;
            gameData.controls.dampingFactor = 0.05;
            
            // Обработка изменения размера
            window.addEventListener('resize', onWindowResize);
            
            // Анимация
            animate();
        }
        
        function createGlobe() {
            // Сфера (Земля)
            const geometry = new THREE.SphereGeometry(2, 64, 64);
            const material = new THREE.MeshPhongMaterial({
                color: 0x1a2a6c,
                specular: 0x222222,
                shininess: 5,
                transparent: true,
                opacity: 0.9
            });
            
            gameData.globe = new THREE.Mesh(geometry, material);
            gameData.scene.add(gameData.globe);
            
            // Облака
            const cloudGeometry = new THREE.SphereGeometry(2.05, 64, 64);
            const cloudMaterial = new THREE.MeshPhongMaterial({
                color: 0xffffff,
                transparent: true,
                opacity: 0.3
            });
            
            const clouds = new THREE.Mesh(cloudGeometry, cloudMaterial);
            gameData.scene.add(clouds);
            
            // Добавление стран и территорий
            createCountriesAndTerritories();
        }
        
        function createCountriesAndTerritories() {
            // Создаем контуры территорий
            gameData.territories.forEach((territory, index) => {
                const country = gameData.countries.find(c => c.id === territory.owner);
                if (!country) return;
                
                // Случайные координаты для территории
                const lat = (country.position.lat + (Math.random() - 0.5) * 30) * Math.PI / 180;
                const lon = (country.position.lon + (Math.random() - 0.5) * 60) * Math.PI / 180;
                
                const radius = 2.01;
                const x = radius * Math.cos(lat) * Math.cos(lon);
                const y = radius * Math.sin(lat);
                const z = radius * Math.cos(lat) * Math.sin(lon);
                
                // Точка территории
                const pointGeometry = new THREE.SphereGeometry(0.03, 6, 6);
                const pointMaterial = new THREE.MeshBasicMaterial({ 
                    color: country.color,
                    emissive: country.color,
                    emissiveIntensity: 0.7
                });
                
                const point = new THREE.Mesh(pointGeometry, pointMaterial);
                point.position.set(x, y, z);
                point.userData = { 
                    type: 'territory',
                    territoryId: territory.id,
                    countryId: territory.owner
                };
                gameData.scene.add(point);
                gameData.territoryMeshes.push(point);
                
                // Контур территории (круг вокруг точки)
                if (gameData.showBorders) {
                    const borderGeometry = new THREE.RingGeometry(0.04, 0.05, 16);
                    const borderMaterial = new THREE.MeshBasicMaterial({ 
                        color: country.color,
                        side: THREE.DoubleSide,
                        transparent: true,
                        opacity: 0.8
                    });
                    
                    const border = new THREE.Mesh(borderGeometry, borderMaterial);
                    border.position.set(x, y, z);
                    border.lookAt(new THREE.Vector3(0, 0, 0));
                    gameData.scene.add(border);
                    gameData.territoryMeshes.push(border);
                }
            });
            
            // Добавляем маркеры столиц
            gameData.countries.forEach(country => {
                const lat = country.position.lat * Math.PI / 180;
                const lon = country.position.lon * Math.PI / 180;
                
                const radius = 2.02;
                const x = radius * Math.cos(lat) * Math.cos(lon);
                const y = radius * Math.sin(lat);
                const z = radius * Math.cos(lat) * Math.sin(lon);
                
                // Маркер столицы
                const capitalGeometry = new THREE.ConeGeometry(0.05, 0.1, 8);
                const capitalMaterial = new THREE.MeshBasicMaterial({ 
                    color: country.color,
                    emissive: country.color,
                    emissiveIntensity: 1.0
                });
                
                const capital = new THREE.Mesh(capitalGeometry, capitalMaterial);
                capital.position.set(x, y, z);
                capital.rotation.x = Math.PI;
                capital.userData = { 
                    type: 'capital',
                    countryId: country.id
                };
                gameData.scene.add(capital);
                gameData.countryMeshes.push(capital);
            });
        }
        
        function onWindowResize() {
            const canvas = document.getElementById('globe3d');
            gameData.camera.aspect = canvas.clientWidth / canvas.clientHeight;
            gameData.camera.updateProjectionMatrix();
            gameData.renderer.setSize(canvas.clientWidth, canvas.clientHeight);
        }
        
        function animate() {
            requestAnimationFrame(animate);
            
            if (gameData.controls) {
                gameData.controls.update();
            }
            
            if (gameData.globe) {
                gameData.globe.rotation.y += 0.001;
            }
            
            // Анимация захватов
            animateConquests();
            
            gameData.renderer.render(gameData.scene, gameData.camera);
        }
        
        function animateConquests() {
            gameData.territoryMeshes.forEach(mesh => {
                if (mesh.userData.territoryId) {
                    const conquest = gameData.activeConquests.find(c => c.territoryId === mesh.userData.territoryId);
                    if (conquest) {
                        // Пульсация при захвате
                        mesh.scale.x = 1 + Math.sin(Date.now() * 0.005) * 0.2;
                        mesh.scale.y = 1 + Math.sin(Date.now() * 0.005) * 0.2;
                        mesh.scale.z = 1 + Math.sin(Date.now() * 0.005) * 0.2;
                    } else {
                        mesh.scale.set(1, 1, 1);
                    }
                }
            });
        }
        
        // Инициализация игры
        function initGame() {
            init3DScene();
            renderCountryList();
            setupEventListeners();
            updateUI();
            showNotification('Добро пожаловать в Глобальную Стратегию 3D! Выберите страну для начала завоеваний.');
        }
        
        function renderCountryList() {
            const countryList = document.getElementById('countryList');
            countryList.innerHTML = '';
            
            gameData.countries.forEach(country => {
                const card = document.createElement('div');
                card.className = 'country-card';
                card.innerHTML = `
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <div>
                            <strong>${country.flag} ${country.name}</strong>
                            <div style="font-size: 12px; margin-top: 5px;">
                                Территории: ${country.territories.length}
                            </div>
                        </div>
                        <div style="text-align: right;">
                            <div style="color: #ffcc00;">⚔️ ${country.militaryPower}</div>
                            <div style="font-size: 10px;">Население: ${(country.population / 1000000).toFixed(1)}M</div>
                        </div>
                    </div>
                `;
                
                card.addEventListener('click', () => selectCountry(country.id));
                countryList.appendChild(card);
            });
        }
        
        function selectCountry(countryId) {
            gameData.playerCountry = gameData.countries.find(c => c.id === countryId);
            
            // Обновление выделения
            document.querySelectorAll('.country-card').forEach(card => {
                card.classList.remove('selected');
            });
            document.querySelectorAll('.country-card')[countryId - 1].classList.add('selected');
            
            // Подсветка на 3D карте
            gameData.countryMeshes.forEach(mesh => {
                if (mesh.userData.countryId === countryId) {
                    mesh.material.emissiveIntensity = 2.0;
                } else {
                    mesh.material.emissiveIntensity = 0.5;
                }
            });
            
            // Инициализация отношений
            initializeRelationships();
            
            updateUI();
            updateConquestDisplay();
            showNotification(`Империя ${gameData.playerCountry.name} готова к завоеваниям!`);
        }
        
        function initializeRelationships() {
            gameData.countries.forEach(country => {
                if (country.id !== gameData.playerCountry.id) {
                    if (!gameData.playerCountry.relations[country.id]) {
                        gameData.playerCountry.relations[country.id] = {
                            relation: Math.floor(Math.random() * 40) + 30,
                            trade: false,
                            alliance: false,
                            war: false
                        };
                    }
                }
            });
            renderDiplomacyList();
            renderAvailableTerritories();
        }
        
        function renderDiplomacyList() {
            const diplomacyList = document.getElementById('diplomacyList');
            diplomacyList.innerHTML = '';
            
            gameData.countries.forEach(country => {
                if (country.id !== gameData.playerCountry.id) {
                    const relation = gameData.playerCountry.relations[country.id];
                    const relationColor = relation.relation >= 70 ? '#44ff44' : 
                                        relation.relation >= 40 ? '#ffcc00' : '#ff4444';
                    
                    const div = document.createElement('div');
                    div.className = 'diplomacy-item';
                    div.style.borderLeftColor = relationColor;
                    
                    div.innerHTML = `
                        <div>
                            <strong>${country.flag} ${country.name}</strong>
                            <div style="font-size: 12px; color: ${relationColor};">
                                Отношения: ${relation.relation}/100
                                ${relation.war ? ' ⚔️ ВОЙНА' : ''}
                                Территории: ${country.territories.length}
                            </div>
                        </div>
                        <div style="display: flex; gap: 5px;">
                            <button class="action-btn improve-relation-btn" data-country="${country.id}" 
                                    style="padding: 5px 8px; font-size: 10px;">Улучшить</button>
                            <button class="action-btn declare-war-btn" data-country="${country.id}" 
                                    style="padding: 5px 8px; font-size: 10px; background: #ff4444;">Война</button>
                        </div>
                    `;
                    
                    diplomacyList.appendChild(div);
                }
            });

            // Добавляем обработчики для кнопок дипломатии
            document.querySelectorAll('.improve-relation-btn').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    const countryId = parseInt(e.target.dataset.country);
                    improveRelations(countryId);
                });
            });

            document.querySelectorAll('.declare-war-btn').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    const countryId = parseInt(e.target.dataset.country);
                    declareWar(countryId);
                });
            });
        }
        
        function renderAvailableTerritories() {
            const availableTerritories = document.getElementById('availableTerritories');
            availableTerritories.innerHTML = '';
            
            // Находим территории, которые можно захватить (принадлежат другим странам)
            const conquerableTerritories = gameData.territories.filter(
                t => t.owner !== gameData.playerCountry.id
            );
            
            conquerableTerritories.forEach(territory => {
                const ownerCountry = gameData.countries.find(c => c.id === territory.owner);
                const div = document.createElement('div');
                div.className = 'diplomacy-item';
                div.innerHTML = `
                    <div>
                        <strong>${territory.name}</strong>
                        <div style="font-size: 12px;">
                            Владелец: ${ownerCountry.flag} ${ownerCountry.name}
                            <br>Население: ${(territory.population / 1000000).toFixed(2)}M
                            <br>Ресурсы: 🛢️${territory.resources.oil} 💰${territory.resources.gold} 🌾${territory.resources.food}
                        </div>
                    </div>
                    <button class="action-btn conquer start-conquest-btn" data-territory="${territory.id}" 
                            style="padding: 5px 8px; font-size: 10px;">Захватить</button>
                `;
                
                availableTerritories.appendChild(div);
            });

            document.querySelectorAll('.start-conquest-btn').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    const territoryId = parseInt(e.target.dataset.territory);
                    startConquest(territoryId);
                });
            });
        }
        
        function updateConquestDisplay() {
            const conquestProgress = document.getElementById('conquestProgress');
            conquestProgress.innerHTML = '';
            
            gameData.activeConquests.forEach(conquest => {
                const territory = gameData.territories.find(t => t.id === conquest.territoryId);
                const ownerCountry = gameData.countries.find(c => c.id === territory.owner);
                
                const div = document.createElement('div');
                div.className = 'war-panel';
                div.innerHTML = `
                    <strong>${territory.name}</strong>
                    <div style="font-size: 12px; margin-top: 5px;">
                        Владелец: ${ownerCountry.flag} ${ownerCountry.name}
                        <div class="conquest-progress">
                            <div class="conquest-progress-bar" style="width: ${conquest.progress}%"></div>
                        </div>
                        Прогресс: ${conquest.progress.toFixed(1)}%
                        <br>Наша армия: ${conquest.attackerPower} vs Их армия: ${conquest.defenderPower}
                    </div>
                `;
                
                conquestProgress.appendChild(div);
            });
        }
        
        function setupEventListeners() {
            // Вкладки
            document.querySelectorAll('.tab').forEach(tab => {
                tab.addEventListener('click', (e) => {
                    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
                    document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));
                    
                    e.target.classList.add('active');
                    document.getElementById(e.target.dataset.tab).classList.add('active');
                });
            });
            
            // Основные кнопки действий
            document.getElementById('nextTurn').addEventListener('click', nextTurn);
            document.getElementById('developTerritory').addEventListener('click', () => developTerritories());
            document.getElementById('buildInfra').addEventListener('click', () => buildInfrastructure());
            document.getElementById('collectTaxes').addEventListener('click', () => collectTaxes());
            
            // Экономические кнопки
            document.getElementById('createCompany').addEventListener('click', createCompany);
            document.getElementById('buildFactory').addEventListener('click', buildFactory);
            document.getElementById('increaseTaxes').addEventListener('click', increaseTaxes);
            document.getElementById('decreaseTaxes').addEventListener('click', decreaseTaxes);
            
            // Военные кнопки
            document.getElementById('recruitSoldiers').addEventListener('click', recruitSoldiers);
            document.getElementById('buildTanks').addEventListener('click', buildTanks);
            document.getElementById('buildAircraft').addEventListener('click', buildAircraft);
            document.getElementById('buildNavy').addEventListener('click', buildNavy);
            document.getElementById('startConquest').addEventListener('click', () => {
                document.querySelector('[data-tab="conquest"]').click();
                showNotification('Выберите территорию для захвата');
            });
            
            // Управление 3D
            document.getElementById('zoomIn').addEventListener('click', () => {
                gameData.camera.position.z = Math.max(3, gameData.camera.position.z - 0.5);
            });
            
            document.getElementById('zoomOut').addEventListener('click', () => {
                gameData.camera.position.z = Math.min(10, gameData.camera.position.z + 0.5);
            });
            
            document.getElementById('resetView').addEventListener('click', () => {
                gameData.camera.position.set(0, 0, 5);
                gameData.controls.reset();
            });
            
            document.getElementById('toggleBorders').addEventListener('click', toggleBorders);
            
            // Нижняя панель - быстрые кнопки
            document.getElementById('quickEconomy').addEventListener('click', () => {
                document.querySelector('[data-tab="actions"]').click();
                showNotification('Открыта панель экономики');
            });
            
            document.getElementById('quickMilitary').addEventListener('click', () => {
                document.querySelector('[data-tab="military"]').click();
                showNotification('Открыта панель армии');
            });
            
            document.getElementById('quickDiplomacy').addEventListener('click', () => {
                document.querySelector('[data-tab="diplomacy"]').click();
                showNotification('Открыта панель дипломатии');
            });
            
            document.getElementById('quickResearch').addEventListener('click', () => {
                showNotification('Исследования начаты');
                researchTech();
            });
            
            // Нижняя панель - основные кнопки
            document.getElementById('bottomNextTurn').addEventListener('click', nextTurn);
            document.getElementById('bottomConquest').addEventListener('click', () => {
                document.querySelector('[data-tab="conquest"]').click();
                showNotification('Выберите территорию для быстрого захвата');
            });
            
            document.getElementById('bottomSave').addEventListener('click', saveGame);
        }
        
        // Игровые функции
        function startConquest(territoryId) {
            if (!checkCountrySelected()) return;
            
            const territory = gameData.territories.find(t => t.id === territoryId);
            const ownerCountry = gameData.countries.find(c => c.id === territory.owner);
            
            // Проверяем, не идет ли уже захват
            const existingConquest = gameData.activeConquests.find(c => c.territoryId === territoryId);
            if (existingConquest) {
                showNotification('Захват этой территории уже идет!');
                return;
            }
            
            // Проверяем военную мощь
            const requiredPower = territory.population / 100000 + territory.resources.oil + territory.resources.gold;
            if (gameData.playerCountry.militaryPower < requiredPower) {
                showNotification(`Недостаточно военной мощи! Нужно: ${requiredPower.toFixed(0)}, у вас: ${gameData.playerCountry.militaryPower}`);
                return;
            }
            
            // Начинаем захват
            const conquest = {
                territoryId: territoryId,
                progress: 0,
                attackerPower: gameData.playerCountry.militaryPower,
                defenderPower: ownerCountry.militaryPower * 0.7,
                turns: 0
            };
            
            gameData.activeConquests.push(conquest);
            addEvent(`Начат захват территории ${territory.name} у ${ownerCountry.name}`, 'conquest');
            updateConquestDisplay();
            updateUI();
        }
        
        function processConquests() {
            for (let i = gameData.activeConquests.length - 1; i >= 0; i--) {
                const conquest = gameData.activeConquests[i];
                const territory = gameData.territories.find(t => t.id === conquest.territoryId);
                const ownerCountry = gameData.countries.find(c => c.id === territory.owner);
                
                // Прогресс захвата
                const progressPerTurn = (conquest.attackerPower / conquest.defenderPower) * 10;
                conquest.progress += progressPerTurn;
                conquest.turns++;
                
                // Случайные события во время захвата
                if (Math.random() < 0.2) {
                    if (Math.random() < 0.5) {
                        // Успех атакующего
                        conquest.progress += 15;
                        addEvent(`Успешная атака в ${territory.name}! Прогресс захвата увеличен.`, 'conquest');
                    } else {
                        // Контратака защитника
                        conquest.progress -= 10;
                        addEvent(`Контратака защитников в ${territory.name}! Прогресс захвата уменьшен.`, 'war');
                    }
                }
                
                // Завершение захвата
                if (conquest.progress >= 100) {
                    // Меняем владельца территории
                    const oldOwner = territory.owner;
                    territory.owner = gameData.playerCountry.id;
                    
                    // Обновляем списки территорий
                    const oldOwnerCountry = gameData.countries.find(c => c.id === oldOwner);
                    oldOwnerCountry.territories = oldOwnerCountry.territories.filter(t => t !== territory.name);
                    gameData.playerCountry.territories.push(territory.name);
                    
                    // Награда за захват
                    gameData.playerCountry.budget += territory.resources.gold * 100;
                    gameData.playerCountry.oil += territory.resources.oil;
                    gameData.playerCountry.food += territory.resources.food;
                    
                    addEvent(`Территория ${territory.name} захвачена! Получены ресурсы и золото.`, 'conquest');
                    gameData.activeConquests.splice(i, 1);
                }
                
                // Проверка на провал (слишком долгий захват)
                if (conquest.turns > 10 && conquest.progress < 30) {
                    addEvent(`Захват территории ${territory.name} провалился после ${conquest.turns} ходов.`, 'war');
                    gameData.activeConquests.splice(i, 1);
                }
            }
        }
        
        function toggleBorders() {
            gameData.showBorders = !gameData.showBorders;
            showNotification(gameData.showBorders ? 'Контуры территорий показаны' : 'Контуры территорий скрыты');
        }
        
        // Остальные функции (createCompany, buildFactory, и т.д.) остаются такими же
        function createCompany() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 500) {
                gameData.playerCountry.companies++;
                gameData.playerCountry.budget -= 500;
                gameData.playerCountry.militaryPower += 5;
                addEvent('Создана новая компания', 'trade');
                updateUI();
            } else {
                showNotification('Недостаточно средств для создания компании!');
            }
        }
        
        function buildFactory() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 1000) {
                gameData.playerCountry.factories++;
                gameData.playerCountry.budget -= 1000;
                gameData.playerCountry.militaryPower += 10;
                addEvent('Построена новая фабрика', 'trade');
                updateUI();
            } else {
                showNotification('Недостаточно средств для постройки фабрики!');
            }
        }
        
        function increaseTaxes() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.taxRate < 50) {
                gameData.playerCountry.taxRate += 5;
                gameData.playerCountry.stability -= 8;
                addEvent('Налоги увеличены', 'economy');
                updateUI();
            } else {
                showNotification('Налоги уже на максимальном уровне!');
            }
        }
        
        function decreaseTaxes() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.taxRate > 5) {
                gameData.playerCountry.taxRate -= 5;
                gameData.playerCountry.stability += 5;
                addEvent('Налоги уменьшены', 'economy');
                updateUI();
            } else {
                showNotification('Налоги уже на минимальном уровне!');
            }
        }
        
        function recruitSoldiers() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 200) {
                gameData.playerCountry.soldiers += 1000;
                gameData.playerCountry.budget -= 200;
                gameData.playerCountry.militaryPower += 20;
                addEvent('Нанято 1000 солдат', 'military');
                updateUI();
            } else {
                showNotification('Недостаточно средств для найма солдат!');
            }
        }
        
        function buildTanks() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 800) {
                gameData.playerCountry.tanks += 10;
                gameData.playerCountry.budget -= 800;
                gameData.playerCountry.militaryPower += 50;
                addEvent('Построено 10 танков', 'military');
                updateUI();
            } else {
                showNotification('Недостаточно средств для постройки танков!');
            }
        }
        
        function buildAircraft() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 1200) {
                gameData.playerCountry.aircraft += 5;
                gameData.playerCountry.budget -= 1200;
                gameData.playerCountry.militaryPower += 80;
                addEvent('Построено 5 самолетов', 'military');
                updateUI();
            } else {
                showNotification('Недостаточно средств для постройки самолетов!');
            }
        }
        
        function buildNavy() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 1500) {
                gameData.playerCountry.navy += 3;
                gameData.playerCountry.budget -= 1500;
                gameData.playerCountry.militaryPower += 60;
                addEvent('Построено 3 корабля', 'military');
                updateUI();
            } else {
                showNotification('Недостаточно средств для постройки флота!');
            }
        }
        
        function developTerritories() {
            if (!checkCountrySelected()) return;
            const cost = gameData.playerCountry.territories.length * 200;
            if (gameData.playerCountry.budget >= cost) {
                gameData.playerCountry.budget -= cost;
                gameData.playerCountry.stability += 5;
                gameData.playerCountry.technology += 3;
                addEvent('Территории развиты', 'development');
                updateUI();
            } else {
                showNotification('Недостаточно средств для развития территорий!');
            }
        }
        
        function buildInfrastructure() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 700) {
                gameData.playerCountry.technology += 3;
                gameData.playerCountry.stability += 5;
                gameData.playerCountry.budget -= 700;
                addEvent('Построена инфраструктура', 'development');
                updateUI();
            } else {
                showNotification('Недостаточно средств для строительства инфраструктуры!');
            }
        }
        
        function collectTaxes() {
            if (!checkCountrySelected()) return;
            const taxIncome = gameData.playerCountry.territories.length * 500;
            gameData.playerCountry.budget += taxIncome;
            addEvent(`Собраны налоги: $${taxIncome}`, 'economy');
            updateUI();
        }
        
        function researchTech() {
            if (!checkCountrySelected()) return;
            if (gameData.playerCountry.budget >= 300) {
                gameData.playerCountry.technology += 5;
                gameData.playerCountry.budget -= 300;
                addEvent('Проведены технологические исследования', 'development');
                updateUI();
            } else {
                showNotification('Недостаточно средств для исследований!');
            }
        }
        
        function improveRelations(countryId) {
            if (!checkCountrySelected()) return;
            const relation = gameData.playerCountry.relations[countryId];
            if (relation.relation < 100 && gameData.playerCountry.budget >= 100) {
                relation.relation += 10;
                gameData.playerCountry.budget -= 100;
                addEvent(`Улучшены отношения с ${gameData.countries.find(c => c.id === countryId).name}`, 'diplomacy');
                updateUI();
                renderDiplomacyList();
            } else {
                showNotification('Недостаточно средств или отношения уже максимальны!');
            }
        }
        
        function declareWar(countryId) {
            if (!checkCountrySelected()) return;
            const relation = gameData.playerCountry.relations[countryId];
            if (!relation.war) {
                relation.war = true;
                relation.relation = 0;
                addEvent(`Объявлена война ${gameData.countries.find(c => c.id === countryId).name}!`, 'war');
                updateUI();
                renderDiplomacyList();
            } else {
                showNotification('Война уже объявлена этой стране!');
            }
        }
        
        function nextTurn() {
            if (!checkCountrySelected()) return;
            
            gameData.turn++;
            gameData.year++;
            
            // Обрабатываем захваты территорий
            processConquests();
            
            // Экономические расчеты
            const taxIncome = Math.floor(gameData.playerCountry.population * gameData.playerCountry.taxRate / 1000);
            const companyIncome = gameData.playerCountry.companies * 100;
            const factoryIncome = gameData.playerCountry.factories * 200;
            const territoryIncome = gameData.playerCountry.territories.length * 300;
            
            let tradeIncome = 0;
            Object.values(gameData.playerCountry.relations).forEach(relation => {
                if (relation.trade) tradeIncome += 300;
            });
            
            const totalIncome = taxIncome + companyIncome + factoryIncome + tradeIncome + territoryIncome;
            const armyExpenses = gameData.playerCountry.soldiers * 0.01 + gameData.playerCountry.tanks * 5 + 
                               gameData.playerCountry.aircraft * 10 + gameData.playerCountry.navy * 15;
            
            gameData.playerCountry.budget += totalIncome - armyExpenses;
            
            // Случайные события
            if (Math.random() < 0.4) {
                const events = [
                    { text: "Обнаружены новые месторождения нефти!", type: "trade", effect: () => gameData.playerCountry.oil += 20 },
                    { text: "Экономический кризис! Бюджет уменьшен.", type: "economy", effect: () => gameData.playerCountry.budget -= 1000 },
                    { text: "Технологический прорыв!", type: "development", effect: () => gameData.playerCountry.technology += 10 },
                    { text: "Природная катастрофа! Стабильность уменьшена.", type: "war", effect: () => gameData.playerCountry.stability -= 10 },
                    { text: "Международная помощь!", type: "diplomacy", effect: () => gameData.playerCountry.budget += 1500 },
                    { text: "Рост населения!", type: "development", effect: () => gameData.playerCountry.population += 1000000 }
                ];
                
                const event = events[Math.floor(Math.random() * events.length)];
                addEvent(event.text, event.type);
                event.effect();
            }
            
            addEvent(`Ход ${gameData.turn} завершен. Доход: $${totalIncome}, Расходы: $${armyExpenses.toFixed(0)}`, 'economy');
            updateUI();
            updateConquestDisplay();
        }
        
        function saveGame() {
            if (!checkCountrySelected()) return;
            localStorage.setItem('globalStrategy3D', JSON.stringify(gameData));
            showNotification('Игра сохранена!');
        }
        
        function checkCountrySelected() {
            if (!gameData.playerCountry) {
                showNotification('Сначала выберите страну!');
                return false;
            }
            return true;
        }
        
        function addEvent(text, type = 'economy') {
            const eventLog = document.getElementById('eventLog');
            const eventDiv = document.createElement('div');
            eventDiv.className = `event ${type}`;
            eventDiv.textContent = `Ход ${gameData.turn}: ${text}`;
            eventLog.prepend(eventDiv);
            
            if (eventLog.children.length > 8) {
                eventLog.removeChild(eventLog.lastChild);
            }
        }
        
        function showNotification(text) {
            const notification = document.getElementById('notification');
            const notificationText = document.getElementById('notificationText');
            
            notificationText.textContent = text;
            notification.classList.add('show');
            
            setTimeout(() => {
                notification.classList.remove('show');
            }, 3000);
        }
        
        function updateUI() {
            if (!gameData.playerCountry) return;
            
            // Основная статистика
            document.getElementById('playerName').textContent = gameData.playerCountry.name;
            document.getElementById('gameTurn').textContent = gameData.turn;
            document.getElementById('gameYear').textContent = gameData.year;
            
            document.getElementById('statPopulation').textContent = (gameData.playerCountry.population / 1000000).toFixed(1) + 'M';
            document.getElementById('statBudget').textContent = '$' + gameData.playerCountry.budget.toLocaleString();
            document.getElementById('statStability').textContent = gameData.playerCountry.stability + '%';
            document.getElementById('statTechnology').textContent = gameData.playerCountry.technology;
            document.getElementById('statArmy').textContent = gameData.playerCountry.soldiers.toLocaleString();
            document.getElementById('statMilitaryPower').textContent = gameData.playerCountry.militaryPower;
            
            document.getElementById('progressStability').style.width = gameData.playerCountry.stability + '%';
            document.getElementById('progressTechnology').style.width = gameData.playerCountry.technology + '%';
            
            // Ресурсы
            document.getElementById('resourceOil').textContent = gameData.playerCountry.oil;
            document.getElementById('resourceGold').textContent = gameData.playerCountry.gold;
            document.getElementById('resourceFood').textContent = gameData.playerCountry.food;
            
            // Карта
            const totalTerritories = gameData.territories.length;
            const playerTerritories = gameData.territories.filter(t => t.owner === gameData.playerCountry.id).length;
            const controlPercentage = ((playerTerritories / totalTerritories) * 100).toFixed(1);
            document.getElementById('controlPercentage').textContent = controlPercentage + '%';
            
            // Нижняя панель
            document.getElementById('bottomTerritories').textContent = gameData.playerCountry.territories.length;
            document.getElementById('bottomPopulation').textContent = (gameData.playerCountry.population / 1000000).toFixed(1) + 'M';
            document.getElementById('bottomBudget').textContent = '$' + Math.floor(gameData.playerCountry.budget).toLocaleString();
            document.getElementById('bottomMilitary').textContent = gameData.playerCountry.militaryPower;
            
            document.getElementById('worldControlText').textContent = controlPercentage + '%';
            document.getElementById('worldControlBar').style.width = controlPercentage + '%';
        }
        
        // Запуск игры
        window.addEventListener('DOMContentLoaded', initGame);
    </script>
</body>
</html>

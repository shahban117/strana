<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>World Commander - Детская стратегия</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Comic Sans MS', cursive, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: #fff;
            min-height: 100vh;
            overflow-x: hidden;
        }
        
        .game-container {
            display: grid;
            grid-template-columns: 250px 1fr 300px;
            grid-template-rows: 60px 1fr 80px;
            height: 100vh;
            gap: 2px;
        }
        
        /* Header */
        .header {
            grid-column: 1 / -1;
            background: linear-gradient(90deg, #2a5298, #1e3c72);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 15px;
            border-bottom: 3px solid #ff6b6b;
        }
        
        .logo {
            font-size: 20px;
            font-weight: bold;
            color: #ffd93d;
        }
        
        .game-time {
            font-size: 16px;
            color: #ffd93d;
        }
        
        /* Left Panel */
        .left-panel {
            background: rgba(30, 60, 114, 0.9);
            border-right: 2px solid #ff6b6b;
            padding: 10px;
            overflow-y: auto;
        }
        
        /* Main Map */
        .map-container {
            background: #4d96ff;
            position: relative;
            overflow: hidden;
        }
        
        .world-map {
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #4d96ff, #6bc5ff);
            position: relative;
        }
        
        /* Right Panel */
        .right-panel {
            background: rgba(30, 60, 114, 0.9);
            border-left: 2px solid #ff6b6b;
            padding: 10px;
            overflow-y: auto;
        }
        
        /* Bottom Panel */
        .bottom-panel {
            grid-column: 1 / -1;
            background: linear-gradient(90deg, #2a5298, #1e3c72);
            border-top: 3px solid #ff6b6b;
            display: flex;
            align-items: center;
            padding: 0 10px;
            gap: 15px;
        }
        
        /* Стили для карты */
        .country {
            position: absolute;
            border: 2px solid rgba(255, 255, 255, 0.6);
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: bold;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.8);
            box-shadow: 2px 2px 5px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }
        
        .country:hover {
            transform: scale(1.05);
            z-index: 10;
        }
        
        .country.player {
            border: 3px solid #ffd93d;
            box-shadow: 0 0 15px #ffd93d;
        }
        
        .country.enemy {
            border: 3px solid #ff6b6b;
            box-shadow: 0 0 15px #ff6b6b;
        }
        
        .country.captured {
            border: 3px solid #ffd93d;
            box-shadow: 0 0 15px #ffd93d;
            background: linear-gradient(135deg, #ffd93d, #ffb347) !important;
            animation: capturedPulse 2s infinite;
        }
        
        @keyframes capturedPulse {
            0% { box-shadow: 0 0 5px #ffd93d; }
            50% { box-shadow: 0 0 20px #ffd93d; }
            100% { box-shadow: 0 0 5px #ffd93d; }
        }
        
        .country.ally {
            border: 3px solid #95ff6b;
            box-shadow: 0 0 15px #95ff6b;
        }
        
        .country.under-attack {
            animation: pulse 1.5s infinite;
        }
        
        @keyframes pulse {
            0% { box-shadow: 0 0 5px #ff6b6b; }
            50% { box-shadow: 0 0 20px #ff6b6b; }
            100% { box-shadow: 0 0 5px #ff6b6b; }
        }
        
        .country-name {
            background: rgba(0, 0, 0, 0.6);
            padding: 2px 5px;
            border-radius: 4px;
        }
        
        /* Панели */
        .panel {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 10px;
            margin-bottom: 10px;
            border: 2px solid #ff6b6b;
        }
        
        .panel-title {
            color: #ffd93d;
            font-size: 14px;
            margin-bottom: 8px;
            text-align: center;
        }
        
        /* Кнопки */
        .tab-buttons {
            display: flex;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 8px;
            padding: 3px;
            margin-bottom: 10px;
        }
        
        .tab-btn {
            flex: 1;
            padding: 6px;
            text-align: center;
            cursor: pointer;
            border-radius: 6px;
            transition: all 0.3s ease;
            font-size: 11px;
            background: #4d96ff;
            margin: 0 2px;
        }
        
        .tab-btn.active {
            background: #ffd93d;
            color: #1e3c72;
            font-weight: bold;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .action-buttons {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 6px;
        }
        
        .action-btn {
            background: linear-gradient(135deg, #ff6b6b, #ff8e8e);
            border: none;
            color: white;
            padding: 8px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 11px;
            font-weight: bold;
        }
        
        .action-btn:hover {
            transform: translateY(-2px);
        }
        
        .action-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            transform: none;
        }
        
        .action-btn.military {
            background: linear-gradient(135deg, #ff9a3d, #ffb56b);
        }
        
        .action-btn.build {
            background: linear-gradient(135deg, #4d96ff, #6bc5ff);
        }
        
        .action-btn.tech {
            background: linear-gradient(135deg, #6bceff, #8edfff);
        }
        
        .action-btn.diplomacy {
            background: linear-gradient(135deg, #95ff6b, #b5ff8e);
        }
        
        /* Списки */
        .country-list {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        
        .country-item {
            background: rgba(255, 255, 255, 0.1);
            padding: 8px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }
        
        .country-item:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .country-item.selected {
            border-color: #ffd93d;
            background: rgba(255, 217, 61, 0.2);
        }
        
        /* Ресурсы */
        .resources {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .resource {
            display: flex;
            align-items: center;
            gap: 5px;
            background: rgba(255, 255, 255, 0.1);
            padding: 5px 10px;
            border-radius: 15px;
            border: 2px solid #ffd93d;
        }
        
        .resource-value {
            font-weight: bold;
            color: #ffd93d;
        }
        
        /* Уведомления */
        .notification {
            position: fixed;
            top: 70px;
            right: 10px;
            background: linear-gradient(135deg, #ffd93d, #ffb347);
            color: #1e3c72;
            padding: 10px 15px;
            border-radius: 10px;
            border: 2px solid #ff6b6b;
            transform: translateX(400px);
            transition: transform 0.3s ease;
            z-index: 1000;
            font-weight: bold;
            max-width: 300px;
        }
        
        .notification.show {
            transform: translateX(0);
        }
        
        /* Территории */
        .territory-item {
            background: rgba(255, 107, 107, 0.3);
            padding: 8px;
            margin: 5px 0;
            border-radius: 6px;
            border: 1px solid #ff6b6b;
        }
        
        /* Модальное окно для атаки */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: linear-gradient(135deg, #2a5298, #1e3c72);
            padding: 20px;
            border-radius: 15px;
            border: 3px solid #ff6b6b;
            max-width: 600px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-title {
            color: #ffd93d;
            text-align: center;
            margin-bottom: 15px;
            font-size: 18px;
        }

        .attack-country-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
            max-height: 300px;
            overflow-y: auto;
            margin-bottom: 15px;
        }

        .attack-country-item {
            background: rgba(255, 255, 255, 0.1);
            padding: 10px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .attack-country-item:hover {
            background: rgba(255, 255, 255, 0.2);
            border-color: #ff6b6b;
        }

        .attack-country-item.selected {
            border-color: #ffd93d;
            background: rgba(255, 217, 61, 0.2);
        }

        .attack-info {
            padding: 10px;
            background: rgba(255, 107, 107, 0.2);
            border-radius: 8px;
            border: 1px solid #ff6b6b;
            margin-bottom: 15px;
        }

        .attack-options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 15px;
        }

        .attack-option {
            background: rgba(255, 255, 255, 0.1);
            padding: 10px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            text-align: center;
        }

        .attack-option:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .attack-option.selected {
            border-color: #ffd93d;
            background: rgba(255, 217, 61, 0.2);
        }

        .battle-result {
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
            margin-bottom: 15px;
            display: none;
        }

        .battle-result.victory {
            background: rgba(149, 255, 107, 0.3);
            border: 2px solid #95ff6b;
            color: #95ff6b;
        }

        .battle-result.defeat {
            background: rgba(255, 107, 107, 0.3);
            border: 2px solid #ff6b6b;
            color: #ff6b6b;
        }

        .modal-buttons {
            display: flex;
            gap: 10px;
        }

        .modal-btn {
            flex: 1;
            padding: 10px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .modal-btn.attack {
            background: linear-gradient(135deg, #ff6b6b, #ff8e8e);
            color: white;
        }

        .modal-btn.cancel {
            background: linear-gradient(135deg, #4d96ff, #6bc5ff);
            color: white;
        }

        .modal-btn:hover {
            transform: translateY(-2px);
        }

        /* Прогресс бар для битвы */
        .battle-progress {
            height: 20px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            margin: 10px 0;
            overflow: hidden;
        }

        .battle-progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #ff6b6b, #ffd93d);
            border-radius: 10px;
            transition: width 0.5s ease;
            width: 0%;
        }

        /* История битв */
        .battle-history {
            max-height: 150px;
            overflow-y: auto;
            margin-top: 10px;
        }

        .battle-history-item {
            padding: 5px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            font-size: 11px;
        }

        .battle-history-item.victory {
            color: #95ff6b;
        }

        .battle-history-item.defeat {
            color: #ff6b6b;
        }

        /* Список территорий */
        .territories-list {
            max-height: 120px;
            overflow-y: auto;
            margin-top: 5px;
        }

        .territory-tag {
            display: inline-block;
            background: rgba(255, 217, 61, 0.3);
            padding: 2px 6px;
            border-radius: 10px;
            font-size: 10px;
            margin: 2px;
        }

        /* Легенда карты */
        .map-legend {
            position: absolute;
            bottom: 10px;
            left: 10px;
            background: rgba(30, 60, 114, 0.9);
            padding: 10px;
            border-radius: 8px;
            border: 2px solid #ff6b6b;
            font-size: 11px;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 5px;
            margin: 3px 0;
        }

        .legend-color {
            width: 15px;
            height: 15px;
            border-radius: 3px;
            border: 2px solid;
        }

        .legend-player {
            background: linear-gradient(135deg, #ffd93d, #ffb347);
            border-color: #ffd93d;
        }

        .legend-enemy {
            background: #ff6b6b;
            border-color: #ff6b6b;
        }

        .legend-captured {
            background: linear-gradient(135deg, #ffd93d, #ffb347);
            border-color: #ffd93d;
            animation: capturedPulse 2s infinite;
        }
    </style>
</head>
<body>
    <div class="game-container">
        <header class="header">
            <div class="logo">🎮 WORLD COMMANDER</div>
            <div class="game-time">📅 Год: <span id="gameYear">1936</span> | ⏰ Ход: <span id="gameTurn">1</span></div>
            <div class="player-info">👑 Игрок: <span id="playerName">Выбери страну!</span></div>
        </header>
        
        <div class="left-panel">
            <div class="panel">
                <div class="panel-title">🌍 Выбери страну</div>
                <div class="country-list" id="countryList"></div>
            </div>
            
            <div class="panel">
                <div class="panel-title">📊 Твоя империя</div>
                <div>👨‍👩‍👧‍👦 Народ: <span id="statPopulation">0</span></div>
                <div>💰 Деньги: $<span id="statMoney">0</span></div>
                <div>⚔️ Армия: <span id="statArmy">0</span></div>
                <div>🔬 Технологии: <span id="statTech">0</span></div>
                <div>😊 Настроение: <span id="statHappiness">0</span>%</div>
                <div>🛡️ Защита: <span id="statDefense">0</span></div>
                <div class="panel-title" style="margin-top: 10px;">🗺️ Твои территории</div>
                <div class="territories-list" id="playerTerritories"></div>
            </div>

            <div class="panel">
                <div class="panel-title">📜 История битв</div>
                <div class="battle-history" id="battleHistory"></div>
            </div>
        </div>
        
        <div class="map-container">
            <div class="world-map" id="worldMap">
                <!-- Страны появятся здесь -->
            </div>
            
            <!-- Легенда карты -->
            <div class="map-legend">
                <div class="panel-title">🗺️ Легенда</div>
                <div class="legend-item">
                    <div class="legend-color legend-player"></div>
                    <span>Твоя страна</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color legend-captured"></div>
                    <span>Захваченные страны</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color legend-enemy"></div>
                    <span>Вражеские страны</span>
                </div>
            </div>
        </div>
        
        <div class="right-panel">
            <div class="tab-buttons">
                <div class="tab-btn active" data-tab="actions">🎯 Действия</div>
                <div class="tab-btn" data-tab="military">⚔️ Армия</div>
                <div class="tab-btn" data-tab="build">🏗️ Строить</div>
                <div class="tab-btn" data-tab="tech">🔬 Наука</div>
            </div>
            
            <div class="tab-content active" id="actions">
                <div class="panel">
                    <div class="panel-title">🚀 Быстрые команды</div>
                    <div class="action-buttons">
                        <button class="action-btn" id="nextTurn">⏭️ Следующий ход</button>
                        <button class="action-btn build" id="buildCity">🏙️ Построить город</button>
                        <button class="action-btn military" id="trainArmy">💂‍♂️ Нанять солдат</button>
                        <button class="action-btn tech" id="research">🔍 Исследовать</button>
                        <button class="action-btn diplomacy" id="makeFriends">🤝 Дружить</button>
                        <button class="action-btn" id="collectTaxes">💰 Собрать налоги</button>
                    </div>
                </div>
                
                <div class="panel">
                    <div class="panel-title">🎯 Захват территорий</div>
                    <div id="availableTerritories"></div>
                </div>
            </div>
            
            <div class="tab-content" id="military">
                <div class="panel">
                    <div class="panel-title">⚔️ Военная мощь</div>
                    <div class="action-buttons">
                        <button class="action-btn military" id="recruitSoldiers">👮 Солдаты (-$100)</button>
                        <button class="action-btn military" id="buildTanks">🎯 Танки (-$300)</button>
                        <button class="action-btn military" id="buildPlanes">✈️ Самолеты (-$500)</button>
                        <button class="action-btn military" id="buildShips">⛴️ Корабли (-$700)</button>
                        <button class="action-btn military" id="fortify">🏰 Укрепить (-$200)</button>
                        <button class="action-btn military" id="attack">💥 Атаковать!</button>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-title">🛡️ Оборона</div>
                    <div>🛡️ Укрепления: <span id="defenseLevel">0</span></div>
                    <div>🎯 Бонус к защите: <span id="defenseBonus">0%</span></div>
                    <button class="action-btn military" id="buildDefenses">🛡️ Построить укрепления (-$150)</button>
                </div>
            </div>
            
            <div class="tab-content" id="build">
                <div class="panel">
                    <div class="panel-title">🏗️ Развитие страны</div>
                    <div class="action-buttons">
                        <button class="action-btn build" id="buildSchool">🏫 Школа (-$150)</button>
                        <button class="action-btn build" id="buildFactory">🏭 Фабрика (-$400)</button>
                        <button class="action-btn build" id="buildHospital">🏥 Больница (-$250)</button>
                        <button class="action-btn build" id="buildFarm">🚜 Ферма (-$100)</button>
                        <button class="action-btn build" id="buildRoad">🛣️ Дорога (-$80)</button>
                        <button class="action-btn build" id="buildPark">🌳 Парк (-$50)</button>
                    </div>
                </div>
            </div>
            
            <div class="tab-content" id="tech">
                <div class="panel">
                    <div class="panel-title">🔬 Технологии будущего</div>
                    <div class="action-buttons">
                        <button class="action-btn tech" id="researchRadio">📻 Радио (-$200)</button>
                        <button class="action-btn tech" id="researchCar">🚗 Машины (-$350)</button>
                        <button class="action-btn tech" id="researchMedicine">💊 Медицина (-$280)</button>
                        <button class="action-btn tech" id="researchElectricity">💡 Электричество (-$400)</button>
                        <button class="action-btn tech" id="researchFlight">🛩️ Авиация (-$600)</button>
                        <button class="action-btn tech" id="researchRocket">🚀 Ракеты (-$800)</button>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="bottom-panel">
            <div class="resources">
                <div class="resource">
                    <span>💰</span>
                    <span class="resource-value" id="resourceMoney">$1000</span>
                </div>
                <div class="resource">
                    <span>👨‍👩‍👧‍👦</span>
                    <span class="resource-value" id="resourcePeople">1M</span>
                </div>
                <div class="resource">
                    <span>⚔️</span>
                    <span class="resource-value" id="resourceArmy">100</span>
                </div>
                <div class="resource">
                    <span>🔬</span>
                    <span class="resource-value" id="resourceTech">10</span>
                </div>
                <div class="resource">
                    <span>😊</span>
                    <span class="resource-value" id="resourceHappy">80%</span>
                </div>
            </div>
            
            <div style="margin-left: auto;">
                <button class="action-btn" id="quickSave">💾 Сохранить игру</button>
            </div>
        </div>
    </div>

    <!-- Модальное окно для атаки -->
    <div class="modal" id="attackModal">
        <div class="modal-content">
            <div class="modal-title">🎯 Выбери страну для атаки</div>
            <div class="attack-country-list" id="attackCountryList">
                <!-- Список стран для атаки -->
            </div>
            <div class="attack-info" id="attackInfo">
                Выбери страну для просмотра информации о битве
            </div>
            
            <div class="panel">
                <div class="panel-title">⚔️ Тип атаки</div>
                <div class="attack-options" id="attackOptions">
                    <div class="attack-option" data-type="light">
                        <div>⚡ Быстрая атака</div>
                        <div style="font-size: 10px;">Малые потери, низкий урон</div>
                    </div>
                    <div class="attack-option" data-type="normal">
                        <div>⚔️ Стандартная атака</div>
                        <div style="font-size: 10px;">Средние потери, средний урон</div>
                    </div>
                    <div class="attack-option" data-type="heavy">
                        <div>💥 Мощная атака</div>
                        <div style="font-size: 10px;">Высокие потери, большой урон</div>
                    </div>
                    <div class="attack-option" data-type="blitz">
                        <div>🚀 Блицкриг</div>
                        <div style="font-size: 10px;">Огромные потери, максимальный урон</div>
                    </div>
                </div>
            </div>
            
            <div class="battle-progress">
                <div class="battle-progress-fill" id="battleProgress"></div>
            </div>
            
            <div class="battle-result" id="battleResult"></div>
            <div class="modal-buttons">
                <button class="modal-btn cancel" id="closeAttackModal">❌ Отмена</button>
                <button class="modal-btn attack" id="confirmAttack">💥 Начать атаку!</button>
            </div>
        </div>
    </div>

    <div class="notification" id="notification">
        <div id="notificationText">Добро пожаловать в World Commander! 🎮</div>
    </div>

    <script>
        // Игровые данные
        const gameData = {
            playerCountry: null,
            selectedEnemyForAttack: null,
            selectedAttackType: 'normal',
            battleHistory: [],
            capturedCountries: [], // Массив для хранения захваченных стран
            countries: [
                { 
                    id: 1, 
                    name: "🇺🇸 Америка", 
                    color: "#3C3B6E",
                    money: 2000,
                    population: 130000000,
                    army: 200,
                    tech: 30,
                    happiness: 80,
                    defense: 0,
                    territories: ['Нью-Йорк', 'Калифорния', 'Техас'],
                    position: { left: '15%', top: '40%', width: '12%', height: '15%' },
                    relations: {}
                },
                { 
                    id: 2, 
                    name: "🇷🇺 Россия", 
                    color: "#4CAF50",
                    money: 1500,
                    population: 170000000,
                    army: 300,
                    tech: 20,
                    happiness: 75,
                    defense: 5,
                    territories: ['Москва', 'Сибирь', 'Урал'],
                    position: { left: '60%', top: '25%', width: '20%', height: '25%' },
                    relations: {}
                },
                { 
                    id: 3, 
                    name: "🇩🇪 Германия", 
                    color: "#000000",
                    money: 1800,
                    population: 70000000,
                    army: 250,
                    tech: 40,
                    happiness: 70,
                    defense: 3,
                    territories: ['Берлин', 'Бавария', 'Рур'],
                    position: { left: '48%', top: '35%', width: '8%', height: '8%' },
                    relations: {}
                },
                { 
                    id: 4, 
                    name: "🇬🇧 Англия", 
                    color: "#012169",
                    money: 1200,
                    population: 47000000,
                    army: 150,
                    tech: 35,
                    happiness: 85,
                    defense: 8,
                    territories: ['Лондон', 'Манчестер', 'Шотландия'],
                    position: { left: '42%', top: '30%', width: '6%', height: '6%' },
                    relations: {}
                },
                { 
                    id: 5, 
                    name: "🇫🇷 Франция", 
                    color: "#0055A4",
                    money: 1400,
                    population: 41000000,
                    army: 180,
                    tech: 25,
                    happiness: 80,
                    defense: 4,
                    territories: ['Париж', 'Марсель', 'Лион'],
                    position: { left: '45%', top: '38%', width: '7%', height: '7%' },
                    relations: {}
                },
                { 
                    id: 6, 
                    name: "🇯🇵 Япония", 
                    color: "#BC002D",
                    money: 1600,
                    population: 70000000,
                    army: 220,
                    tech: 35,
                    happiness: 75,
                    defense: 6,
                    territories: ['Токио', 'Осака', 'Киото'],
                    position: { left: '80%', top: '40%', width: '8%', height: '10%' },
                    relations: {}
                },
                { 
                    id: 7, 
                    name: "🇨🇳 Китай", 
                    color: "#DE2910",
                    money: 1200,
                    population: 500000000,
                    army: 400,
                    tech: 15,
                    happiness: 65,
                    defense: 2,
                    territories: ['Пекин', 'Шанхай', 'Гуанчжоу'],
                    position: { left: '70%', top: '45%', width: '15%', height: '20%' },
                    relations: {}
                },
                { 
                    id: 8, 
                    name: "🇮🇳 Индия", 
                    color: "#FF9933",
                    money: 1000,
                    population: 350000000,
                    army: 180,
                    tech: 10,
                    happiness: 70,
                    defense: 1,
                    territories: ['Дели', 'Мумбаи', 'Калькутта'],
                    position: { left: '65%', top: '55%', width: '10%', height: '15%' },
                    relations: {}
                },
                { 
                    id: 9, 
                    name: "🇧🇷 Бразилия", 
                    color: "#009C3B",
                    money: 1100,
                    population: 40000000,
                    army: 120,
                    tech: 20,
                    happiness: 80,
                    defense: 2,
                    territories: ['Бразилиа', 'Сан-Паулу', 'Рио'],
                    position: { left: '30%', top: '65%', width: '10%', height: '20%' },
                    relations: {}
                },
                { 
                    id: 10, 
                    name: "🇨🇦 Канада", 
                    color: "#FF0000",
                    money: 1300,
                    population: 11000000,
                    army: 100,
                    tech: 30,
                    happiness: 85,
                    defense: 3,
                    territories: ['Оттава', 'Торонто', 'Ванкувер'],
                    position: { left: '18%', top: '25%', width: '15%', height: '20%' },
                    relations: {}
                }
            ],
            territories: [
                { id: 1, name: "Польша", owner: null, population: 30000000 },
                { id: 2, name: "Испания", owner: null, population: 25000000 },
                { id: 3, name: "Швеция", owner: null, population: 6000000 },
                { id: 4, name: "Италия", owner: null, population: 42000000 },
                { id: 5, name: "Австралия", owner: null, population: 7000000 }
            ],
            turn: 1,
            year: 1936
        };

        // Типы атак и их характеристики
        const attackTypes = {
            light: {
                name: "Быстрая атака",
                playerLossMultiplier: 0.1,
                enemyLossMultiplier: 0.2,
                cost: 50,
                successChanceBonus: 0.1,
                captureChance: 0.1 // 10% шанс захвата страны
            },
            normal: {
                name: "Стандартная атака",
                playerLossMultiplier: 0.2,
                enemyLossMultiplier: 0.4,
                cost: 100,
                successChanceBonus: 0,
                captureChance: 0.2 // 20% шанс захвата страны
            },
            heavy: {
                name: "Мощная атака",
                playerLossMultiplier: 0.4,
                enemyLossMultiplier: 0.7,
                cost: 200,
                successChanceBonus: -0.1,
                captureChance: 0.3 // 30% шанс захвата страны
            },
            blitz: {
                name: "Блицкриг",
                playerLossMultiplier: 0.6,
                enemyLossMultiplier: 0.9,
                cost: 300,
                successChanceBonus: -0.2,
                captureChance: 0.5 // 50% шанс захвата страны
            }
        };

        // Инициализация игры
        function initGame() {
            createWorldMap();
            renderCountryList();
            setupEventListeners();
            updateUI();
            showNotification('🎮 Добро пожаловать в World Commander! Выбери страну! 🌍');
        }

        // Создание карты мира
        function createWorldMap() {
            const map = document.getElementById('worldMap');
            map.innerHTML = '';
            
            gameData.countries.forEach(country => {
                const countryDiv = document.createElement('div');
                countryDiv.className = 'country';
                
                // Проверяем, является ли страна захваченной
                if (gameData.capturedCountries.includes(country.id)) {
                    countryDiv.classList.add('captured');
                    countryDiv.style.background = 'linear-gradient(135deg, #ffd93d, #ffb347)';
                } else {
                    countryDiv.style.backgroundColor = country.color;
                }
                
                countryDiv.style.left = country.position.left;
                countryDiv.style.top = country.position.top;
                countryDiv.style.width = country.position.width;
                countryDiv.style.height = country.position.height;
                
                const nameDiv = document.createElement('div');
                nameDiv.className = 'country-name';
                nameDiv.textContent = country.name;
                countryDiv.appendChild(nameDiv);
                
                countryDiv.title = `${country.name}\nАрмия: ${country.army}\nДеньги: $${country.money}\nЗащита: ${country.defense}`;
                
                countryDiv.addEventListener('click', () => selectCountry(country.id));
                map.appendChild(countryDiv);
            });

            // Обновляем классы стран после создания карты
            updateCountryClasses();
        }

        // Обновление классов стран на карте
        function updateCountryClasses() {
            document.querySelectorAll('.country').forEach(country => {
                const countryName = country.querySelector('.country-name').textContent;
                
                // Сбрасываем все классы
                country.classList.remove('player', 'enemy', 'captured');
                
                // Если это страна игрока
                if (gameData.playerCountry && countryName === gameData.playerCountry.name) {
                    country.classList.add('player');
                } 
                // Если это захваченная страна
                else if (gameData.capturedCountries.includes(
                    gameData.countries.find(c => c.name === countryName)?.id
                )) {
                    country.classList.add('captured');
                    country.style.background = 'linear-gradient(135deg, #ffd93d, #ffb347)';
                }
                // Если это вражеская страна
                else {
                    country.classList.add('enemy');
                }
            });
        }

        // Список стран для выбора
        function renderCountryList() {
            const countryList = document.getElementById('countryList');
            countryList.innerHTML = '';
            
            gameData.countries.forEach(country => {
                // Пропускаем захваченные страны в списке выбора
                if (gameData.capturedCountries.includes(country.id)) {
                    return;
                }
                
                const item = document.createElement('div');
                item.className = 'country-item';
                item.innerHTML = `
                    <strong>${country.name}</strong>
                    <div style="font-size: 10px;">
                        💰 $${country.money} | ⚔️ ${country.army} | 🛡️ ${country.defense}
                    </div>
                `;
                item.addEventListener('click', () => selectCountry(country.id));
                countryList.appendChild(item);
            });
        }

        // Выбор страны
        function selectCountry(countryId) {
            // Не позволяем выбрать захваченную страну
            if (gameData.capturedCountries.includes(countryId)) {
                showNotification('❌ Эта страна уже захвачена!');
                return;
            }
            
            gameData.playerCountry = gameData.countries.find(c => c.id === countryId);
            
            // Обновляем выделение
            document.querySelectorAll('.country-item').forEach(item => {
                item.classList.remove('selected');
            });
            
            const countryIndex = gameData.countries.findIndex(c => c.id === countryId);
            if (countryIndex !== -1) {
                document.querySelectorAll('.country-item')[countryIndex].classList.add('selected');
            }
            
            updateCountryClasses();
            updateUI();
            updateAvailableTerritories();
            updateBattleHistory();
            showNotification(`🎉 Ты выбрал ${gameData.playerCountry.name}!`);
        }

        // Обновление интерфейса
        function updateUI() {
            if (!gameData.playerCountry) return;
            
            document.getElementById('playerName').textContent = gameData.playerCountry.name;
            document.getElementById('gameTurn').textContent = gameData.turn;
            document.getElementById('gameYear').textContent = gameData.year;
            
            document.getElementById('statPopulation').textContent = (gameData.playerCountry.population / 1000000).toFixed(1) + 'M';
            document.getElementById('statMoney').textContent = gameData.playerCountry.money;
            document.getElementById('statArmy').textContent = gameData.playerCountry.army;
            document.getElementById('statTech').textContent = gameData.playerCountry.tech;
            document.getElementById('statHappiness').textContent = gameData.playerCountry.happiness;
            document.getElementById('statDefense').textContent = gameData.playerCountry.defense;
            
            // Оборона
            document.getElementById('defenseLevel').textContent = gameData.playerCountry.defense;
            document.getElementById('defenseBonus').textContent = (gameData.playerCountry.defense * 5) + '%';
            
            // Ресурсы в нижней панели
            document.getElementById('resourceMoney').textContent = '$' + gameData.playerCountry.money;
            document.getElementById('resourcePeople').textContent = (gameData.playerCountry.population / 1000000).toFixed(1) + 'M';
            document.getElementById('resourceArmy').textContent = gameData.playerCountry.army;
            document.getElementById('resourceTech').textContent = gameData.playerCountry.tech;
            document.getElementById('resourceHappy').textContent = gameData.playerCountry.happiness + '%';
            
            // Обновляем список территорий игрока
            updatePlayerTerritories();
        }

        // Обновление списка территорий игрока
        function updatePlayerTerritories() {
            const territoriesList = document.getElementById('playerTerritories');
            territoriesList.innerHTML = '';
            
            if (gameData.playerCountry.territories.length === 0) {
                territoriesList.innerHTML = '<div style="text-align: center; font-style: italic;">Нет территорий</div>';
                return;
            }
            
            gameData.playerCountry.territories.forEach(territory => {
                const tag = document.createElement('span');
                tag.className = 'territory-tag';
                tag.textContent = territory;
                territoriesList.appendChild(tag);
            });
        }

        // Обновление истории битв
        function updateBattleHistory() {
            const battleHistory = document.getElementById('battleHistory');
            battleHistory.innerHTML = '';
            
            const playerBattles = gameData.battleHistory.filter(battle => 
                battle.attacker === gameData.playerCountry.id || battle.defender === gameData.playerCountry.id
            );
            
            if (playerBattles.length === 0) {
                battleHistory.innerHTML = '<div style="text-align: center; font-style: italic;">Нет завершенных битв</div>';
                return;
            }
            
            playerBattles.slice(-5).reverse().forEach(battle => {
                const item = document.createElement('div');
                item.className = `battle-history-item ${battle.victory ? 'victory' : 'defeat'}`;
                
                const attacker = gameData.countries.find(c => c.id === battle.attacker);
                const defender = gameData.countries.find(c => c.id === battle.defender);
                
                if (battle.attacker === gameData.playerCountry.id) {
                    item.textContent = `⚔️ ${battle.victory ? 'Победа' : 'Поражение'} против ${defender.name}`;
                } else {
                    item.textContent = `🛡️ ${battle.victory ? 'Поражение' : 'Победа'} против ${attacker.name}`;
                }
                
                battleHistory.appendChild(item);
            });
        }

        // Доступные территории для захвата
        function updateAvailableTerritories() {
            const territoriesDiv = document.getElementById('availableTerritories');
            territoriesDiv.innerHTML = '';
            
            gameData.territories.forEach(territory => {
                if (!territory.owner) {
                    const div = document.createElement('div');
                    div.className = 'territory-item';
                    div.innerHTML = `
                        <strong>${territory.name}</strong>
                        <div style="font-size: 10px;">👨‍👩‍👧‍👦 ${(territory.population / 1000000).toFixed(1)}M человек</div>
                        <button class="action-btn military" onclick="conquerTerritory(${territory.id})" style="font-size: 10px; padding: 3px 6px; margin-top: 5px;">
                            🎯 Захватить (-$300)
                        </button>
                    `;
                    territoriesDiv.appendChild(div);
                }
            });
        }

        // Захват территории
        function conquerTerritory(territoryId) {
            if (!gameData.playerCountry) {
                showNotification('Сначала выбери страну!');
                return;
            }
            
            const territory = gameData.territories.find(t => t.id === territoryId);
            if (gameData.playerCountry.money >= 300) {
                gameData.playerCountry.money -= 300;
                territory.owner = gameData.playerCountry.id;
                gameData.playerCountry.population += territory.population;
                gameData.playerCountry.army += 50;
                
                updateUI();
                updateAvailableTerritories();
                showNotification(`🎉 Ты захватил ${territory.name}! +50 армии`);
            } else {
                showNotification('❌ Не хватает денег! Нужно $300');
            }
        }

        // Следующий ход
        function nextTurn() {
            if (!gameData.playerCountry) {
                showNotification('Сначала выбери страну!');
                return;
            }
            
            gameData.turn++;
            gameData.year++;
            
            // Доходы за ход
            const income = 200 + (gameData.playerCountry.tech * 10);
            gameData.playerCountry.money += income;
            gameData.playerCountry.army += 10;
            gameData.playerCountry.tech += 1;
            
            updateUI();
            showNotification(`📈 Ход ${gameData.turn}! +$${income}, +10 армии`);
        }

        // Открытие модального окна атаки
        function openAttackModal() {
            if (!gameData.playerCountry) {
                showNotification('Сначала выбери страну!');
                return;
            }

            const modal = document.getElementById('attackModal');
            const attackList = document.getElementById('attackCountryList');
            const attackInfo = document.getElementById('attackInfo');
            const battleResult = document.getElementById('battleResult');
            const battleProgress = document.getElementById('battleProgress');

            // Сбрасываем состояние
            gameData.selectedEnemyForAttack = null;
            gameData.selectedAttackType = 'normal';
            attackInfo.innerHTML = 'Выбери страну для просмотра информации о битве';
            battleResult.style.display = 'none';
            battleResult.className = 'battle-result';
            battleProgress.style.width = '0%';

            // Сбрасываем выбор типа атаки
            document.querySelectorAll('.attack-option').forEach(option => {
                option.classList.remove('selected');
            });
            document.querySelector('.attack-option[data-type="normal"]').classList.add('selected');

            // Заполняем список вражеских стран
            attackList.innerHTML = '';
            gameData.countries.forEach(country => {
                // Показываем только не захваченные вражеские страны
                if (country.id !== gameData.playerCountry.id && !gameData.capturedCountries.includes(country.id)) {
                    const item = document.createElement('div');
                    item.className = 'attack-country-item';
                    item.innerHTML = `
                        <strong>${country.name}</strong>
                        <div style="font-size: 11px; margin-top: 5px;">
                            💰 $${country.money} | ⚔️ ${country.army} | 🛡️ ${country.defense} | 😊 ${country.happiness}%
                        </div>
                    `;
                    
                    item.addEventListener('click', () => selectEnemyForAttack(country, item));
                    attackList.appendChild(item);
                }
            });

            modal.style.display = 'flex';
        }

        // Выбор врага для атаки
        function selectEnemyForAttack(enemyCountry, element) {
            gameData.selectedEnemyForAttack = enemyCountry;
            
            // Обновляем выделение
            document.querySelectorAll('.attack-country-item').forEach(item => {
                item.classList.remove('selected');
            });
            element.classList.add('selected');
            
            // Показываем информацию о битве
            updateAttackInfo();
        }

        // Выбор типа атаки
        function selectAttackType(type, element) {
            gameData.selectedAttackType = type;
            
            // Обновляем выделение
            document.querySelectorAll('.attack-option').forEach(option => {
                option.classList.remove('selected');
            });
            element.classList.add('selected');
            
            // Обновляем информацию о битве
            if (gameData.selectedEnemyForAttack) {
                updateAttackInfo();
            }
        }

        // Обновление информации об атаке
        function updateAttackInfo() {
            const attackInfo = document.getElementById('attackInfo');
            const player = gameData.playerCountry;
            const enemy = gameData.selectedEnemyForAttack;
            const attackType = attackTypes[gameData.selectedAttackType];
            
            const playerPower = player.army;
            const enemyPower = enemy.army * (1 + enemy.defense * 0.05); // Учет защиты
            
            const baseWinChance = Math.min(0.9, Math.max(0.1, playerPower / (playerPower + enemyPower)));
            const finalWinChance = Math.min(0.95, Math.max(0.05, baseWinChance + attackType.successChanceBonus));
            
            const advantage = playerPower - enemyPower;
            
            let chanceText = '';
            if (finalWinChance > 0.7) chanceText = '🎯 ОТЛИЧНЫЕ шансы!';
            else if (finalWinChance > 0.5) chanceText = '👍 ХОРОШИЕ шансы';
            else if (finalWinChance > 0.3) chanceText = '⚠️ РИСКОВАННО';
            else chanceText = '💀 ОПАСНО!';
            
            attackInfo.innerHTML = `
                <strong>Информация о битве:</strong><br>
                ⚔️ Твоя армия: ${playerPower}<br>
                ⚔️ Армия врага: ${enemy.army} + ${enemy.defense * 5}% защиты<br>
                🎯 Тип атаки: ${attackType.name}<br>
                📊 Шанс победы: ${Math.round(finalWinChance * 100)}%<br>
                🎰 Шанс захвата: ${Math.round(attackType.captureChance * 100)}%<br>
                💰 Стоимость: $${attackType.cost}<br>
                ${chanceText}
            `;
        }

        // Подтверждение атаки
        function confirmAttack() {
            if (!gameData.selectedEnemyForAttack) {
                showNotification('Сначала выбери страну для атаки!');
                return;
            }

            const player = gameData.playerCountry;
            const enemy = gameData.selectedEnemyForAttack;
            const attackType = attackTypes[gameData.selectedAttackType];
            const battleResult = document.getElementById('battleResult');
            const battleProgress = document.getElementById('battleProgress');

            // Проверка денег
            if (player.money < attackType.cost) {
                showNotification(`❌ Не хватает денег! Нужно $${attackType.cost}`);
                return;
            }

            // Анимация прогресса битвы
            let progress = 0;
            const progressInterval = setInterval(() => {
                progress += 2;
                battleProgress.style.width = progress + '%';
                
                if (progress >= 100) {
                    clearInterval(progressInterval);
                    executeBattle();
                }
            }, 50);
        }

        // Выполнение битвы
        function executeBattle() {
            const player = gameData.playerCountry;
            const enemy = gameData.selectedEnemyForAttack;
            const attackType = attackTypes[gameData.selectedAttackType];
            const battleResult = document.getElementById('battleResult');

            // Расчет результата битвы
            const playerPower = player.army;
            const enemyPower = enemy.army * (1 + enemy.defense * 0.05); // Учет защиты
            
            const baseWinChance = Math.min(0.9, Math.max(0.1, playerPower / (playerPower + enemyPower)));
            const finalWinChance = Math.min(0.95, Math.max(0.05, baseWinChance + attackType.successChanceBonus));
            
            const isVictory = Math.random() < finalWinChance;
            
            // Стоимость атаки
            player.money -= attackType.cost;
            
            if (isVictory) {
                // Победа!
                const moneyGained = Math.floor(enemy.money * 0.3);
                const techGained = Math.floor(enemy.tech * 0.1);
                const armyLoss = Math.max(10, Math.floor(player.army * attackType.playerLossMultiplier));
                const enemyLoss = Math.floor(enemy.army * attackType.enemyLossMultiplier);
                
                player.money += moneyGained;
                player.tech += techGained;
                enemy.army -= enemyLoss;
                player.army -= armyLoss;
                
                // Попытка захвата страны
                let captureMessage = '';
                if (Math.random() < attackType.captureChance) {
                    // Захват страны!
                    const capturedTerritories = [...enemy.territories];
                    player.territories.push(...capturedTerritories);
                    player.population += enemy.population * 0.3; // +30% населения врага
                    enemy.population *= 0.7; // Враг теряет 30% населения
                    
                    // Добавляем страну в список захваченных
                    gameData.capturedCountries.push(enemy.id);
                    
                    captureMessage = `<br>🏆 ЗАХВАЧЕНА СТРАНА: ${enemy.name}!`;
                    showNotification(`🎉 ПОБЕДА! Ты захватил ${enemy.name}!`);
                } else {
                    // Захват территории с шансом
                    if (Math.random() < 0.3 && enemy.territories.length > 0) {
                        const capturedTerritory = enemy.territories.pop();
                        player.territories.push(capturedTerritory);
                        player.population += 5000000; // +5M населения за территорию
                        
                        captureMessage = `<br>🗺️ Захвачена территория: ${capturedTerritory}`;
                        showNotification(`🎉 Победа над ${enemy.name}! Захвачено $${moneyGained} и территория ${capturedTerritory}`);
                    } else {
                        showNotification(`🎉 Победа над ${enemy.name}! Захвачено $${moneyGained}`);
                    }
                }
                
                battleResult.className = 'battle-result victory';
                battleResult.innerHTML = `
                    🎉 ПОБЕДА!<br>
                    💰 Захвачено: $${moneyGained}<br>
                    🔬 Технологий: +${techGained}<br>
                    ⚔️ Потери армии: -${armyLoss}
                    ${captureMessage}
                `;
            } else {
                // Поражение
                const moneyLost = Math.floor(player.money * 0.1);
                const armyLoss = Math.max(20, Math.floor(player.army * attackType.playerLossMultiplier * 1.5));
                
                player.money -= moneyLost;
                player.army -= armyLoss;
                
                battleResult.className = 'battle-result defeat';
                battleResult.innerHTML = `
                    💀 ПОРАЖЕНИЕ!<br>
                    💰 Потеряно: $${moneyLost}<br>
                    ⚔️ Потери армии: -${armyLoss}
                `;
                
                showNotification(`💥 Поражение от ${enemy.name}! Потеряно $${moneyLost}`);
            }
            
            // Добавляем запись в историю битв
            gameData.battleHistory.push({
                attacker: player.id,
                defender: enemy.id,
                victory: isVictory,
                turn: gameData.turn
            });
            
            battleResult.style.display = 'block';
            updateUI();
            updateBattleHistory();
            
            // Обновляем карту, если страна была захвачена
            if (isVictory && Math.random() < attackType.captureChance) {
                createWorldMap();
                renderCountryList();
                updateCountryClasses();
            }
            
            // Визуальный эффект на карте
            const enemyCountryElement = document.querySelector(`.country .country-name[innerText="${enemy.name}"]`)?.parentElement;
            if (enemyCountryElement) {
                enemyCountryElement.classList.add('under-attack');
                setTimeout(() => {
                    enemyCountryElement.classList.remove('under-attack');
                }, 2000);
            }
        }

        // Закрытие модального окна
        function closeAttackModal() {
            document.getElementById('attackModal').style.display = 'none';
        }

        // Настройка обработчиков событий
        function setupEventListeners() {
            // Вкладки
            document.querySelectorAll('.tab-btn').forEach(btn => {
                btn.addEventListener('click', function() {
                    document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
                    document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));
                    
                    this.classList.add('active');
                    const tabId = this.getAttribute('data-tab');
                    document.getElementById(tabId).classList.add('active');
                });
            });
            
            // Основные кнопки
            document.getElementById('nextTurn').addEventListener('click', nextTurn);
            document.getElementById('collectTaxes').addEventListener('click', collectTaxes);
            document.getElementById('quickSave').addEventListener('click', quickSave);
            
            // Военные действия
            document.getElementById('recruitSoldiers').addEventListener('click', function() {
                militaryAction(100, 20, '👮 Наняты солдаты! +20 армии');
            });
            document.getElementById('buildTanks').addEventListener('click', function() {
                militaryAction(300, 50, '🎯 Построены танки! +50 армии');
            });
            document.getElementById('buildPlanes').addEventListener('click', function() {
                militaryAction(500, 80, '✈️ Построены самолеты! +80 армии');
            });
            document.getElementById('buildShips').addEventListener('click', function() {
                militaryAction(700, 100, '⛴️ Построены корабли! +100 армии');
            });
            document.getElementById('fortify').addEventListener('click', function() {
                militaryAction(200, 30, '🏰 Укреплены границы! +30 армии');
            });
            document.getElementById('buildDefenses').addEventListener('click', function() {
                if (gameData.playerCountry && gameData.playerCountry.money >= 150) {
                    gameData.playerCountry.money -= 150;
                    gameData.playerCountry.defense += 1;
                    updateUI();
                    showNotification('🛡️ Построены укрепления! +1 к защите');
                } else {
                    showNotification('❌ Не хватает денег!');
                }
            });
            document.getElementById('attack').addEventListener('click', openAttackModal);
            
            // Строительство
            document.getElementById('buildCity').addEventListener('click', function() {
                buildAction(400, 5000000, 5, '🏙️ Построен город! +5M человек');
            });
            document.getElementById('buildSchool').addEventListener('click', function() {
                buildAction(150, 0, 8, '🏫 Построена школа! +8 технологий');
            });
            document.getElementById('buildFactory').addEventListener('click', function() {
                buildAction(400, 0, 12, '🏭 Построена фабрика! +12 технологий');
            });
            document.getElementById('buildHospital').addEventListener('click', function() {
                buildAction(250, 0, 0, '🏥 Построена больница! +10% настроения', true);
            });
            document.getElementById('buildFarm').addEventListener('click', function() {
                buildAction(100, 2000000, 2, '🚜 Построена ферма! +2M человек');
            });
            document.getElementById('buildRoad').addEventListener('click', function() {
                buildAction(80, 0, 3, '🛣️ Построена дорога! +3 технологии');
            });
            document.getElementById('buildPark').addEventListener('click', function() {
                buildAction(50, 0, 0, '🌳 Построен парк! +5% настроения', true);
            });
            
            // Технологии
            document.getElementById('research').addEventListener('click', function() {
                researchAction(200, 10, '🔍 Исследования! +10 технологий');
            });
            document.getElementById('researchRadio').addEventListener('click', function() {
                researchAction(200, 8, '📻 Изобретено радио! +8 технологий');
            });
            document.getElementById('researchCar').addEventListener('click', function() {
                researchAction(350, 12, '🚗 Изобретены машины! +12 технологий');
            });
            document.getElementById('researchMedicine').addEventListener('click', function() {
                researchAction(280, 10, '💊 Развита медицина! +10 технологий');
            });
            document.getElementById('researchElectricity').addEventListener('click', function() {
                researchAction(400, 15, '💡 Использовано электричество! +15 технологий');
            });
            document.getElementById('researchFlight').addEventListener('click', function() {
                researchAction(600, 20, '🛩️ Развита авиация! +20 технологий');
            });
            document.getElementById('researchRocket').addEventListener('click', function() {
                researchAction(800, 25, '🚀 Запущены ракеты! +25 технологий');
            });
            
            // Дипломатия
            document.getElementById('makeFriends').addEventListener('click', function() {
                if (gameData.playerCountry && gameData.playerCountry.money >= 100) {
                    gameData.playerCountry.money -= 100;
                    gameData.playerCountry.happiness += 5;
                    updateUI();
                    showNotification('🤝 Подружился с соседями! +5% настроения');
                } else {
                    showNotification('❌ Не хватает денег!');
                }
            });

            // Тренировка армии
            document.getElementById('trainArmy').addEventListener('click', function() {
                militaryAction(150, 25, '💂‍♂️ Солдаты прошли тренировку! +25 армии');
            });
            
            // Модальное окно атаки
            document.getElementById('confirmAttack').addEventListener('click', confirmAttack);
            document.getElementById('closeAttackModal').addEventListener('click', closeAttackModal);
            
            // Выбор типа атаки
            document.querySelectorAll('.attack-option').forEach(option => {
                option.addEventListener('click', function() {
                    selectAttackType(this.getAttribute('data-type'), this);
                });
            });
            
            // Закрытие модального окна при клике вне его
            document.getElementById('attackModal').addEventListener('click', function(e) {
                if (e.target === this) {
                    closeAttackModal();
                }
            });
        }

        // Военные действия
        function militaryAction(cost, armyBonus, message) {
            if (gameData.playerCountry && gameData.playerCountry.money >= cost) {
                gameData.playerCountry.money -= cost;
                gameData.playerCountry.army += armyBonus;
                updateUI();
                showNotification(message);
            } else {
                showNotification('❌ Не хватает денег!');
            }
        }

        // Строительство
        function buildAction(cost, populationBonus, techBonus, message, isHappiness = false) {
            if (gameData.playerCountry && gameData.playerCountry.money >= cost) {
                gameData.playerCountry.money -= cost;
                gameData.playerCountry.population += populationBonus;
                gameData.playerCountry.tech += techBonus;
                if (isHappiness) {
                    gameData.playerCountry.happiness = Math.min(100, gameData.playerCountry.happiness + (message.includes('+10') ? 10 : 5));
                }
                updateUI();
                showNotification(message);
            } else {
                showNotification('❌ Не хватает денег!');
            }
        }

        // Исследования
        function researchAction(cost, techBonus, message) {
            if (gameData.playerCountry && gameData.playerCountry.money >= cost) {
                gameData.playerCountry.money -= cost;
                gameData.playerCountry.tech += techBonus;
                updateUI();
                showNotification(message);
            } else {
                showNotification('❌ Не хватает денег!');
            }
        }

        // Сбор налогов
        function collectTaxes() {
            if (gameData.playerCountry) {
                const tax = 300 + (gameData.playerCountry.tech * 20);
                gameData.playerCountry.money += tax;
                gameData.playerCountry.happiness = Math.max(0, gameData.playerCountry.happiness - 5);
                updateUI();
                showNotification(`💰 Собраны налоги: +$${tax} (-5% настроения)`);
            }
        }

        // Быстрое сохранение
        function quickSave() {
            localStorage.setItem('worldCommanderSave', JSON.stringify(gameData));
            showNotification('💾 Игра сохранена!');
        }

        // Показать уведомление
        function showNotification(text) {
            const notification = document.getElementById('notification');
            const notificationText = document.getElementById('notificationText');
            
            notificationText.textContent = text;
            notification.classList.add('show');
            
            setTimeout(() => {
                notification.classList.remove('show');
            }, 4000);
        }

        // Запуск игры
        window.addEventListener('DOMContentLoaded', initGame);
    </script>
</body>
</html>

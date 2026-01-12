# recipe_app

A new Flutter project.
# Flutter_recipe_app_spoonacular
<img width="377" height="808" alt="8" src="https://github.com/user-attachments/assets/01ec951f-e7bb-4d02-8653-591bc0695bdc" />
<img width="413" height="916" alt="2" src="https://github.com/user-attachments/assets/97629244-477c-4523-9038-96c9eb7dbeb7" />
<img width="1451" height="615" alt="resp2" src="https://github.com/user-attachments/assets/92fb7bd5-73f9-4642-8728-66a7998fc254" />
<img width="607" height="614" alt="resp" src="https://github.com/user-attachments/assets/168faefe-68d9-4ebb-b93e-999c3526818f" />
<img width="499" height="988" alt="fav" src="https://github.com/user-attachments/assets/f1def2d4-49ab-4267-affb-774bd384a97f" />
<img width="495" height="1080" alt="Capture" src="https://github.com/user-attachments/assets/378038d0-2726-4871-bedd-dae51d9557db" />
<img width="330" height="839" alt="alert" src="https://github.com/user-attachments/assets/265cdd40-929f-42c7-8d04-dd918d7b264e" />
<img width="416" height="857" alt="3" src="https://github.com/user-attachments/assets/9100b3a8-ca10-466e-9ad9-0f2e8a895d95" /><img width="415" height="868" alt="5" src="https://github.com/user-attachments/assets/f96ebafc-db24-4043-9fb9-8afed37681df" />
<img width="406" height="862" alt="4" src="https://github.com/user-attachments/assets/16a848a3-e8bc-4aab-bcc6-995e364d5411" />
[mockups.html](https://github.com/user-attachments/files/24563371/mockups.html)
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recipe Book App - Visual Mockups</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        header {
            text-align: center;
            color: white;
            margin-bottom: 40px;
        }

        h1 {
            font-size: 2.8em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .subtitle {
            font-size: 1.2em;
            opacity: 0.9;
        }

        .mockups-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        .phone-frame {
            background: #1a1a1a;
            border-radius: 35px;
            padding: 12px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.5);
            position: relative;
        }

        .phone-notch {
            width: 150px;
            height: 25px;
            background: #1a1a1a;
            border-radius: 0 0 15px 15px;
            position: absolute;
            top: 12px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 10;
        }

        .phone-screen {
            background: white;
            border-radius: 25px;
            overflow: hidden;
            height: 650px;
            position: relative;
        }

        .screen-header {
            background: linear-gradient(135deg, #ff6b6b 0%, #ff8e53 100%);
            color: white;
            padding: 50px 20px 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .screen-title {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .search-bar {
            background: white;
            border-radius: 25px;
            padding: 12px 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .search-icon {
            color: #999;
            font-size: 18px;
        }

        .search-input {
            border: none;
            outline: none;
            flex: 1;
            color: #333;
            font-size: 14px;
        }

        .filter-chips {
            display: flex;
            gap: 8px;
            overflow-x: auto;
            padding-bottom: 5px;
        }

        .chip {
            background: rgba(255,255,255,0.3);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 13px;
            white-space: nowrap;
            border: 1px solid rgba(255,255,255,0.4);
        }

        .chip.active {
            background: white;
            color: #ff6b6b;
            font-weight: bold;
        }

        .recipe-grid {
            padding: 15px;
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px;
            overflow-y: auto;
            height: calc(650px - 200px);
        }

        .recipe-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }

        .recipe-card:hover {
            transform: translateY(-4px);
        }

        .recipe-image {
            width: 100%;
            height: 120px;
            background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            position: relative;
        }

        .recipe-image.pasta { background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%); }
        .recipe-image.pizza { background: linear-gradient(135deg, #ff7675 0%, #d63031 100%); }
        .recipe-image.salad { background: linear-gradient(135deg, #55efc4 0%, #00b894 100%); }
        .recipe-image.burger { background: linear-gradient(135deg, #fab1a0 0%, #e17055 100%); }

        .favorite-btn {
            position: absolute;
            top: 8px;
            right: 8px;
            background: white;
            width: 28px;
            height: 28px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
            cursor: pointer;
        }

        .recipe-info {
            padding: 10px;
        }

        .recipe-name {
            font-weight: bold;
            font-size: 14px;
            color: #333;
            margin-bottom: 5px;
        }

        .recipe-meta {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            color: #666;
        }

        .detail-screen {
            height: 650px;
            overflow-y: auto;
        }

        .detail-hero {
            width: 100%;
            height: 250px;
            background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 80px;
            position: relative;
        }

        .back-btn {
            position: absolute;
            top: 50px;
            left: 15px;
            background: white;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            cursor: pointer;
        }

        .fav-btn-detail {
            position: absolute;
            top: 50px;
            right: 15px;
            background: white;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            cursor: pointer;
        }

        .detail-content {
            padding: 20px;
        }

        .detail-title {
            font-size: 24px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .rating {
            color: #ffa502;
            font-size: 18px;
            margin-bottom: 15px;
        }

        .badges {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .badge {
            background: #f0f0f0;
            padding: 8px 12px;
            border-radius: 20px;
            font-size: 12px;
            color: #666;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .section-title {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin: 20px 0 12px;
        }

        .ingredient {
            background: #f8f9fa;
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .checkbox {
            width: 20px;
            height: 20px;
            border: 2px solid #ddd;
            border-radius: 5px;
        }

        .step {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 10px;
            border-left: 4px solid #ff6b6b;
        }

        .step-number {
            display: inline-block;
            background: #ff6b6b;
            color: white;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            text-align: center;
            line-height: 24px;
            font-size: 12px;
            font-weight: bold;
            margin-right: 10px;
        }

        .favorites-screen {
            height: 650px;
            overflow-y: auto;
        }

        .empty-state {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 400px;
            color: #999;
        }

        .empty-icon {
            font-size: 80px;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .empty-text {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .empty-subtext {
            font-size: 14px;
        }

        .bottom-nav {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: white;
            border-top: 1px solid #eee;
            display: flex;
            justify-content: space-around;
            padding: 12px 0;
        }

        .nav-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 4px;
            color: #999;
            font-size: 12px;
            cursor: pointer;
        }

        .nav-item.active {
            color: #ff6b6b;
        }

        .nav-icon {
            font-size: 24px;
        }

        .label-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .label-card h2 {
            color: #333;
            margin-bottom: 10px;
            text-align: center;
            font-size: 1.3em;
        }

        .label-card p {
            color: #666;
            text-align: center;
            font-size: 0.95em;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>📱 Recipe Book App - Visual Mockups</h1>
            <p class="subtitle">Interactive UI Design Preview</p>
        </header>

        <div class="mockups-container">
            <!-- Home Screen -->
            <div>
                <div class="label-card">
                    <h2>🏠 Home Screen</h2>
                    <p>Browse recipes with search and filters</p>
                </div>
                <div class="phone-frame">
                    <div class="phone-notch"></div>
                    <div class="phone-screen">
                        <div class="screen-header">
                            <div class="screen-title">Recipe Book</div>
                            <div class="search-bar">
                                <span class="search-icon">🔍</span>
                                <input type="text" class="search-input" placeholder="Search recipes...">
                            </div>
                            <div class="filter-chips">
                                <div class="chip active">All</div>
                                <div class="chip">Breakfast</div>
                                <div class="chip">Lunch</div>
                                <div class="chip">Dinner</div>
                                <div class="chip">Dessert</div>
                            </div>
                        </div>
                        <div class="recipe-grid">
                            <div class="recipe-card">
                                <div class="recipe-image pasta">
                                    🍝
                                    <div class="favorite-btn">🤍</div>
                                </div>
                                <div class="recipe-info">
                                    <div class="recipe-name">Creamy Pasta</div>
                                    <div class="recipe-meta">
                                        <span>⏱️ 25 min</span>
                                        <span>⭐ 4.5</span>
                                    </div>
                                </div>
                            </div>

                            <div class="recipe-card">
                                <div class="recipe-image pizza">
                                    🍕
                                    <div class="favorite-btn">❤️</div>
                                </div>
                                <div class="recipe-info">
                                    <div class="recipe-name">Margherita Pizza</div>
                                    <div class="recipe-meta">
                                        <span>⏱️ 45 min</span>
                                        <span>⭐ 4.8</span>
                                    </div>
                                </div>
                            </div>

                            <div class="recipe-card">
                                <div class="recipe-image salad">
                                    🥗
                                    <div class="favorite-btn">🤍</div>
                                </div>
                                <div class="recipe-info">
                                    <div class="recipe-name">Greek Salad</div>
                                    <div class="recipe-meta">
                                        <span>⏱️ 15 min</span>
                                        <span>⭐ 4.3</span>
                                    </div>
                                </div>
                            </div>

                            <div class="recipe-card">
                                <div class="recipe-image burger">
                                    🍔
                                    <div class="favorite-btn">🤍</div>
                                </div>
                                <div class="recipe-info">
                                    <div class="recipe-name">Classic Burger</div>
                                    <div class="recipe-meta">
                                        <span>⏱️ 30 min</span>
                                        <span>⭐ 4.6</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="bottom-nav">
                            <div class="nav-item active">
                                <div class="nav-icon">🏠</div>
                                <div>Home</div>
                            </div>
                            <div class="nav-item">
                                <div class="nav-icon">❤️</div>
                                <div>Favorites</div>
                            </div>
                            <div class="nav-item">
                                <div class="nav-icon">👤</div>
                                <div>Profile</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Detail Screen -->
            <div>
                <div class="label-card">
                    <h2>📄 Recipe Detail Screen</h2>
                    <p>Full recipe with ingredients and steps</p>
                </div>
                <div class="phone-frame">
                    <div class="phone-notch"></div>
                    <div class="phone-screen">
                        <div class="detail-screen">
                            <div class="detail-hero pasta">
                                🍝
                                <div class="back-btn">←</div>
                                <div class="fav-btn-detail">❤️</div>
                            </div>
                            <div class="detail-content">
                                <div class="detail-title">Creamy Pasta Carbonara</div>
                                <div class="rating">⭐⭐⭐⭐⭐ 4.5</div>
                                <div class="badges">
                                    <div class="badge">⏱️ 25 min</div>
                                    <div class="badge">👥 4 servings</div>
                                    <div class="badge">📊 Medium</div>
                                </div>

                                <div class="section-title">Ingredients</div>
                                <div class="ingredient">
                                    <div class="checkbox"></div>
                                    <div>400g Spaghetti</div>
                                </div>
                                <div class="ingredient">
                                    <div class="checkbox"></div>
                                    <div>200g Pancetta</div>
                                </div>
                                <div class="ingredient">
                                    <div class="checkbox"></div>
                                    <div>4 Egg yolks</div>
                                </div>
                                <div class="ingredient">
                                    <div class="checkbox"></div>
                                    <div>100g Parmesan cheese</div>
                                </div>

                                <div class="section-title">Instructions</div>
                                <div class="step">
                                    <span class="step-number">1</span>
                                    Boil pasta in salted water until al dente
                                </div>
                                <div class="step">
                                    <span class="step-number">2</span>
                                    Cook pancetta until crispy in a large pan
                                </div>
                                <div class="step">
                                    <span class="step-number">3</span>
                                    Mix egg yolks with grated parmesan
                                </div>
                                <div class="step">
                                    <span class="step-number">4</span>
                                    Combine pasta with pancetta and egg mixture
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Favorites Screen -->
            <div>
                <div class="label-card">
                    <h2>💖 Favorites Screen</h2>
                    <p>Saved recipes for quick access</p>
                </div>
                <div class="phone-frame">
                    <div class="phone-notch"></div>
                    <div class="phone-screen">
                        <div class="favorites-screen">
                            <div class="screen-header">
                                <div class="screen-title">My Favorites</div>
                            </div>
                            <div class="recipe-grid" style="height: auto; padding: 15px;">
                                <div class="recipe-card">
                                    <div class="recipe-image pizza">
                                        🍕
                                        <div class="favorite-btn">❤️</div>
                                    </div>
                                    <div class="recipe-info">
                                        <div class="recipe-name">Margherita Pizza</div>
                                        <div class="recipe-meta">
                                            <span>⏱️ 45 min</span>
                                            <span>⭐ 4.8</span>
                                        </div>
                                    </div>
                                </div>

                                <div class="recipe-card">
                                    <div class="recipe-image pasta">
                                        🍝
                                        <div class="favorite-btn">❤️</div>
                                    </div>
                                    <div class="recipe-info">
                                        <div class="recipe-name">Creamy Pasta</div>
                                        <div class="recipe-meta">
                                            <span>⏱️ 25 min</span>
                                            <span>⭐ 4.5</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="empty-state" style="display: none;">
                                <div class="empty-icon">💔</div>
                                <div class="empty-text">No Favorites Yet</div>
                                <div class="empty-subtext">Start adding recipes you love!</div>
                            </div>
                        </div>
                        <div class="bottom-nav">
                            <div class="nav-item">
                                <div class="nav-icon">🏠</div>
                                <div>Home</div>
                            </div>
                            <div class="nav-item active">
                                <div class="nav-icon">❤️</div>
                                <div>Favorites</div>
                            </div>
                            <div class="nav-item">
                                <div class="nav-icon">👤</div>
                                <div>Profile</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Reference Guide -->
        <div class="label-card" style="max-width: 100%;">
            <h2>🎨 Design Specifications</h2>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-top: 20px;">
                <div style="background: #f8f9fa; padding: 15px; border-radius: 10px;">
                    <strong style="color: #333;">Primary Colors</strong>
                    <div style="margin-top: 10px; color: #666;">
                        <div>• Orange Gradient: #ff6b6b → #ff8e53</div>
                        <div>• White: #ffffff</div>
                        <div>• Gray: #f8f9fa</div>
                    </div>[recipe_app_guide.html](https://github.com/user-attachments/files/24563378/recipe_app_guide.html)


                </div>
                <div style="background: #f8f9fa; padding: 15px; border-radius: 10px;">
                    <strong style="color: #333;">Typography</strong>
                    <div style="margin-top: 10px; color: #666;">
                        <div>• Title: 28px, Bold</div>
                        <div>• Card Title: 14px, Bold</div>
                        <div>• Body: 14px, Regular</div>
                    </div>
                </div>
                <div style="background: #f8f9fa; padding: 15px; border-radius: 10px;">
                    <strong style="color: #333;">Spacing</strong>
                    <div style="margin-top: 10px; color: #666;">
                        <div>• Card Radius: 15px</div>
                        <div>• Chip Radius: 20px</div>
                        <div>• Grid Gap: 12px</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Add interactivity
        document.querySelectorAll('.favorite-btn').forEach(btn => {
            btn.addEventListener('click', function(e) {
                e.stopPropagation();
                this.textContent = this.textContent === '🤍' ? '❤️' : '🤍';
            });
        });

        document.querySelectorAll('.chip').forEach(chip => {
            chip.addEventListener('click', function() {
                document.querySelectorAll('.chip').forEach(c => c.classList.remove('active'));
                this.classList.add('active');
            });
        });

        document.querySelectorAll('.checkbox').forEach(box => {
            box.addEventListener('click', function() {
                this.style.background = this.style.background ? '' : '#ff6b6b';
                this.textContent = this.style.background ? '✓' : '';
                this.style.color = 'white';
                this.style.fontSize = '14px';
                this.style.fontWeight = 'bold';
            });
        });

        document.querySelectorAll('.nav-item').forEach(item => {
            item.addEventListener('click', function() {
                const parent = this.closest('.bottom-nav');
                parent.querySelectorAll('.nav-item').forEach(i => i.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>

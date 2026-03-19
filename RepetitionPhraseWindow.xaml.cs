namespace MauiApp1;

public partial class RepetitionPhraseWindow : ContentPage
{
    private PhraseDatabase database;
    private List<PhraseItem> phrases;
    private Random random;
    private PhraseItem currentPhrase;
    private string missingPhrase;
    private int missingField;

    // Геймифицированные переменные
    private int score = 0;
    private int level = 1;
    private int xp = 0;
    private int xpToNextLevel = 150; // Фразы сложнее, больше XP
    private int combo = 1;
    private int lives = 5;
    private int correctAnswers = 0;
    private int wrongAnswers = 0;
    private int streak = 0;
    private int maxCombo = 1;

    // Таймер
    private CancellationTokenSource timerCts;
    private double timeLeft = 1.0;
    private const double MAX_TIME = 20.0; // Больше времени на фразы

    public RepetitionPhraseWindow()
    {
        InitializeComponent();
        database = new PhraseDatabase();
        random = new Random();
        phrases = database.GetAll(true);

        InitializeGame();
    }

    private void InitializeGame()
    {
        score = 0;
        level = 1;
        xp = 0;
        combo = 1;
        lives = 5;
        correctAnswers = 0;
        wrongAnswers = 0;
        streak = 0;
        maxCombo = 1;

        UpdateUI();
        ShowRandomPhrase();
        StartTimer();
    }

    private void UpdateUI()
    {
        LevelLabel.Text = $"УРОВЕНЬ {level}";
        XpBar.Progress = (double)xp / xpToNextLevel;
        ScoreLabel.Text = $"⭐ {score}";
        ComboLabel.Text = $"🔥 x{combo}";
        LivesLabel.Text = $"❤️ {lives}";

        CorrectCountLabel.Text = correctAnswers.ToString();
        WrongCountLabel.Text = wrongAnswers.ToString();

        int total = correctAnswers + wrongAnswers;
        if (total > 0)
        {
            int accuracy = (correctAnswers * 100) / total;
            AccuracyLabel.Text = $"{accuracy}%";
        }
    }

    private void StartTimer()
    {
        timerCts?.Cancel();
        timerCts = new CancellationTokenSource();
        timeLeft = 1.0;
        TimeBar.Progress = timeLeft;

        Task.Run(async () =>
        {
            while (timeLeft > 0 && !timerCts.Token.IsCancellationRequested)
            {
                await Task.Delay(100);
                timeLeft -= 0.1 / MAX_TIME;

                MainThread.BeginInvokeOnMainThread(() =>
                {
                    TimeBar.Progress = Math.Max(0, timeLeft);

                    if (timeLeft < 0.3)
                        TimeBar.ProgressColor = Colors.Red;
                    else if (timeLeft < 0.6)
                        TimeBar.ProgressColor = Colors.Orange;
                    else
                        TimeBar.ProgressColor = Color.FromArgb("#e94560");
                });
            }

            if (timeLeft <= 0 && !timerCts.Token.IsCancellationRequested)
            {
                MainThread.BeginInvokeOnMainThread(() =>
                {
                    OnTimeout();
                });
            }
        }, timerCts.Token);
    }

    private async void OnTimeout()
    {
        ResultLabel.Text = "⏰ ВРЕМЯ ВЫШЛО!";
        ResultLabel.TextColor = Colors.Red;
        ResultLabel.IsVisible = true;

        lives--;
        combo = 1;
        wrongAnswers++;

        if (lives <= 0)
        {
            GameOver();
        }
        else
        {
            UpdateUI();
            ShowRandomPhrase();
            StartTimer();

            await Task.Delay(1000);
            ResultLabel.IsVisible = false;
        }
    }

    private void ShowRandomPhrase()
    {
        if (phrases.Count == 0)
        {
            PhraseLabel.Text = "📭 НЕТ ФРАЗ!";
            return;
        }

        currentPhrase = phrases[random.Next(phrases.Count)];
        missingField = random.Next(3);

        switch (missingField)
        {
            case 0:
                PhraseLabel.Text = $"{currentPhrase.Russian}";
                HintLabel.Text = "Введите фразу на английском:";
                missingPhrase = currentPhrase.English;
                break;
            case 1:
                PhraseLabel.Text = $"{currentPhrase.English}";
                HintLabel.Text = "Введите произношение:";
                missingPhrase = currentPhrase.Transcription;
                break;
            case 2:
                PhraseLabel.Text = $"{currentPhrase.English}";
                HintLabel.Text = "Введите перевод на русский:";
                missingPhrase = currentPhrase.Russian;
                break;
        }

        InstructionLabel.Text = GetRandomInstruction();
        AnswerEntry.Text = "";
        AnswerEntry.Focus();
    }

    private string GetRandomInstruction()
    {
        string[] instructions = {
            "❓ Какое слово пропущено?",
            "❓ Твоя очередь!",
            "❓ Вспоминай!",
            "❓ Проверь себя!",
            "❓ Давай ответ!"
        };
        return instructions[random.Next(instructions.Length)];
    }

    private async void OnCheckAnswerClicked(object sender, EventArgs e)
    {
        string userAnswer = AnswerEntry.Text?.Trim().ToLower();
        if (string.IsNullOrEmpty(userAnswer))
        {
            await AnswerEntry.ScaleTo(1.1, 100);
            await AnswerEntry.ScaleTo(1.0, 100);
            return;
        }

        timerCts?.Cancel();

        bool isCorrect = userAnswer == missingPhrase.ToLower();

        if (isCorrect)
        {
            ProcessCorrectAnswer();
        }
        else
        {
            ProcessWrongAnswer();
        }

        await ShowResultAnimation(isCorrect);

        if (lives > 0)
        {
            ShowRandomPhrase();
            StartTimer();
        }
        else
        {
            GameOver();
        }
    }

    private void ProcessCorrectAnswer()
    {
        // Фразы дают больше очков
        int basePoints = 20;
        float timeBonus = (float)timeLeft;
        int comboBonus = combo;

        int pointsEarned = (int)(basePoints * (1 + timeBonus) * comboBonus);
        score += pointsEarned;

        int xpEarned = 10 * combo;
        xp += xpEarned;

        while (xp >= xpToNextLevel)
        {
            xp -= xpToNextLevel;
            level++;
            xpToNextLevel = (int)(xpToNextLevel * 1.5);
            lives = Math.Min(lives + 2, 10); // Больше жизней за уровень
            LevelUpEffect();
        }

        combo++;
        streak++;
        if (combo > maxCombo) maxCombo = combo;

        correctAnswers++;

        // Вибрация при правильном ответе (если поддерживается)
        try
        {
            Vibration.Default.Vibrate(TimeSpan.FromMilliseconds(50));
        }
        catch { }
    }

    private void ProcessWrongAnswer()
    {
        lives--;
        combo = 1;
        streak = 0;
        wrongAnswers++;

        // Вибрация при ошибке
        try
        {
            Vibration.Default.Vibrate(TimeSpan.FromMilliseconds(200));
        }
        catch { }
    }

    private async Task ShowResultAnimation(bool isCorrect)
    {
        if (isCorrect)
        {
            ResultLabel.Text = "✓ ИДЕАЛЬНО! ✓";
            ResultLabel.TextColor = Colors.Green;

            await ResultLabel.ScaleTo(1.5, 200);
            await ResultLabel.ScaleTo(1.0, 200);

            this.BackgroundColor = Color.FromArgb("#1a2a1a");
            await Task.Delay(300);
            this.BackgroundColor = Color.FromArgb("#1a1a2e");
        }
        else
        {
            ResultLabel.Text = $"✗ НЕВЕРНО! Правильно: {missingPhrase} ✗";
            ResultLabel.TextColor = Colors.Red;

            await ResultLabel.TranslateTo(-10, 0, 50);
            await ResultLabel.TranslateTo(10, 0, 50);
            await ResultLabel.TranslateTo(-5, 0, 50);
            await ResultLabel.TranslateTo(0, 0, 50);

            this.BackgroundColor = Color.FromArgb("#2a1a1a");
            await Task.Delay(300);
            this.BackgroundColor = Color.FromArgb("#1a1a2e");
        }

        ResultLabel.IsVisible = true;
        await Task.Delay(1500);
        ResultLabel.IsVisible = false;

        UpdateUI();
    }

    private async void LevelUpEffect()
    {
        ResultLabel.Text = $"🌟 НОВЫЙ УРОВЕНЬ {level}! 🌟";
        ResultLabel.TextColor = Colors.Gold;
        ResultLabel.IsVisible = true;
        ResultLabel.FontSize = 32;

        await ResultLabel.ScaleTo(2.0, 500);
        await ResultLabel.ScaleTo(1.0, 500);
        await Task.Delay(1000);

        ResultLabel.IsVisible = false;
        ResultLabel.FontSize = 28;
    }

    private async void GameOver()
    {
        timerCts?.Cancel();

        int total = correctAnswers + wrongAnswers;
        int accuracy = total > 0 ? (correctAnswers * 100 / total) : 0;

        bool playAgain = await DisplayAlert(
            "🎮 ИГРА ОКОНЧЕНА 🎮",
            $"Счет: {score}\nУровень: {level}\nМакс. комбо: x{maxCombo}\nТочность: {accuracy}%\n\nИзучено фраз: {total}\n\nХочешь повторить?",
            "ДА!",
            "В МЕНЮ");

        if (playAgain)
        {
            InitializeGame();
        }
        else
        {
            await Navigation.PopAsync();
        }
    }
}
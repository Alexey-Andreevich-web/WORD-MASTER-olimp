namespace MauiApp1;

public partial class RepetitionieWordWindow : ContentPage
{
    private WordDatabase database;
    private List<WordItem> words;
    private Random random;
    private WordItem currentWord;
    private string missingWord;
    private int missingField;

    // Геймифицированные переменные
    private int score = 0;
    private int level = 1;
    private int xp = 0;
    private int xpToNextLevel = 100;
    private int combo = 1;
    private int lives = 5;
    private int correctAnswers = 0;
    private int wrongAnswers = 0;
    private int streak = 0;
    private int maxCombo = 1;

    // Таймер
    private CancellationTokenSource timerCts;
    private double timeLeft = 1.0;
    private const double MAX_TIME = 15.0; // 15 секунд на ответ

    public RepetitionieWordWindow()
    {
        InitializeComponent();
        database = new WordDatabase();
        random = new Random();
        words = database.GetAll(true);

        // Инициализация игры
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
        ShowRandomWord();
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

        // Штраф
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
            ShowRandomWord();
            StartTimer();

            await Task.Delay(1000);
            ResultLabel.IsVisible = false;
        }
    }

    private void ShowRandomWord()
    {
        if (words.Count == 0)
        {
            WordLabel.Text = "🎮 НЕТ СЛОВ! 🎮";
            return;
        }

        currentWord = words[random.Next(words.Count)];
        missingField = random.Next(3);

        switch (missingField)
        {
            case 0:
                WordLabel.Text = $"{currentWord.Transcription} - {currentWord.Russian}";
                InstructionLabel.Text = "Введите слово на английском:";
                missingWord = currentWord.English;
                break;
            case 1:
                WordLabel.Text = $"{currentWord.English} - {currentWord.Russian}";
                InstructionLabel.Text = "Введите произношение:";
                missingWord = currentWord.Transcription;
                break;
            case 2:
                WordLabel.Text = $"{currentWord.English} - {currentWord.Transcription}";
                InstructionLabel.Text = "Введите перевод:";
                missingWord = currentWord.Russian;
                break;
        }

        AnswerEntry.Text = "";
        AnswerEntry.Focus();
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

        bool isCorrect = userAnswer == missingWord.ToLower();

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
            ShowRandomWord();
            StartTimer();
        }
        else
        {
            GameOver();
        }
    }

    private void ProcessCorrectAnswer()
    {
        int basePoints = 10;
        float timeBonus = (float)timeLeft;
        int comboBonus = combo;

        int pointsEarned = (int)(basePoints * (1 + timeBonus) * comboBonus);
        score += pointsEarned;

        int xpEarned = 5 * combo;
        xp += xpEarned;

        while (xp >= xpToNextLevel)
        {
            xp -= xpToNextLevel;
            level++;
            xpToNextLevel = (int)(xpToNextLevel * 1.5);
            lives++;
            LevelUpEffect();
        }

        combo++;
        streak++;
        if (combo > maxCombo) maxCombo = combo;

        correctAnswers++;
    }

    private void ProcessWrongAnswer()
    {
        lives--;
        combo = 1;
        streak = 0;
        wrongAnswers++;
    }

    private async Task ShowResultAnimation(bool isCorrect)
    {
        if (isCorrect)
        {
            ResultLabel.Text = "✓ ПРЕКРАСНО! ✓";
            ResultLabel.TextColor = Colors.Green;

            await ResultLabel.ScaleTo(1.5, 200);
            await ResultLabel.ScaleTo(1.0, 200);

            // Анимация фона
            this.BackgroundColor = Color.FromArgb("#1a2a1a");
            await Task.Delay(500);
            this.BackgroundColor = Color.FromArgb("#1a1a2e");
        }
        else
        {
            ResultLabel.Text = $"✗ НЕВЕРНО! Правильно: {missingWord} ✗";
            ResultLabel.TextColor = Colors.Red;

            await ResultLabel.TranslateTo(-10, 0, 50);
            await ResultLabel.TranslateTo(10, 0, 50);
            await ResultLabel.TranslateTo(-5, 0, 50);
            await ResultLabel.TranslateTo(0, 0, 50);

            this.BackgroundColor = Color.FromArgb("#2a1a1a");
            await Task.Delay(500);
            this.BackgroundColor = Color.FromArgb("#1a1a2e");
        }

        ResultLabel.IsVisible = true;
        await Task.Delay(1500);
        ResultLabel.IsVisible = false;

        UpdateUI();
    }

    private async void LevelUpEffect()
    {
        ResultLabel.Text = $"🌟 УРОВЕНЬ {level}! 🌟";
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
            "ИГРА ОКОНЧЕНА",
            $"Счет: {score}\nУровень: {level}\nМакс. комбо: x{maxCombo}\nТочность: {accuracy}%\n\nХочешь сыграть еще?",
            "ДА!",
            "НЕТ");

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
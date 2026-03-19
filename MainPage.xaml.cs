using System.Data.SqlTypes;
using SQLite;

namespace MauiApp1
{


    public class WordItem
    {
        [PrimaryKey, AutoIncrement]
        public int Id { get; set; }

        public string English { get; set; }

        public string Transcription { get; set; }

        public string Russian { get; set; }
    }
    public class PhraseItem
    {
        [PrimaryKey, AutoIncrement]
        public int Id { get; set; }

        public string English { get; set; }
        public string Transcription { get; set; }
        public string Russian { get; set; }
    }

    public partial class MainPage : ContentPage
    {
        private int totalScore = 0;
        private int currentLevel = 1;
        private int streak = 0;
        private int wordsLearned = 0;
        private int phrasesLearned = 0;

        private WordDatabase wordDatabase;
        private PhraseDatabase phraseDatabase;
        private CancellationTokenSource animationCts;

        public MainPage()
        {
            InitializeComponent();

            wordDatabase = new WordDatabase();
            phraseDatabase = new PhraseDatabase();

            LoadPlayerStats();
            _ = AnimateTitle(); // Запускаем без ожидания
        }

        protected override void OnAppearing()
        {
            base.OnAppearing();
            LoadPlayerStats();
        }

        protected override void OnDisappearing()
        {
            base.OnDisappearing();
            animationCts?.Cancel(); // Останавливаем анимацию при уходе со страницы
        }

        private void LoadPlayerStats()
        {
            totalScore = Preferences.Get("TotalScore", 0);
            currentLevel = Preferences.Get("PlayerLevel", 1);
            streak = Preferences.Get("CurrentStreak", 0);
            wordsLearned = Preferences.Get("WordsLearned", 0);
            phrasesLearned = Preferences.Get("PhrasesLearned", 0);

            
        }

        

        private async Task AnimateTitle()
        {
            animationCts = new CancellationTokenSource();

            // Находим заголовок (первый Border в VerticalStackLayout)
            var stackLayout = (VerticalStackLayout)((ScrollView)Content).Content;
            var titleBorder = (Border)stackLayout.Children[0];

            try
            {
                while (!animationCts.Token.IsCancellationRequested)
                {
                    await titleBorder.ScaleTo(1.05, 1000, Easing.SinInOut);
                    await titleBorder.ScaleTo(1.0, 1000, Easing.SinInOut);
                }
            }
            catch (OperationCanceledException)
            {
                // Анимация отменена - игнорируем
            }
        }

        private async void RepetitionieWord(object sender, EventArgs e)
        {
            await AnimateButtonPress(sender as Button);
            await Navigation.PushAsync(new RepetitionieWordWindow());
        }

        private async void AddWord(object sender, EventArgs e)
        {
            await AnimateButtonPress(sender as Button);
            await Navigation.PushAsync(new AddWordWindow());
        }

        private async void RepetitionPhrase(object sender, EventArgs e)
        {
            await AnimateButtonPress(sender as Button);
            await Navigation.PushAsync(new RepetitionPhraseWindow());
        }

        private async void AddPhrase(object sender, EventArgs e)
        {
            await AnimateButtonPress(sender as Button);
            await Navigation.PushAsync(new AddPhraseWindow());
        }

        private async void OnExitClicked(object sender, EventArgs e)
        {
            bool confirm = await DisplayAlert("Выход", "Точно хочешь выйти?", "Да", "Нет");
            if (confirm)
            {
                SavePlayerStats();
                Application.Current?.Quit();
            }
        }

        private async Task AnimateButtonPress(Button button)
        {
            if (button == null) return;

            await button.ScaleTo(0.95, 100);
            await button.ScaleTo(1.0, 100);

            try
            {
                Vibration.Default.Vibrate(TimeSpan.FromMilliseconds(30));
            }
            catch { }
        }

        private void SavePlayerStats()
        {
            Preferences.Set("TotalScore", totalScore);
            Preferences.Set("PlayerLevel", currentLevel);
            Preferences.Set("CurrentStreak", streak);
            Preferences.Set("WordsLearned", wordsLearned);
            Preferences.Set("PhrasesLearned", phrasesLearned);
        }

        public void UpdateStats(int scoreGained, bool isWord, bool isCorrect)
        {
            totalScore += scoreGained;

            if (isCorrect)
            {
                streak++;

                if (isWord)
                    wordsLearned++;
                else
                    phrasesLearned++;

                int newLevel = 1 + (totalScore / 100);
                if (newLevel > currentLevel)
                {
                    currentLevel = newLevel;
                    MainThread.BeginInvokeOnMainThread(async () =>
                    {
                        await DisplayAlert("🎉 УРОВЕНЬ ПОВЫШЕН!", $"Теперь ты {currentLevel} уровня!", "Круто!");
                    });
                }
            }
            else
            {
                streak = 0;
            }

            SavePlayerStats();
            
        }
    }
}
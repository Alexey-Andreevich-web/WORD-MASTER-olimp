using SQLite;

namespace MauiApp1;


public class WordDatabase
{
    private SQLiteConnection database;

    public WordDatabase()
    {
        string path = Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
            "words.db3"
        );

        database = new SQLiteConnection(path);
        database.CreateTable<WordItem>();
    }

    public List<WordItem> GetAll(bool randomOrder = false)
    {
        if (randomOrder)
        {
            // Применяем прямой SQL-запрос с использованием RANDOM() для случайной сортировки
            return database.Query<WordItem>("SELECT * FROM WordItem ORDER BY RANDOM()").ToList();
        }
        else
        {
            return database.Table<WordItem>().ToList();
        }
    }


    public void Add(WordItem item)
    {
        database.Insert(item);
    }
    public void Update(WordItem item)
    {
        database.Update(item);
    }

    public void Delete(WordItem item)
    {
        database.Delete(item);
    }
}
public partial class AddWordWindow : ContentPage
{
    private WordDatabase database;
    private WordItem editingItem;
    public AddWordWindow()
    {
        InitializeComponent();

        database = new WordDatabase();
        LoadWords();
    }

    private void LoadWords()
    {
        WordsView.ItemsSource = database.GetAll();
    }
    private void OnEditClicked(object sender, EventArgs e)
    {
        SwipeItem button = (SwipeItem)sender;
        WordItem item = button.CommandParameter as WordItem;

        editingItem = item;

        EnglishEntry.Text = item.English;
        TranscriptionEntry.Text = item.Transcription;
        RussianEntry.Text = item.Russian;
    }

    private void OnAddClicked(object sender, EventArgs e)
    {
        string english = EnglishEntry.Text.ToLower();
        string transcription = TranscriptionEntry.Text.ToLower();
        string russian = RussianEntry.Text.ToLower();

        if (editingItem == null)
        {
            WordItem newItem = new WordItem();
            newItem.English = english;
            newItem.Transcription = transcription;
            newItem.Russian = russian;

            database.Add(newItem);
        }
        else
        {
            editingItem.English = english;
            editingItem.Transcription = transcription;
            editingItem.Russian = russian;

            database.Update(editingItem);
            editingItem = null;
        }

        ClearInputs();
        LoadWords();
    }
    private void OnDeleteClicked(object sender, EventArgs e)
    {
        SwipeItem button = (SwipeItem)sender;
        WordItem item = button.CommandParameter as WordItem;

        database.Delete(item);
        LoadWords();
    }
    private void ClearInputs()
    {
        EnglishEntry.Text = "";
        TranscriptionEntry.Text = "";
        RussianEntry.Text = "";
    }



    
}
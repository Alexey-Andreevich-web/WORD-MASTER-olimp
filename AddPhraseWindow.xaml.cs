using SQLite;

namespace MauiApp1;


    public class PhraseDatabase
    {
        private SQLiteConnection database;

    public PhraseDatabase()
    {
        string path = Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
            "Phrases.db3"
        );

        database = new SQLiteConnection(path);
        database.CreateTable<PhraseItem>();
    }

    public List<PhraseItem> GetAll(bool randomOrder = false)
    {
        if (randomOrder)
        {
            // Применяем прямой SQL-запрос с использованием RANDOM() для случайной сортировки
            return database.Query<PhraseItem>("SELECT * FROM PhraseItem ORDER BY RANDOM()").ToList();
        }
        else
        {
            return database.Table<PhraseItem>().ToList();
        }
    }


    public void Add(PhraseItem item)
    {
        database.Insert(item);
    }
    public void Update(PhraseItem item)
    {
        database.Update(item);
    }

    public void Delete(PhraseItem item)
    {
        database.Delete(item);
    }
}
public partial class AddPhraseWindow : ContentPage
{
    private PhraseDatabase database;
    private PhraseItem editingItem;
    public AddPhraseWindow()
    {
        InitializeComponent();

        database = new PhraseDatabase();
        LoadPhrases();
    }

    private void LoadPhrases()
    {
        PhraseView.ItemsSource = database.GetAll();
    }
    private void OnEditClicked(object sender, EventArgs e)
    {
        SwipeItem button = (SwipeItem)sender;
        PhraseItem item = button.CommandParameter as PhraseItem;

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
            PhraseItem newItem = new PhraseItem();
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
        LoadPhrases();
    }
    private void OnDeleteClicked(object sender, EventArgs e)
    {
        SwipeItem button = (SwipeItem)sender;
        PhraseItem item = button.CommandParameter as PhraseItem;

        database.Delete(item);
        LoadPhrases();
    }
    private void ClearInputs()
    {
        EnglishEntry.Text = "";
        TranscriptionEntry.Text = "";
        RussianEntry.Text = "";
    }




}
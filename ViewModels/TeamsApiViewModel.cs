using System.Net.Http.Json;

namespace ITC2Wedstrijd.ViewModels;

public partial class TeamsApiViewModel : BaseViewModel
{
    [ObservableProperty]
    private ObservableCollection<ApiTeam> teams = new();

    public TeamsApiViewModel()
    {
        Title = "Teams API";
    }

    [RelayCommand]
    public async Task FetchTeamsAsync()
    {
        if (IsBusy) return;
        try
        {
            IsBusy = true;
            using var client = new HttpClient();
            var response = await client.GetFromJsonAsync<ApiTeamResponse>("https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=Soccer&c=Belgium");
            Teams = new ObservableCollection<ApiTeam>(response?.teams ?? new List<ApiTeam>());
        }
        catch (Exception ex)
        {
            await Shell.Current.DisplayAlert("Fout", $"Kon teams niet ophalen: {ex.Message}", "OK");
        }
        finally
        {
            IsBusy = false;
        }
    }
}